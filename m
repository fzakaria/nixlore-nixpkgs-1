From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.web3: 6.5.0 -> 6.20.3
Date: Mon, 26 Aug 2024 20:01:25 +0000
Message-ID: <337542.patch.b7634b5f7765@nixpkgs.nixlore.dev>
In-Reply-To: <337542@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542/commits/b7634b5f776581abd9bcecfd3ca7d7b135678c1a
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/web3/default.nix           | 42 +++++++++----------
 1 file changed, 19 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
index 49415d090f5c..2b23e3a7fd88 100644
--- a/pkgs/development/python-modules/web3/default.nix
+++ b/pkgs/development/python-modules/web3/default.nix
@@ -16,45 +16,41 @@
   protobuf,
   requests,
   websockets,
+  pyunormalize,
 }:
 
 buildPythonPackage rec {
   pname = "web3";
-  version = "6.5.0";
+  version = "6.20.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "web3.py";
     rev = "v${version}";
-    hash = "sha256-RNWCZQjcse415SSNkHhMWckDcBJGFZnjisckF7gbYY8=";
+    hash = "sha256-lxCd1Cc79SW8uQrKom9Lqeb7VPuj2nKFlCj51EgSSuk=";
   };
 
   # Note: to reflect the extra_requires in main/setup.py.
-  passthru.optional-dependencies = {
+  optional-dependencies = {
     ipfs = [ ipfshttpclient ];
   };
 
-  propagatedBuildInputs =
-    [
-      aiohttp
-      eth-abi
-      eth-account
-      eth-hash
-    ]
-    ++ eth-hash.optional-dependencies.pycryptodome
-    ++ [
-      eth-typing
-      eth-utils
-      hexbytes
-      jsonschema
-      lru-dict
-      protobuf
-      requests
-      websockets
-    ];
+  dependencies = [
+    aiohttp
+    eth-abi
+    eth-account
+    eth-hash
+    eth-typing
+    eth-utils
+    hexbytes
+    jsonschema
+    lru-dict
+    protobuf
+    requests
+    websockets
+    pyunormalize
+  ] ++ eth-hash.optional-dependencies.pycryptodome;
 
   # TODO: package eth-tester required for tests
   doCheck = false;
