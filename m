From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qrtool: 0.8.4 -> 0.8.5
Date: Thu, 30 Nov 2023 17:21:04 +0000
Message-ID: <271234.patch.6b20d38e0126@nixpkgs.nixlore.dev>
In-Reply-To: <271234@nixpkgs.nixlore.dev>
References: <271234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271234/commits/6b20d38e0126b5fbc95fb34b9d7c9006e415cf2d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `asciidoctor` to the nativeBuildInputs as I saw warnings that it
wasn't found as I built the tool.

I also stopped using `rec` syntax as the nixpkgs manual recommends
[against it](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes).

However, `rustPlatform.buildRustPackage` doesn't allow the use of
`mkDerivation (finalAttrs: {` form, so it's just a simple `let` binding
here.
---
 pkgs/by-name/qr/qrtool/package.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
index 32cf7960825b..182bd1a4ea57 100644
--- a/pkgs/by-name/qr/qrtool/package.nix
+++ b/pkgs/by-name/qr/qrtool/package.nix
@@ -2,27 +2,31 @@
 , stdenv
 , fetchFromGitHub
 , rustPlatform
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "qrtool";
-  version = "0.8.4";
+, asciidoctor
+}: let
+  name = "qrtool";
+  version = "0.8.5";
+in rustPlatform.buildRustPackage {
+  pname = name;
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "sorairolake";
-    repo = "qrtool";
+    repo = name;
     rev = "v${version}";
-    sha256 = "sha256-FoWUGhNfVILpYxmsnSzRIM1+R9/xFxCF7W1sdiHaAiA=";
+    sha256 = "sha256-jrvNZGO1VIDo6Mz3NKda1C7qZUtF9T00CAFK8yoGWjc=";
   };
 
-  cargoSha256 = "sha256-mtejnHCkN2krgFAneyyBpvbv5PZO3GigM2DJqrbHim4=";
+  cargoSha256 = "sha256-JOnvlabCr3fZsIIRc2qTjf50Ga83zL8Aoo2sqzMBs7g=";
+
+  nativeBuildInputs = [ asciidoctor ];
 
   meta = with lib; {
     maintainers = with maintainers; [ philiptaron ];
     description = "An utility for encoding or decoding QR code";
     license = licenses.asl20;
-    homepage = "https://sorairolake.github.io/qrtool/book/index.html";
-    changelog = "https://sorairolake.github.io/qrtool/book/changelog.html";
-    mainProgram = "qrtool";
+    homepage = "https://sorairolake.github.io/${name}/book/index.html";
+    changelog = "https://sorairolake.github.io/${name}/book/changelog.html";
+    mainProgram = name;
   };
 }
