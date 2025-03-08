From: "wuyoli" <wuyoli@tilde.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] interactive-html-bom: add test
Date: Sat, 08 Mar 2025 23:39:21 +0000
Message-ID: <388321.patch.72f7d5131d91@nixpkgs.nixlore.dev>
In-Reply-To: <388321@nixpkgs.nixlore.dev>
References: <388321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388321/commits/72f7d5131d914ca760ba5a6c3d69fd8a5e35e7f2
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interactive-html-bom/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
index 002eca8316b1..a4eaac2c705d 100644
--- a/pkgs/by-name/in/interactive-html-bom/package.nix
+++ b/pkgs/by-name/in/interactive-html-bom/package.nix
@@ -1,7 +1,9 @@
 {
   fetchFromGitHub,
   lib,
+  kicad,
   python3Packages,
+  xvfb-run,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -24,8 +26,18 @@ python3Packages.buildPythonApplication rec {
     python3Packages.kicad
   ];
 
-  # has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    xvfb-run
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    cp ${kicad.base}/share/kicad/demos/stickhub/StickHub.kicad_pcb .
+    HOME=$(mktemp -d) xvfb-run $out/bin/generate_interactive_bom --no-browser StickHub.kicad_pcb
+
+    runHook postCheck
+  '';
 
   meta = {
     description = "Interactive HTML BOM generation for KiCad, EasyEDA, Eagle, Fusion360 and Allegro PCB designer";
