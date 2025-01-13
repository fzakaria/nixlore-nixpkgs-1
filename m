From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.json-stream: 2.3.2 -> 2.3.3
Date: Mon, 13 Jan 2025 09:24:15 +0000
Message-ID: <373396.patch.721c6ab29e70@nixpkgs.nixlore.dev>
In-Reply-To: <373396@nixpkgs.nixlore.dev>
References: <373396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373396/commits/721c6ab29e70fdc8a0e245ac6d11d712445bf876
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/json-stream/default.nix    | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/json-stream/default.nix b/pkgs/development/python-modules/json-stream/default.nix
index fd5f61399f18..a19e038af1ef 100644
--- a/pkgs/development/python-modules/json-stream/default.nix
+++ b/pkgs/development/python-modules/json-stream/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchPypi,
+  httpx,
   iconv,
   pytestCheckHook,
   pythonOlder,
@@ -13,24 +14,27 @@
 
 buildPythonPackage rec {
   pname = "json-stream";
-  version = "2.3.2";
-  format = "pyproject";
+  version = "2.3.3";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-uLRQ6o6OPCOenn440S/tk053o1PBSyl/juNFpc6yW5E=";
+    pname = "json_stream";
+    inherit version;
+    hash = "sha256-iURExowzEXSSZ2PiJPs0t+0/kHSdHBZa/Q9ZMCB1NMQ=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ iconv ];
 
-  propagatedBuildInputs = [
-    requests
-    json-stream-rs-tokenizer
-  ];
+  dependencies = [ json-stream-rs-tokenizer ];
+
+  optional-dependencies = {
+    httpx = [ httpx ];
+    requests = [ requests ];
+  };
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -41,7 +45,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Streaming JSON parser";
     homepage = "https://github.com/daggaz/json-stream";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
