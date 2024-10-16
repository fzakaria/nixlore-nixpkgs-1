From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.simple-websocket: 1.0.0 -> 1.1.0
Date: Wed, 16 Oct 2024 15:23:21 +0000
Message-ID: <349064.patch.f1e8d2b37f3d@nixpkgs.nixlore.dev>
In-Reply-To: <349064@nixpkgs.nixlore.dev>
References: <349064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349064/commits/f1e8d2b37f3df1be97defdb22aaf31aef43936ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/miguelgrinberg/simple-websocket/compare/refs/tags/v1.0.0...v1.1.0

Changelog: https://github.com/miguelgrinberg/simple-websocket/blob/1.1.0/CHANGES.md
---
 .../simple-websocket/default.nix              | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/simple-websocket/default.nix b/pkgs/development/python-modules/simple-websocket/default.nix
index a7937b59f6c1..3c2e78338f2a 100644
--- a/pkgs/development/python-modules/simple-websocket/default.nix
+++ b/pkgs/development/python-modules/simple-websocket/default.nix
@@ -3,34 +3,38 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  pythonOlder,
   setuptools,
-  wheel,
   wsproto,
 }:
 
 buildPythonPackage rec {
   pname = "simple-websocket";
-  version = "1.0.0";
-  format = "pyproject";
+  version = "1.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "miguelgrinberg";
     repo = "simple-websocket";
     rev = "refs/tags/v${version}";
-    hash = "sha256-5dUZnbjHzH1sQ93CbFdEoW9j2zY4Z+8wNsYfmOrgC8E=";
+    hash = "sha256-dwL6GUyygNGBXqkkTnsHwFFpa1JAaeWc9ycQNRgTN4I=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-    wheel
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ wsproto ];
+  dependencies = [ wsproto ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "simple_websocket" ];
 
+  disabledTests = [
+    # Tests require network access
+    "SimpleWebSocketClientTestCase"
+  ];
+
   meta = with lib; {
     description = "Simple WebSocket server and client for Python";
     homepage = "https://github.com/miguelgrinberg/simple-websocket";
