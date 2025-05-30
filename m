From: "viitorags" <vitorgabriels1000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] pokemon-colorscripts: fix installPhase by using runHook
Date: Fri, 30 May 2025 20:52:03 +0000
Message-ID: <412473.patch.b60b746ff79f@nixpkgs.nixlore.dev>
In-Reply-To: <412473@nixpkgs.nixlore.dev>
References: <412473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412473/commits/b60b746ff79f41110aa83c43c277e5373d2e824b
X-GitHub-Login: viitorags
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokemon-colorscripts/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
index 38e122d0e3c1..be2454e764dd 100644
--- a/pkgs/by-name/po/pokemon-colorscripts/package.nix
+++ b/pkgs/by-name/po/pokemon-colorscripts/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   fetchFromGitLab,
-  # patchShebangs,
   lib,
   ...
 }:
@@ -17,17 +16,18 @@ stdenv.mkDerivation {
     hash = "sha256-gKVmpHKt7S2XhSxLDzbIHTjJMoiIk69Fch202FZffqU=";
   };
 
-  # nativeBuildInputs = [ patchShebangs ];
-
   postPatch = ''
     patchShebangs ./install.sh
     substituteInPlace install.sh --replace-fail "/usr/local" "$out"
   '';
 
   installPhase = ''
-    mkdir -p $out/opt
-    mkdir -p $out/bin
+    runHook preInstall
+
+    mkdir -p "$out/bin"
     ./install.sh
+
+    runHook postInstall
   '';
 
   meta = with lib; {
