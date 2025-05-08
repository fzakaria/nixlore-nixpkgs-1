From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] beetsPackages.audible: Put beets in nativeBuildInputs
Date: Thu, 08 May 2025 07:50:44 +0000
Message-ID: <405156.patch.62f48c9c7968@nixpkgs.nixlore.dev>
In-Reply-To: <405156@nixpkgs.nixlore.dev>
References: <405156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405156/commits/62f48c9c79680115b5a82a3e51ff56ba8106ad97
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/plugins/audible.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/audible.nix b/pkgs/tools/audio/beets/plugins/audible.nix
index f1aee4179ea9..7e090bf2358f 100644
--- a/pkgs/tools/audio/beets/plugins/audible.nix
+++ b/pkgs/tools/audio/beets/plugins/audible.nix
@@ -17,19 +17,21 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-Sds16h+W9t7N755ADPXXDi+SxwouBMxP9ApUqaXedqY=";
   };
 
+  nativeBuildInputs = [
+    beets
+  ];
+
   pythonRelaxDeps = true;
 
   build-system = with python3Packages; [
     hatchling
   ];
 
-  dependencies =
-    [ beets ]
-    ++ (with python3Packages; [
-      markdownify
-      natsort
-      tldextract
-    ]);
+  dependencies = with python3Packages; [
+    markdownify
+    natsort
+    tldextract
+  ];
 
   passthru = {
     updateScript = nix-update-script { };
