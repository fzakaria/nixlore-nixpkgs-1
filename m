From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] countryfetch: set OPENSSL_NO_VENDOR env var
Date: Mon, 24 Mar 2025 15:42:03 +0000
Message-ID: <392746.patch.18d1c7e0be7b@nixpkgs.nixlore.dev>
In-Reply-To: <392746@nixpkgs.nixlore.dev>
References: <392746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392746/commits/18d1c7e0be7bae9376d1279ca879fee0394f1693
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/countryfetch/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/co/countryfetch/package.nix b/pkgs/by-name/co/countryfetch/package.nix
index f3ebd1d9e532..22c8e43964ea 100644
--- a/pkgs/by-name/co/countryfetch/package.nix
+++ b/pkgs/by-name/co/countryfetch/package.nix
@@ -2,7 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  yq,
   pkg-config,
   openssl,
   versionCheckHook,
@@ -20,19 +19,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-KdFgY54vXLmq6IZfJzZ1IeZ2eQuNJoCRZUV3rVuPpcY=";
   };
 
-  postPatch = ''
-    tomlq -ti '.dependencies.openssl.features[] |= select(.!="vendored")' countryfetch/Cargo.toml
-  '';
-
   useFetchCargoVendor = true;
   cargoHash = "sha256-XJI9k/5hdak8p0/J/x9u6lqJu/DIbX93Wwm3LALkAAw=";
 
-  env.RUSTC_BOOTSTRAP = 1;
+  env = {
+    RUSTC_BOOTSTRAP = 1;
+    OPENSSL_NO_VENDOR = true;
+  };
 
-  nativeBuildInputs = [
-    pkg-config
-    yq # for `tomlq`
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl ];
 
