From: "Brandt Keller" <brandt.keller@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] feat(zarf): working example with fetchurl
Date: Sat, 08 Mar 2025 19:06:09 +0000
Message-ID: <388272.patch.b1fb6855b258@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272/commits/b1fb6855b2589d589780ac9935025e614a3d3003
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zarf/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index 0b9ffe41f10d..a511dedf697d 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -1,4 +1,9 @@
-{ lib, stdenv, fetchurl }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  installShellFiles,
+}:
 
 let
   version = "0.49.1";
@@ -11,15 +16,13 @@ let
     "aarch64-darwin" = "https://github.com/zarf-dev/zarf/releases/download/v${version}/zarf_v${version}_Darwin_arm64";
   };
 
-  # Define architecture-specific hashes (update these with correct hashes)
   hashes = {
-    "x86_64-linux" = "sha256-8e77c8194a73fc82496f745f6517ef80f472560a574769eea8460d7d809c42eb";
-    "aarch64-linux" = "sha256-3b6d45becb7c507a699c402744a84c578297b303716aff8e3078a3c479282722";
-    "x86_64-darwin" = "sha256-94cbb26d0b2030ce416354f225e7dd04c6aa227a350b955af57b515de02c5709";
-    "aarch64-darwin" = "sha256-203f6a0061331a30625308cad60f2f58eaaea4e1f8fd968463d1a1f876f94120";
+    "x86_64-linux" = "1ss2kj07s3a6m3p6jisp19b75x40xwbnapvldx4q5z3k98cwhxwf";
+    "aarch64-linux" = "08i751ww98vq627gyski0frrg0jp9jl489s0kilpll3wrfz4av9v";
+    "x86_64-darwin" = "02ap5kh5slbvymd9a2rmg8iamih4vpkjbwjlcd0wwc101dnv5jwl";
+    "aarch64-darwin" = "0821z5vgi8ficf29dzgqw6jaxsjq5w7xdjh8adi306ikc406lgr0";
   };
 
-  # Select the correct binary URL and hash for the current system
   platform = stdenv.hostPlatform.system;
   src = fetchurl {
     url = urls.${platform} or (throw "Unsupported platform: ${platform}");
@@ -32,6 +35,8 @@ in stdenv.mkDerivation {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  unpackPhase = "true";
+
   installPhase = ''
     mkdir -p $out/bin
     install -m755 $src $out/bin/zarf
