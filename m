From: "Dee Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamlink: drop exceptiongroup input
Date: Wed, 15 May 2024 14:41:18 +0000
Message-ID: <311963.patch.9ecb7e18230b@nixpkgs.nixlore.dev>
In-Reply-To: <311963@nixpkgs.nixlore.dev>
References: <311963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311963/commits/9ecb7e18230b9a7b3dfe376237cf762f34ab7261
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exceptiongroup is only used for Python<3.11, and this package currently
builds against Python 3.11
---
 pkgs/applications/video/streamlink/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/streamlink/default.nix b/pkgs/applications/video/streamlink/default.nix
index e5f0cac20b52..4258faa488aa 100644
--- a/pkgs/applications/video/streamlink/default.nix
+++ b/pkgs/applications/video/streamlink/default.nix
@@ -24,6 +24,7 @@ python3Packages.buildPythonApplication rec {
 
   nativeBuildInputs = with python3Packages; [
     setuptools
+    pythonRelaxDepsHook
   ];
 
   nativeCheckInputs = with python3Packages; [
@@ -40,9 +41,14 @@ python3Packages.buildPythonApplication rec {
     "test_no_cache"
   ];
 
+  pythonRemoveDeps = [
+    # only used for Python<3.11, but pythonRuntimeDepsCheckHook will complain
+    # if it's left in
+    "exceptiongroup"
+  ];
+
   propagatedBuildInputs = with python3Packages; [
     certifi
-    exceptiongroup
     isodate
     lxml
     pycountry
@@ -56,6 +62,7 @@ python3Packages.buildPythonApplication rec {
     websocket-client
   ];
 
+
   meta = {
     changelog = "https://github.com/streamlink/streamlink/raw/${version}/CHANGELOG.md";
     description = "CLI for extracting streams from various websites to video player of your choosing";
