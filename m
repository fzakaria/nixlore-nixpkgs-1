From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aardwolf: 0.2.8 -> 0.2.11
Date: Fri, 10 Jan 2025 10:44:25 +0000
Message-ID: <372619.patch.7a01f1455a98@nixpkgs.nixlore.dev>
In-Reply-To: <372619@nixpkgs.nixlore.dev>
References: <372619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372619/commits/7a01f1455a98fe1277a61c297996e1572c5e6c5a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/skelsec/aardwolf/compare/0.2.8...0586591e948977ca5945252c893ba8f766ff8d28
---
 .../python-modules/aardwolf/default.nix       | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/aardwolf/default.nix b/pkgs/development/python-modules/aardwolf/default.nix
index c9c7c8b5bd5c..903ef62b62d2 100644
--- a/pkgs/development/python-modules/aardwolf/default.nix
+++ b/pkgs/development/python-modules/aardwolf/default.nix
@@ -11,61 +11,62 @@
   colorama,
   fetchFromGitHub,
   iconv,
-  minikerberos,
   pillow,
   pyperclip,
   pythonOlder,
   rustPlatform,
   rustc,
+  setuptools,
   setuptools-rust,
   tqdm,
   unicrypto,
-  winsspi,
 }:
 
 buildPythonPackage rec {
   pname = "aardwolf";
-  version = "0.2.8";
-  format = "setuptools";
+  version = "0.2.11";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "skelsec";
     repo = "aardwolf";
-    tag = version;
-    hash = "sha256-4kJsW0uwWfcgVruEdDw3QhbzfPDuLjmK+YvcLrgF4SI=";
+    rev = "0586591e948977ca5945252c893ba8f766ff8d28";
+    hash = "sha256-daDxkQ7N0+yS2JOLfXJq4jv+5VQNnwtqIMy2p8j+Sag=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     sourceRoot = "${src.name}/aardwolf/utils/rlers";
     name = "${pname}-${version}";
-    hash = "sha256-i7fmdWOseRQGdvdBnlGi+lgWvhC2WFI2FwXU9JywYsc=";
+    hash = "sha256-dGWPgyg8Ibyz3KcrMUI7xL7gTJ7iZ4sN0zOxFxcIrhM=";
   };
 
   cargoRoot = "aardwolf/utils/rlers";
 
+  build-system = [
+    setuptools
+    setuptools-rust
+  ];
+
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
-    setuptools-rust
     cargo
     rustc
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     arc4
     asn1crypto
     asn1tools
     asyauth
     asysocks
     colorama
-    minikerberos
     pillow
     pyperclip
     tqdm
     unicrypto
-    winsspi
   ] ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ iconv ];
 
   # Module doesn't have tests
