From: "Bryn Sinclair" <67189813+fred21O4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] don't recurse into /etc to find old symlinks instead track symlinks the same way as copied files
Date: Fri, 24 May 2024 05:41:54 +0000
Message-ID: <314192.patch.e5276ad75149@nixpkgs.nixlore.dev>
In-Reply-To: <314192@nixpkgs.nixlore.dev>
References: <314192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314192/commits/e5276ad7514915d158b606181d208a5b835841d3
X-GitHub-Login: fred21O4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 30 ++++-----------------------
 1 file changed, 4 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index ea0a38308172..f9d2d3474728 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -54,31 +54,7 @@ sub isStatic {
     return 0;
 }
 
-# Remove dangling symlinks that point to /etc/static.  These are
-# configuration files that existed in a previous configuration but not
-# in the current one.  For efficiency, don't look under /etc/nixos
-# (where all the NixOS sources live).
-sub cleanup {
-    if ($File::Find::name eq "/etc/nixos") {
-        $File::Find::prune = 1;
-        return;
-    }
-    if (-l $_) {
-        my $target = readlink $_;
-        if (substr($target, 0, length $static) eq $static) {
-            my $x = "/etc/static/" . substr($File::Find::name, length "/etc/");
-            unless (-l $x) {
-                print STDERR "removing obsolete symlink ‘$File::Find::name’...\n";
-                unlink "$_";
-            }
-        }
-    }
-}
-
-find(\&cleanup, "/etc");
-
-
-# Use /etc/.clean to keep track of copied files.
+# Use /etc/.clean to keep track of copied files and symlinks.
 my @oldCopied = read_file("/etc/.clean", chomp => 1, err_mode => 'quiet');
 open CLEAN, ">>/etc/.clean";
 
@@ -131,13 +107,15 @@ sub link {
         print CLEAN "$fn\n";
     } elsif (-l "$_") {
         atomicSymlink "$static/$fn", $target or warn "could not create symlink $target";
+        push @copied, $fn;
+        print CLEAN "$fn\n";
     }
 }
 
 find(\&link, $etc);
 
 
-# Delete files that were copied in a previous version but not in the
+# Delete files and symlinks that were copied in a previous version but not in the
 # current.
 foreach my $fn (@oldCopied) {
     if (!defined $created{$fn}) {
