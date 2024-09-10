From: "Josh Heinrichs" <josh.heinrichs@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgee, libgda, zile: fix compiling with clang
Date: Tue, 10 Sep 2024 22:26:32 +0000
Message-ID: <341109.patch.77b1adaa6263@nixpkgs.nixlore.dev>
In-Reply-To: <341109@nixpkgs.nixlore.dev>
References: <341109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341109/commits/77b1adaa62635608635c229420bdc8e9876c949f
X-GitHub-Login: joshheinrichs-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-Wno-incompatible-function-pointer-types was removed from vala's setup
hook in b2d88d4. Without it, we're unable to compile libgee[1], libgda,
and zile on Darwin. The libgda and zile failures were masked by libgee
failing.

[1]: https://hydra.nixos.org/build/271035513
---
 pkgs/applications/editors/zile/default.nix    | 2 ++
 pkgs/development/libraries/libgda/6.x.nix     | 2 ++
 pkgs/development/libraries/libgda/default.nix | 2 ++
 pkgs/development/libraries/libgee/default.nix | 1 +
 4 files changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/zile/default.nix b/pkgs/applications/editors/zile/default.nix
index bafb1aa30385..b7d7099a3472 100644
--- a/pkgs/applications/editors/zile/default.nix
+++ b/pkgs/applications/editors/zile/default.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
   # fiddle with the terminal.
   doCheck = false;
 
+  env.NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isClang "-Wno-error=incompatible-function-pointer-types";
+
   # XXX: Work around cross-compilation-unfriendly `gl_FUNC_FSTATAT' macro.
   gl_cv_func_fstatat_zero_flag="yes";
 
diff --git a/pkgs/development/libraries/libgda/6.x.nix b/pkgs/development/libraries/libgda/6.x.nix
index 1f551ec9b4b1..af05b23080eb 100644
--- a/pkgs/development/libraries/libgda/6.x.nix
+++ b/pkgs/development/libraries/libgda/6.x.nix
@@ -85,6 +85,8 @@ stdenv.mkDerivation rec {
     postgresql
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isClang "-Wno-error=incompatible-function-pointer-types";
+
   postPatch = ''
     patchShebangs \
       providers/raw_spec.py \
diff --git a/pkgs/development/libraries/libgda/default.nix b/pkgs/development/libraries/libgda/default.nix
index 1ef0a397c8e7..aa136ed0adbd 100644
--- a/pkgs/development/libraries/libgda/default.nix
+++ b/pkgs/development/libraries/libgda/default.nix
@@ -82,6 +82,8 @@ stdenv.mkDerivation rec {
     "--enable-system-sqlite=${if stdenv.isDarwin then "no" else "yes"}"
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isClang "-Wno-error=incompatible-function-pointer-types";
+
   enableParallelBuilding = true;
 
   hardeningDisable = [ "format" ];
diff --git a/pkgs/development/libraries/libgee/default.nix b/pkgs/development/libraries/libgee/default.nix
index 0ae1886ebb62..4cbaf916897c 100644
--- a/pkgs/development/libraries/libgee/default.nix
+++ b/pkgs/development/libraries/libgee/default.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   env = {
+    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=incompatible-function-pointer-types";
     PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_GIRDIR = "${placeholder "dev"}/share/gir-1.0";
     PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_TYPELIBDIR = "${placeholder "out"}/lib/girepository-1.0";
   };
