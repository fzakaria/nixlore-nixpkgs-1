From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kabeljau: replace inkscape with cairosvg to fix build issues
Date: Sun, 22 Sep 2024 01:00:19 +0000
Message-ID: <343629.patch.5227050fbe5e@nixpkgs.nixlore.dev>
In-Reply-To: <343629@nixpkgs.nixlore.dev>
References: <343629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343629/commits/5227050fbe5eb998ec94f100ec290780db9c492e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/kabeljau/default.nix | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/kabeljau/default.nix b/pkgs/games/kabeljau/default.nix
index 7f917dce4b3d..cfd504b364c8 100644
--- a/pkgs/games/kabeljau/default.nix
+++ b/pkgs/games/kabeljau/default.nix
@@ -1,4 +1,12 @@
-{ stdenvNoCC, lib, fetchFromGitea, just, inkscape, makeWrapper, bash, dialog }:
+{
+  dialog,
+  fetchFromGitea,
+  just,
+  lib,
+  makeWrapper,
+  python3Packages,
+  stdenvNoCC,
+}:
 
 stdenvNoCC.mkDerivation rec {
   pname = "kabeljau";
@@ -12,21 +20,29 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-RedVItgfr6vgqXHA3bOiHXDpfGuHI+sX4jCHL9G5jYk=";
   };
 
-  # Inkscape is needed in a just recipe where it is used to export the SVG icon to several different sized PNGs.
-  nativeBuildInputs = [ just inkscape makeWrapper ];
+  # `cairosvg` is needed in a `just` recipe where it is used to export the SVG icon to several different sized PNGs.
+  nativeBuildInputs = [
+    just
+    makeWrapper
+    python3Packages.cairosvg
+  ];
+
   postPatch = ''
     patchShebangs --host ${pname}
     substituteInPlace ./justfile \
-      --replace " /bin" " $out/bin" \
-      --replace " /usr" " $out"
+      --replace-quiet " /bin" " $out/bin" \
+      --replace-quiet " /usr" " $out" \
+      --replace-fail "inkscape" "cairosvg" \
+      --replace-quiet "-C -w $icon_width" "-W $icon_width" \
+      --replace-quiet "-h $icon_height" "-H $icon_height" \
+      --replace-quiet "--export-png-color-mode=RGBA_8" "-f png"
   '';
+
   installPhase = ''
     runHook preInstall
 
     just install
-    wrapProgram $out/bin/${pname} --suffix PATH : ${
-      lib.makeBinPath [ dialog ]
-    }
+    wrapProgram $out/bin/${pname} --suffix PATH : ${lib.makeBinPath [ dialog ]}
 
     runHook postInstall
   '';
