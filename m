From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] bikeshed: 3.7.0 -> 4.2.7
Date: Sat, 02 Nov 2024 14:30:08 +0000
Message-ID: <353139.patch.96a14dbad52e@nixpkgs.nixlore.dev>
In-Reply-To: <353139@nixpkgs.nixlore.dev>
References: <353139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353139/commits/96a14dbad52ea895e31b053543530c4a2ed77237
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bikeshed/default.nix | 34 +++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/bikeshed/default.nix b/pkgs/applications/misc/bikeshed/default.nix
index 244632521bac..64c5ca439829 100644
--- a/pkgs/applications/misc/bikeshed/default.nix
+++ b/pkgs/applications/misc/bikeshed/default.nix
@@ -2,31 +2,46 @@
 , buildPythonApplication
 , fetchPypi
 # build inputs
+, about-time
 , aiofiles
 , aiohttp
+, aiosignal
+, alive-progress
+, async-timeout
 , attrs
 , certifi
+, charset-normalizer
 , cssselect
+, frozenlist
 , html5lib
+, idna
 , isodate
 , json-home-client
+, kdl-py
 , lxml
+, multidict
 , pillow
 , pygments
 , requests
 , result
 , setuptools
+, six
 , tenacity
+, typing-extensions
+, uri-template
+, urllib3
+, webencodings
 , widlparser
+, yarl
 }:
 
 buildPythonApplication rec {
   pname = "bikeshed";
-  version = "3.7.0";
+  version = "4.2.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-3fVo+B71SsJs+XF4+FWH2nz0ouTnpC/02fXYr1C9Jrk=";
+    hash = "sha256-vtZ97brCk+fd/HsA2UHdS17o8rJ/VvSOdhg0MHzlCs8=";
   };
 
   # Relax requirements from "==" to ">="
@@ -37,22 +52,37 @@ buildPythonApplication rec {
   '';
 
   propagatedBuildInputs = [
+    about-time
     aiofiles
     aiohttp
+    aiosignal
+    alive-progress
+    async-timeout
     attrs
     certifi
+    charset-normalizer
     cssselect
+    frozenlist
     html5lib
+    idna
     isodate
     json-home-client
+    kdl-py
     lxml
+    multidict
     pillow
     pygments
     requests
     result
     setuptools
+    six
     tenacity
+    typing-extensions
+    uri-template
+    urllib3
+    webencodings
     widlparser
+    yarl
   ];
 
   checkPhase = ''
