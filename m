From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] hunspell: use binary wrapper
Date: Thu, 20 Mar 2025 20:37:18 +0000
Message-ID: <391655.patch.0eeed0d8edb9@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/0eeed0d8edb994048f32297fd77ffbfb43bd8ec7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we can remove the overhead from the script based wrapper as we don't use
any of it's exclusive features
---
 pkgs/by-name/hu/hunspell/wrapper.nix | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/wrapper.nix b/pkgs/by-name/hu/hunspell/wrapper.nix
index 47a5e88a03aa..678a16bee80e 100644
--- a/pkgs/by-name/hu/hunspell/wrapper.nix
+++ b/pkgs/by-name/hu/hunspell/wrapper.nix
@@ -2,17 +2,32 @@
   stdenv,
   lib,
   hunspell,
-  makeWrapper,
+  makeBinaryWrapper,
   dicts ? [ ],
 }:
 let
   searchPath = lib.makeSearchPath "share/hunspell" dicts;
 in
 stdenv.mkDerivation {
-  name = (lib.appendToName "with-dicts" hunspell).name;
-  nativeBuildInputs = [ makeWrapper ];
+  inherit (lib.appendToName "with-dicts" hunspell) name;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
   buildCommand = ''
-    makeWrapper ${hunspell.bin}/bin/hunspell $out/bin/hunspell --prefix DICPATH : ${lib.escapeShellArg searchPath}
+    makeWrapper ${lib.getExe hunspell} $out/bin/hunspell \
+      --prefix DICPATH : ${lib.escapeShellArg searchPath}
   '';
-  meta = removeAttrs hunspell.meta [ "outputsToInstall" ];
+
+  meta = {
+    inherit (hunspell.meta)
+      description
+      longDescription
+      homepage
+      changelog
+      license
+      maintainers
+      mainProgram
+      platforms
+      ;
+  };
 }
