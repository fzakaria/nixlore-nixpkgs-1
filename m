From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-container: runInContainer to enter all namespaces
Date: Thu, 05 Dec 2024 21:52:38 +0000
Message-ID: <362210.patch.a0d86441b545@nixpkgs.nixlore.dev>
In-Reply-To: <362210@nixpkgs.nixlore.dev>
References: <362210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362210/commits/a0d86441b54572ad3b27639640b595b2a9cb8fa5
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 for compatibility with nspawn --private-users=
---
 pkgs/by-name/ni/nixos-container/nixos-container.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
index d6375f5db66f..c499a31da0cf 100755
--- a/pkgs/by-name/ni/nixos-container/nixos-container.pl
+++ b/pkgs/by-name/ni/nixos-container/nixos-container.pl
@@ -364,7 +364,7 @@ sub restartContainer {
 sub runInContainer {
     my @args = @_;
     my $leader = getLeader;
-    exec($nsenter, "-t", $leader, "-m", "-u", "-i", "-n", "-p", "--", @args);
+    exec($nsenter, "--all", "-t", $leader, "--", @args);
     die "cannot run ‘nsenter’: $!\n";
 }
 
