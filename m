From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gel: 7.0.3 -> 7.2.0
Date: Sun, 20 Apr 2025 10:58:33 +0000
Message-ID: <400314.patch.8e9f0dc3f65d@nixpkgs.nixlore.dev>
In-Reply-To: <400314@nixpkgs.nixlore.dev>
References: <400314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400314/commits/8e9f0dc3f65d75d8cf067fb043356161644d1131
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/geldata/gel-cli/releases/tag/v7.1.0
https://github.com/geldata/gel-cli/releases/tag/v7.1.1
https://github.com/geldata/gel-cli/releases/tag/v7.2.0

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/ge/gel/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ge/gel/package.nix b/pkgs/by-name/ge/gel/package.nix
index f82431586d1d..84d82806f0e2 100644
--- a/pkgs/by-name/ge/gel/package.nix
+++ b/pkgs/by-name/ge/gel/package.nix
@@ -16,19 +16,19 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "gel";
-  version = "7.0.3";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "geldata";
     repo = "gel-cli";
     tag = "v${version}";
-    hash = "sha256-QP4LtLgF2OWCsPCFzpLR8k/RetfEevSd8Uv/PciHCwk=";
+    hash = "sha256-HqMfReKt1Gl2c7ectgcW514ARCgfNi8PaykvKJUZirY=";
     fetchSubmodules = true;
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-s8UKYZs4GorM0qvAvE+HL+Qma2x05IDtuqYebMDrZHk=";
+    hash = "sha256-rxlJQSh3CN4lBFOWFMZmdH91xgRnBbywXA/gakSKsck=";
   };
 
   nativeBuildInputs = [
@@ -60,11 +60,6 @@ rustPlatform.buildRustPackage rec {
     OPENSSL_NO_VENDOR = true;
   };
 
-  # cli warns when edgedb found but gel doesn't
-  postInstall = ''
-    mv $out/bin/edgedb $out/bin/gel
-  '';
-
   doCheck = false;
 
   passthru.tests.version = testers.testVersion {
