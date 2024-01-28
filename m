From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mov-cli: refactor
Date: Sun, 28 Jan 2024 17:57:19 +0000
Message-ID: <284587.patch.96e4f532f20c@nixpkgs.nixlore.dev>
In-Reply-To: <284587@nixpkgs.nixlore.dev>
References: <284587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284587/commits/96e4f532f20ca53bb74abea24049ea74e5892798
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- get rid of rec
- sha256 -> hash
- extra dependencies
---
 pkgs/applications/video/mov-cli/default.nix | 52 +++++++++++++++------
 1 file changed, 38 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/video/mov-cli/default.nix b/pkgs/applications/video/mov-cli/default.nix
index 829c4b83778d..5fab5f9d5588 100644
--- a/pkgs/applications/video/mov-cli/default.nix
+++ b/pkgs/applications/video/mov-cli/default.nix
@@ -1,40 +1,64 @@
 { lib
-, python3
 , fetchFromGitHub
+, ffmpeg
+, fzf
 , mpv
+, python3
 }:
 
-python3.pkgs.buildPythonPackage rec {
+let
   pname = "mov-cli";
   version = "1.5.4";
-  format = "pyproject";
+in
+python3.pkgs.buildPythonPackage {
+  inherit pname version;
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mov-cli";
     repo = "mov-cli";
     rev = version;
-    sha256 = "sha256-WhoP4FcoO9+O9rfpC3oDQkVIpVOqxfdLRygHgf1O01g=";
+    hash = "sha256-WhoP4FcoO9+O9rfpC3oDQkVIpVOqxfdLRygHgf1O01g=";
   };
-  makeWrapperArgs = [
-    "--prefix" "PATH" ":" "${lib.getBin mpv}/bin"
-  ];
 
   propagatedBuildInputs = with python3.pkgs; [
-    poetry-core
+    beautifulsoup4
+    click
+    colorama
+    httpx
     krfzf-py
+    lxml
+    poetry-core
     pycrypto
     setuptools
-    httpx
-    click
-    beautifulsoup4
-    colorama
+    six
+    tldextract
+  ];
+
+  nativeBuildInputs = [
+    python3.pkgs.pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "httpx"
+    "tldextract"
+  ];
+
+  makeWrapperArgs = let
+    binPath = lib.makeBinPath [
+      ffmpeg
+      fzf
+      mpv
+    ];
+  in [
+    "--prefix PATH : ${binPath}"
   ];
 
   meta = with lib; {
     homepage = "https://github.com/mov-cli/mov-cli";
     description = "A cli tool to browse and watch movies";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ baitinq ];
+    license = with lib.licenses; [ gpl3Only ];
     mainProgram = "mov-cli";
+    maintainers = with lib.maintainers; [ baitinq ];
   };
 }
