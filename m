From: "Nate Smith" <nate@theinternate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tigerbeetle: 0.15.3 -> 0.16.2
Date: Tue, 17 Sep 2024 15:10:36 +0000
Message-ID: <342564.patch.578d317eacda@nixpkgs.nixlore.dev>
In-Reply-To: <342564@nixpkgs.nixlore.dev>
References: <342564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342564/commits/578d317eacdaa479fb0ae4e327396ad26c4cf5ed
X-GitHub-Login: nwjsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tigerbeetle/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
index 0d5bfea5f77b..74ae6399b33b 100644
--- a/pkgs/by-name/ti/tigerbeetle/package.nix
+++ b/pkgs/by-name/ti/tigerbeetle/package.nix
@@ -1,26 +1,26 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, zig_0_11
+, zig_0_13
 , testers
 , tigerbeetle
 , nix-update-script
 }:
 let
-  # Read [these comments](pkgs/development/compilers/zig/hook.nix#L12-L30) on the default Zig flags, and the associated links. tigerbeetle stopped exposing the `-Doptimize` build flag, so we can't use the default Nixpkgs zig hook as-is. tigerbeetle only exposes a boolean `-Drelease` flag which we'll add in the tigerbeetle derivation in this file.
-  custom_zig_hook = zig_0_11.hook.overrideAttrs (previousAttrs: {
-    zig_default_flags = builtins.filter (flag: builtins.match "-Doptimize.*" flag == null) previousAttrs.zig_default_flags;
+  # Read [these comments](pkgs/development/compilers/zig/hook.nix#L12-L30) on the default Zig flags, and the associated links. tigerbeetle stopped exposing the `-Doptimize` and `-Dcpu` build flags, so we can't use the default Nixpkgs zig hook as-is. tigerbeetle only exposes a boolean `-Drelease` flag which we'll add in the tigerbeetle derivation in this file.
+  custom_zig_hook = zig_0_13.hook.overrideAttrs (previousAttrs: {
+    zig_default_flags = builtins.filter (flag: builtins.match "-D(optimize|cpu).*" flag == null) previousAttrs.zig_default_flags;
   });
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tigerbeetle";
-  version = "0.15.3";
+  version = "0.16.2";
 
   src = fetchFromGitHub {
     owner = "tigerbeetle";
     repo = "tigerbeetle";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-3+uCMoOnyvI//ltEaqTIXytUxxgJrfMnFly11WCh66Q=";
+    hash = "sha256-5cGEoUsY9580kHiJP0yvDmHpc6TCgwOvZyIa1vwocJo=";
   };
 
   env.TIGERBEETLE_RELEASE = finalAttrs.version;
@@ -28,8 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ custom_zig_hook ];
 
   zigBuildFlags = [
-    "-Drelease"
-    "-Dgit-commit=0000000000000000000000000000000000000000"
+    "-Drelease=true"
+    "-Dgit-commit=c26a2ee1c401ddf225eaa242b14bab19ecb60fe2"
+    "-Dconfig-release=${finalAttrs.version}"
+    "-Dconfig-release-client-min=0.15.3"
   ];
 
   passthru = {
