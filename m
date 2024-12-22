From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] watchman: fixes
Date: Sun, 22 Dec 2024 12:24:24 +0000
Message-ID: <367358.patch.e087e42b8e25@nixpkgs.nixlore.dev>
In-Reply-To: <367358@nixpkgs.nixlore.dev>
References: <367358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367358/commits/e087e42b8e25167422ef5c8acec2ba7327b39c13
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchman/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/watchman/package.nix b/pkgs/by-name/wa/watchman/package.nix
index 05e9b46ac4a1..716f43b92a45 100644
--- a/pkgs/by-name/wa/watchman/package.nix
+++ b/pkgs/by-name/wa/watchman/package.nix
@@ -29,7 +29,8 @@
   nix-update-script,
   python3,
   stateDir ? "",
-}: stdenv.mkDerivation (finalAttrs: {
+}:
+stdenv.mkDerivation (finalAttrs: {
   pname = "watchman";
   version = "2024.11.18.00";
 
@@ -71,7 +72,7 @@
     (darwinMinVersionHook "11.0")
   ];
 
-  checkInputs = [gtest];
+  checkInputs = [ gtest ];
 
   cmakeFlags = [
     (lib.cmakeBool "CMAKE_INSTALL_RPATH_USE_LINK_PATH" true)
@@ -110,7 +111,7 @@
     remove-references-to -t ${folly.fmt.dev} $out/bin/*
   '';
 
-  passthru.updateScript = nix-update-script {};
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Watches files and takes action when they change";
