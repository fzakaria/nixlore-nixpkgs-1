From: "Alice Jacka" <jacka.alice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/grub: add timestampFormat option
Date: Fri, 20 Dec 2024 23:37:15 +0000
Message-ID: <366958.patch.db050faa918d@nixpkgs.nixlore.dev>
In-Reply-To: <366958@nixpkgs.nixlore.dev>
References: <366958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366958/commits/db050faa918d36216bb5570f919fc74bc7bfb288
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/grub/grub.nix        | 1 +
 nixos/modules/system/boot/loader/grub/install-grub.pl | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index c18d5431bd8a..151748d81542 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -809,6 +809,7 @@ in
             utillinux = pkgs.util-linux;
             btrfsprogs = pkgs.btrfs-progs;
             inherit (config.system.nixos) distroName;
+            inherit (config.boot.loader) timestampFormat;
             # targets of a replacement in code
             bootPath = null;
             bootRoot = null;
diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index f5ae844da21f..109d3b86e2bc 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -541,7 +541,7 @@ sub addGeneration {
 
         my $cfgName = readFile("$link/configuration-name");
 
-        my $date = strftime("%F", localtime(lstat($link)->mtime));
+        my $date = strftime("@timestampFormat@", localtime(lstat($link)->mtime));
         my $version =
             -e "$link/nixos-version"
             ? readFile("$link/nixos-version")
@@ -592,7 +592,7 @@ sub addProfile {
             warn "skipping corrupt system profile entry ‘$link’\n";
             next;
         }
-        my $date = strftime("%F", localtime(lstat($link)->mtime));
+        my $date = strftime("@timestampFormat@", localtime(lstat($link)->mtime));
         my $version =
             -e "$link/nixos-version"
             ? readFile("$link/nixos-version")
