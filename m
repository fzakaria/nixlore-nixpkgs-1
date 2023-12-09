From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] liferea: Do not set PYTHONPATH
Date: Sat, 09 Dec 2023 04:01:25 +0000
Message-ID: <273060.patch.9172370874a4@nixpkgs.nixlore.dev>
In-Reply-To: <273060@nixpkgs.nixlore.dev>
References: <273060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273060/commits/9172370874a4cfbfdc676c5ffd619aa341a41335
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 .../networking/newsreaders/liferea/default.nix        | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/newsreaders/liferea/default.nix b/pkgs/applications/networking/newsreaders/liferea/default.nix
index d7643a6f07e8..0851d0f30e79 100644
--- a/pkgs/applications/networking/newsreaders/liferea/default.nix
+++ b/pkgs/applications/networking/newsreaders/liferea/default.nix
@@ -73,14 +73,9 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  pythonPath = with python3Packages; [
-    pygobject3
-    pycairo
-  ];
-
-  preFixup = ''
-    buildPythonPath "$out $pythonPath"
-    gappsWrapperArgs+=(--prefix PYTHONPATH : "$program_PYTHONPATH")
+  postFixup = ''
+    buildPythonPath ${python3Packages.pycairo}
+    patchPythonScript $out/lib/liferea/plugins/trayicon.py
   '';
 
   passthru.updateScript = gitUpdater {
