From: "penalty1083" <121009904+penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geph: 4.99.16 -> 4.99.32
Date: Wed, 26 Mar 2025 15:43:14 +0000
Message-ID: <393414.patch.2e87c7ab7156@nixpkgs.nixlore.dev>
In-Reply-To: <393414@nixpkgs.nixlore.dev>
References: <393414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393414/commits/2e87c7ab7156c28f6449a2ff84862b62d397ead2
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/geph/default.nix | 32 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
index 3a8082687666..d9cfa70fdd17 100644
--- a/pkgs/applications/networking/geph/default.nix
+++ b/pkgs/applications/networking/geph/default.nix
@@ -4,9 +4,10 @@
   rustPlatform,
   fetchFromGitHub,
   buildGoModule,
+  fetchNpmDeps,
   makeWrapper,
   nodejs,
-  pnpm,
+  npmHooks,
   esbuild,
   perl,
   pkg-config,
@@ -18,7 +19,7 @@
 }:
 
 let
-  version = "4.99.16";
+  version = "4.99.32";
   geph-meta = with lib; {
     description = "Modular Internet censorship circumvention system designed specifically to deal with national filtering";
     homepage = "https://geph.io";
@@ -35,11 +36,11 @@ in
       owner = "geph-official";
       repo = pname;
       rev = "v${version}";
-      hash = "sha256-6YWPsSRIZpvVCIGZ1z7srobDvVzLr0o2jBcB/7kbK7I=";
+      hash = "sha256-UXu/LHFNZ+cAGxsNqyfEgFSAcm5k4RU3c2e0+fxC/Nc=";
     };
 
     useFetchCargoVendor = true;
-    cargoHash = "sha256-igIYTlI3hqvlOTgdwouA9YussP9h0pOHUUTCjA2LE5U=";
+    cargoHash = "sha256-oHbD4o7otQ8Pdo7KayO75qD0JLoNXA/CEJRX9jT8sZs=";
 
     nativeBuildInputs = [ perl ];
 
@@ -55,8 +56,8 @@ in
     src = fetchFromGitHub {
       owner = "geph-official";
       repo = "gephgui-pkg";
-      rev = "9f0d5c689c2cae67a4750a68295676f449724a98";
-      hash = "sha256-/aHd1EDrFp1kXen5xRCCl8LVlMVH0pY8buILZri81II=";
+      rev = "77f7102c8ed114e931bb132fcab38c28e50a4eb5";
+      hash = "sha256-MgvSR2favOJDtZNDWr3f0RILgjNavBuXZ4oMyPDjDNk=";
       fetchSubmodules = true;
     };
 
@@ -69,15 +70,16 @@ in
       useFetchCargoVendor = true;
       cargoHash = "sha256-pCj4SulUVEC4QTPBrPQBn5xJ+sHPs6KfjsdVRcsRapY=";
 
-      pnpmDeps = pnpm.fetchDeps {
-        inherit (finalAttrs) pname version src;
+      npmDeps = fetchNpmDeps {
+        name = "${finalAttrs.pname}-npm-deps-${finalAttrs.version}";
+        inherit (finalAttrs) src;
         sourceRoot = "${finalAttrs.src.name}/gephgui-wry/gephgui";
-        hash = "sha256-0MGlsLEgugQ1wEz07ROIwkanTa8PSKwIaxNahyS1014=";
+        hash = "sha256-MgVJIo7K3te99LzSwEcjJJ8XKjwGLwkJtIfyEfdsFbU=";
       };
 
       nativeBuildInputs = [
         pkg-config
-        pnpm.configHook
+        npmHooks.npmConfigHook
         makeWrapper
         nodejs
       ];
@@ -90,19 +92,19 @@ in
         openssl
       ];
 
-      ESBUILD_BINARY_PATH = "${lib.getExe (
+      env.ESBUILD_BINARY_PATH = "${lib.getExe (
         esbuild.override {
           buildGoModule =
             args:
             buildGoModule (
               args
               // rec {
-                version = "0.15.10";
+                version = "0.15.18";
                 src = fetchFromGitHub {
                   owner = "evanw";
                   repo = "esbuild";
                   rev = "v${version}";
-                  hash = "sha256-DebmLtgPrla+1UcvOHMnWmxa/ZqrugeRRKXIiJ9LYDk=";
+                  hash = "sha256-b9R1ML+pgRg9j2yrkQmBulPuLHYLUQvW+WTyR/Cq6zE=";
                 };
                 vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
               }
@@ -110,11 +112,11 @@ in
         }
       )}";
 
-      pnpmRoot = "gephgui";
+      npmRoot = "gephgui";
 
       preBuild = ''
         pushd gephgui
-        pnpm build
+        npm run build
         popd
       '';
     };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5812fa981add..5882c05ec98a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8583,7 +8583,7 @@ with pkgs;
   gecode_6 = qt5.callPackage ../development/libraries/gecode { };
   gecode = gecode_6;
 
-  geph = recurseIntoAttrs (callPackages ../applications/networking/geph { pnpm = pnpm_8; });
+  geph = recurseIntoAttrs (callPackages ../applications/networking/geph { });
 
   gegl = callPackage ../development/libraries/gegl {
     inherit (darwin.apple_sdk.frameworks) OpenCL;
