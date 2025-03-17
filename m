From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] coal: clean
Date: Mon, 17 Mar 2025 18:28:06 +0000
Message-ID: <390728.patch.c0b584af9c72@nixpkgs.nixlore.dev>
In-Reply-To: <390728@nixpkgs.nixlore.dev>
References: <390728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390728/commits/c0b584af9c729618658cd6913c7a3a97d995016c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coal/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/coal/package.nix b/pkgs/by-name/co/coal/package.nix
index 98d764680a91..d8f010777a9e 100644
--- a/pkgs/by-name/co/coal/package.nix
+++ b/pkgs/by-name/co/coal/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   boost,
   eigen,
+  fontconfig,
   jrl-cmakemodules,
   assimp,
   octomap,
@@ -23,6 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
 
@@ -44,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "COAL_HAS_QHULL" true)
     (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
   ];
 
   doCheck = true;
@@ -58,6 +61,9 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput share/coal "$dev"
   '';
 
+  # Fontconfig error: Cannot load default config file: No such file: (null)
+  env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
+
   meta = {
     description = "Collision Detection Library, previously hpp-fcl";
     homepage = "https://github.com/coal-library/coal";
