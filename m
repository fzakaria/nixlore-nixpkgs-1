From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defaultCrateOverrides: remove obsolete darwin frameworks
Date: Fri, 17 Jan 2025 00:56:46 +0000
Message-ID: <374416.patch.514d47250478@nixpkgs.nixlore.dev>
In-Reply-To: <374416@nixpkgs.nixlore.dev>
References: <374416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374416/commits/514d472504780fc8cab55ffde03039267c5613a7
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/default-crate-overrides.nix              | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 407f7e652c38..bd4a8d9891a5 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -9,7 +9,6 @@
 , clang
 , cmake
 , curl
-, darwin
 , dbus
 , dbus-glib
 , fontconfig
@@ -47,9 +46,6 @@
 , ...
 }:
 
-let
-  inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
-in
 {
   alsa-sys = attrs: {
     nativeBuildInputs = [ pkg-config ];
@@ -71,8 +67,7 @@ in
   };
 
   cargo = attrs: {
-    buildInputs = [ openssl zlib curl ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreFoundation Security ];
+    buildInputs = [ openssl zlib curl ];
   };
 
   libz-sys = attrs: {
@@ -280,10 +275,6 @@ in
     crateBin = [{ name = "rink"; path = "src/bin/rink.rs"; }];
   };
 
-  security-framework-sys = attr: {
-    propagatedBuildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-  };
-
   sequoia-openpgp = attrs: {
     buildInputs = [ gmp ];
   };
@@ -319,10 +310,6 @@ in
     buildInputs = [ sqlite gmp ];
   };
 
-  serde_derive = attrs: {
-    buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-  };
-
   servo-fontconfig-sys = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ freetype fontconfig ];
