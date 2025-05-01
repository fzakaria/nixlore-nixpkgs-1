From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stork: modernize
Date: Thu, 01 May 2025 21:48:23 +0000
Message-ID: <403466.patch.780c7c8c010f@nixpkgs.nixlore.dev>
In-Reply-To: <403466@nixpkgs.nixlore.dev>
References: <403466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403466/commits/780c7c8c010fb7232cab13589d9805fa65038f9e
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/stork/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/stork/default.nix b/pkgs/applications/misc/stork/default.nix
index 24e160ab3a62..f2887d95c94d 100644
--- a/pkgs/applications/misc/stork/default.nix
+++ b/pkgs/applications/misc/stork/default.nix
@@ -6,17 +6,18 @@
   pkg-config,
   stdenv,
   Security,
+  versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stork";
   version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "jameslittle230";
     repo = "stork";
-    rev = "v${version}";
-    sha256 = "sha256-qGcEhoytkCkcaA5eHc8GVgWvbOIyrO6BCp+EHva6wTw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qGcEhoytkCkcaA5eHc8GVgWvbOIyrO6BCp+EHva6wTw=";
   };
 
   useFetchCargoVendor = true;
@@ -31,11 +32,13 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
 
-  meta = with lib; {
+  nativeCheckInputs = [ versionCheckHook ];
+
+  meta = {
     description = "Impossibly fast web search, made for static sites";
     homepage = "https://github.com/jameslittle230/stork";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ chuahou ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ chuahou ];
     mainProgram = "stork";
   };
-}
+})
