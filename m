From: "Fang Deng" <fang@elfang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] rime-wanxiang: build phase adjustment
Date: Fri, 20 Jun 2025 02:28:44 +0000
Message-ID: <418310.patch.abbc4522d58b@nixpkgs.nixlore.dev>
In-Reply-To: <418310@nixpkgs.nixlore.dev>
References: <418310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418310/commits/abbc4522d58b7fbf36c27b65e9f847f09935a230
X-GitHub-Login: peromage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-wanxiang/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
index 60e05f137110..80d3ca0b0fbd 100644
--- a/pkgs/by-name/ri/rime-wanxiang/package.nix
+++ b/pkgs/by-name/ri/rime-wanxiang/package.nix
@@ -20,14 +20,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     librime
-  ];
-
-  buildInputs = [
     rime-data
   ];
 
   dontConfigure = true;
 
+  postPatch = ''
+    rm -r .github custom LICENSE squirrel.yaml weasel.yaml *.md *.trime.yaml
+  '';
+
   buildPhase = ''
     runHook preBuild
 
@@ -46,7 +47,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     dst=$out/share/rime-data
     mkdir -p $dst
 
-    rm -r .github custom LICENSE squirrel.yaml weasel.yaml *.md *.trime.yaml
     mv default.yaml wanxiang_suggested_default.yaml
 
     cp -pr -t $dst *
