From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] darwin.moltenvk: add to darwin-aliases.nix
Date: Sun, 06 Oct 2024 23:29:54 +0000
Message-ID: <346962.patch.1f0a0ab94d76@nixpkgs.nixlore.dev>
In-Reply-To: <346962@nixpkgs.nixlore.dev>
References: <346962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346962/commits/1f0a0ab94d769e66967e098dbb0e589f2ff1d86a
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/darwin-aliases.nix  | 4 ++++
 pkgs/top-level/darwin-packages.nix | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
index e64bb256843d..7773977f5b30 100644
--- a/pkgs/top-level/darwin-aliases.nix
+++ b/pkgs/top-level/darwin-aliases.nix
@@ -66,6 +66,10 @@ mapAliases ({
   libauto = throw "'darwin.libauto' has been removed, as it was broken and unmaintained"; # added 2024-05-10
   libiconv = pkgs.libiconv; # 2024-03-27
 
+  ### M ###
+
+  moltenvk = pkgs.moltenvk; # 2024-10-06
+
   ### O ###
 
   opencflite = pkgs.opencflite; # added 2024-05-02
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index eb25ad6a7b53..546d99ae861d 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -172,8 +172,6 @@ impure-cmds // appleSourcePackages // chooseLibs // {
 
   lsusb = callPackage ../os-specific/darwin/lsusb { };
 
-  moltenvk = callPackage ../os-specific/darwin/moltenvk { };
-
   openwith = callPackage ../os-specific/darwin/openwith { };
 
   stubs = pkgs.callPackages ../os-specific/darwin/stubs { };
