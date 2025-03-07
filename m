From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.requests-unixsocket: 0.3.0 -> 0.4.1
Date: Fri, 07 Mar 2025 21:19:44 +0000
Message-ID: <388041.patch.3a3b5f916d75@nixpkgs.nixlore.dev>
In-Reply-To: <388041@nixpkgs.nixlore.dev>
References: <388041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388041/commits/3a3b5f916d75f8689b689ee20d46b95cd982949e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/msabramo/requests-unixsocket/releases/tag/v0.4.1
---
 .../requests-unixsocket/default.nix           | 36 +++++++------------
 1 file changed, 13 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/requests-unixsocket/default.nix b/pkgs/development/python-modules/requests-unixsocket/default.nix
index 12708f749bbe..0ce1066b03a6 100644
--- a/pkgs/development/python-modules/requests-unixsocket/default.nix
+++ b/pkgs/development/python-modules/requests-unixsocket/default.nix
@@ -2,41 +2,30 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
-  pbr,
-  requests,
   pytestCheckHook,
+  requests,
+  setuptools-scm,
+  setuptools,
   waitress,
 }:
 
 buildPythonPackage rec {
   pname = "requests-unixsocket";
-  version = "0.3.0";
-  format = "setuptools";
+  version = "0.4.1";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-KDBCg+qTV9Rf/1itWxHkdwjPv1gGgXqlmyo2Mijulx4=";
+    pname = "requests_unixsocket";
+    inherit version;
+    hash = "sha256-sllhWMNW7O5o0nukaaUiESMKxvsM3otmr7GfDtR6GZU=";
   };
 
-  patches = [
-    # https://github.com/msabramo/requests-unixsocket/pull/69
-    (fetchpatch {
-      name = "urllib3-2-compatibility.patch";
-      url = "https://github.com/msabramo/requests-unixsocket/commit/39b9c64847a52ddc8c6d14ff414a6a7a3f6358d9.patch";
-      hash = "sha256-DFtjhk33JLCu7FW6XI7uf2klNmwzvh2QNwxUb4W223Q=";
-    })
-    # https://github.com/msabramo/requests-unixsocket/pull/72
-    (fetchpatch {
-      name = "requests-2.32-compatibility.patch";
-      url = "https://github.com/msabramo/requests-unixsocket/commit/8b02ed531d8def03b4cf767e8a925be09db43dff.patch";
-      hash = "sha256-rCmdCPGB2gf+aY/AikSCPuzGCYf1GFWcUKraqgS26vc=";
-    })
+  build-system = [
+    setuptools
+    setuptools-scm
   ];
 
-  nativeBuildInputs = [ pbr ];
-
-  propagatedBuildInputs = [ requests ];
+  dependencies = [ requests ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -48,6 +37,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Use requests to talk HTTP via a UNIX domain socket";
     homepage = "https://github.com/msabramo/requests-unixsocket";
+    changelog = "https://github.com/msabramo/requests-unixsocket/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ catern ];
   };
