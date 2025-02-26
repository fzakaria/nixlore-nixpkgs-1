From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ringfairy: 0.1.2-unstable-2024-05-11 -> 0.1.3-unstable-2024-06-03
Date: Wed, 26 Feb 2025 18:03:30 +0000
Message-ID: <385332.patch.d8284a470190@nixpkgs.nixlore.dev>
In-Reply-To: <385332@nixpkgs.nixlore.dev>
References: <385332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385332/commits/d8284a4701906842673bc434f723e19d642aa50d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ringfairy/package.nix | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ri/ringfairy/package.nix b/pkgs/by-name/ri/ringfairy/package.nix
index ffb18c0c6fd1..c9edae92d307 100644
--- a/pkgs/by-name/ri/ringfairy/package.nix
+++ b/pkgs/by-name/ri/ringfairy/package.nix
@@ -4,34 +4,24 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
-  stdenv,
-  darwin,
 }:
 rustPlatform.buildRustPackage {
   pname = "ringfairy";
-  version = "0.1.2-unstable-2024-05-11";
+  version = "0.1.3-unstable-2024-06-03";
 
   src = fetchFromGitHub {
     owner = "k3rs3d";
     repo = "ringfairy";
-    rev = "966fe129c72a7ff09f55f22273c1c291780d40cd";
-    hash = "sha256-1soTvSjoBSIQBUK21COSmw8EKYcMUBjNs+FNs3jzy/E=";
+    rev = "bce9dce450d9fa8406f12f64045ca21f9f548942";
+    hash = "sha256-dyqmjjhX3aehxoziV1C8Xsh/tNR2mhMBgcziPPNqqkA=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-yoZH1GeQWiv9xQGFb1GRKbPpOKxoXhbLMXtkoiG6zS8=";
+  cargoHash = "sha256-Sa8vGQkE31r8hr53q46FzfEievlLJvBTvvOzqHyZEFY=";
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        Security
-        SystemConfiguration
-      ]
-    );
+  buildInputs = [ openssl ];
 
   meta = {
     description = "Static webring generator in Rust";
