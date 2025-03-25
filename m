From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vvenc: 1.13.0 -> 1.13.1
Date: Tue, 25 Mar 2025 19:36:06 +0000
Message-ID: <393178.patch.d88852f1e946@nixpkgs.nixlore.dev>
In-Reply-To: <393178@nixpkgs.nixlore.dev>
References: <393178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393178/commits/d88852f1e946a82bc73bafb620d23d943814753c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vv/vvenc/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vv/vvenc/package.nix b/pkgs/by-name/vv/vvenc/package.nix
index 9efe72fd7f7d..978c40798a8d 100644
--- a/pkgs/by-name/vv/vvenc/package.nix
+++ b/pkgs/by-name/vv/vvenc/package.nix
@@ -5,11 +5,12 @@
   gitUpdater,
   testers,
   cmake,
+  nlohmann_json,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vvenc";
-  version = "1.13.0";
+  version = "1.13.1";
 
   outputs = [
     "out"
@@ -20,8 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "fraunhoferhhi";
     repo = "vvenc";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-9fWKunafTniBsY9hK09+xYwvB7IgGPhZmgqauPHgB/g=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DPR1HmUYTjhKI+gTHERtxqThZ5oKKMoqYsfE709IrhA=";
   };
 
   patches = [ ./unset-darwin-cmake-flags.patch ];
@@ -33,10 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
+  buildInputs = [ nlohmann_json ];
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
     (lib.cmakeBool "VVENC_INSTALL_FULLFEATURE_APP" true)
+    (lib.cmakeBool "VVENC_ENABLE_THIRDPARTY_JSON" true)
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
