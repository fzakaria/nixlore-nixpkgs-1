From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xremap: make configurable
Date: Tue, 23 Jan 2024 18:03:20 +0000
Message-ID: <283278.patch.93c0e9cd511e@nixpkgs.nixlore.dev>
In-Reply-To: <283278@nixpkgs.nixlore.dev>
References: <283278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283278/commits/93c0e9cd511e96d23b69cfba88cc71b59760ff1e
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xremap/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
index 6339cfcce929..1aca4a4c53ae 100644
--- a/pkgs/by-name/xr/xremap/package.nix
+++ b/pkgs/by-name/xr/xremap/package.nix
@@ -4,8 +4,10 @@
   fetchFromGitHub,
   pkg-config,
   stdenv,
-  wayland,
-  kdeSupport ? true,
+  gnomeSupport ? false,
+  kdeSupport ? false,
+  wlrootsSupport ? false,
+  x11Support ? false,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -21,16 +23,16 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-ABzt8PMsas9+NRvpgtZlsoYjjvwpU8f6lqhceHxq91M=";
 
-  cargoBuildFlags = lib.optional kdeSupport "--features kde";
+  cargoBuildFlags =
+    lib.optional gnomeSupport "--features gnome"
+    ++ lib.optional kdeSupport "--features kde"
+    ++ lib.optional wlrootsSupport "--features wlroots"
+    ++ lib.optional x11Support "--features x11";
 
   nativeBuildInputs = [
     pkg-config
   ];
 
-  buildInputs = lib.optionals stdenv.isLinux [
-    wayland
-  ];
-
   meta = with lib; {
     description = "Key remapper for X11 and Wayland";
     homepage = "https://github.com/k0kubun/xremap";
