From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swapview: remove
Date: Sat, 25 Jan 2025 11:44:48 +0000
Message-ID: <376669.patch.c15c78524972@nixpkgs.nixlore.dev>
In-Reply-To: <376669@nixpkgs.nixlore.dev>
References: <376669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376669/commits/c15c785249728cf0e9a41fa85611e99a200177f5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 years since the last upstream commit.
---
 pkgs/by-name/sw/swapview/package.nix | 28 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/sw/swapview/package.nix

diff --git a/pkgs/by-name/sw/swapview/package.nix b/pkgs/by-name/sw/swapview/package.nix
deleted file mode 100644
index b15b9d6d062d..000000000000
--- a/pkgs/by-name/sw/swapview/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "swapview";
-  version = "0.1.0";
-
-  src = fetchFromGitHub {
-    owner = "lilydjwg";
-    repo = "swapview";
-    rev = "v${version}";
-    sha256 = "0339biydk997j5r72vzp7djwkscsz89xr3936nshv23fmxjh2rzj";
-  };
-
-  cargoHash = "sha256-v3Fd08s70YX7pEIWYcgpC2daerfZhtzth4haKfUy0Q8=";
-
-  meta = with lib; {
-    description = "Simple program to view processes' swap usage on Linux";
-    mainProgram = "swapview";
-    homepage = "https://github.com/lilydjwg/swapview";
-    platforms = platforms.linux;
-    license = with licenses; [ bsd3 ];
-    maintainers = with maintainers; [ oxalica ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af905e1b5a9c..40ffb09b464a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1301,6 +1301,7 @@ mapAliases {
   strawberry-qt5 = throw "strawberry-qt5 has been replaced by strawberry-qt6"; # Added 2024-11-22
   sumneko-lua-language-server = lua-language-server; # Added 2023-02-07
   sumokoin = throw "sumokoin has been removed as it was abandoned upstream"; # Added 2024-11-23
+  swapview = throw "'swapview' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   swiProlog = lib.warnOnInstantiate "swiProlog has been renamed to swi-prolog" swi-prolog; # Added 2024-09-07
   swiPrologWithGui = lib.warnOnInstantiate "swiPrologWithGui has been renamed to swi-prolog-gui" swi-prolog-gui; # Added 2024-09-07
   swig1 = throw "swig1 has been removed as it is obsolete"; # Added 2024-08-23
