From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envision: Fix WMR build
Date: Sat, 05 Oct 2024 01:56:44 +0000
Message-ID: <346572.patch.537028927ae3@nixpkgs.nixlore.dev>
In-Reply-To: <346572@nixpkgs.nixlore.dev>
References: <346572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346572/commits/537028927ae347b6a9995728a5c2e83db601870d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision/package.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 1136b959d794..223d81992b7e 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -1,4 +1,7 @@
-{ buildFHSEnv, envision-unwrapped }:
+{
+  buildFHSEnv,
+  envision-unwrapped,
+}:
 
 buildFHSEnv {
   name = "envision";
@@ -7,6 +10,7 @@ buildFHSEnv {
 
   strictDeps = true;
 
+  # TODO: I'm pretty suspicious of this list of additonal required dependencies. Are they all really needed?
   targetPkgs =
     pkgs:
     [ pkgs.envision-unwrapped ]
@@ -20,7 +24,7 @@ buildFHSEnv {
     )
     ++ (
       # OpenComposite dependencies
-      pkgs.opencomposite.buildInputs ++ pkgs.opencomposite.nativeBuildInputs ++ [ pkgs.boost ]
+      pkgs.opencomposite.buildInputs ++ pkgs.opencomposite.nativeBuildInputs ++ [ pkgs.boost186 ]
     )
     ++ (
       # Monado dependencies
@@ -36,6 +40,17 @@ buildFHSEnv {
           xorg.libXrandr
           xorg.libXrender
           xorg.xorgproto
+          # Additional dependencies required for Monado WMR support
+          bc
+          fmt
+          fmt.dev
+          git-lfs
+          gtest
+          jq
+          libepoxy
+          lz4.dev
+          tbb
+          libxkbcommon
         ])
       )
     )
