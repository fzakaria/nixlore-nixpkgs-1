From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cargo-pgrx_0_12_5: init
Date: Wed, 20 Nov 2024 21:45:23 +0000
Message-ID: <357677.patch.c8610bba9f2f@nixpkgs.nixlore.dev>
In-Reply-To: <357677@nixpkgs.nixlore.dev>
References: <357677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357677/commits/c8610bba9f2fa2f689a2b8cbe8abdbac8227b345
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, fix broken darwin build for all versions above 0.12.0.
---
 pkgs/development/tools/rust/cargo-pgrx/default.nix | 12 ++++++++----
 pkgs/top-level/all-packages.nix                    |  1 +
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
index 019255e59355..36dfda60af89 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/default.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/default.nix
@@ -24,14 +24,12 @@ let
 
       inherit cargoHash;
 
-      nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+      nativeBuildInputs = [
         pkg-config
       ];
 
-      buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+      buildInputs = [
         openssl
-      ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        darwin.apple_sdk.frameworks.Security
       ];
 
       preCheck = ''
@@ -60,6 +58,12 @@ in
     cargoHash = "sha256-9XTIcpoCnROP63ZTDgMMMmj0kPggiTazKlKQfCgXKzk=";
   };
 
+  cargo-pgrx_0_12_5 = generic {
+    version = "0.12.5";
+    hash = "sha256-U2kF+qjQwMTaocv5f4p5y3qmPUsTzdvAp8mz9cn/COw=";
+    cargoHash = "sha256-nEgIOBGNG3TupA55/TgoXDPeJzjBjOGGfK+WjrH06VY=";
+  };
+
   cargo-pgrx_0_12_6 = generic {
     version = "0.12.6";
     hash = "sha256-7aQkrApALZe6EoQGVShGBj0UIATnfOy2DytFj9IWdEA=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2063c9ecfdd..1f816e892c21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6976,6 +6976,7 @@ with pkgs;
   };
   inherit (callPackages ../development/tools/rust/cargo-pgrx { })
     cargo-pgrx_0_12_0_alpha_1
+    cargo-pgrx_0_12_5
     cargo-pgrx_0_12_6
     ;
   cargo-pgrx = cargo-pgrx_0_12_6;
