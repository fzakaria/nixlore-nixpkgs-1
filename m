From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dazl: refactor
Date: Wed, 07 May 2025 20:07:09 +0000
Message-ID: <405042.patch.dbb781fd59b5@nixpkgs.nixlore.dev>
In-Reply-To: <405042@nixpkgs.nixlore.dev>
References: <405042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405042/commits/dbb781fd59b5e6dc4c374ef0eb68f97b2c000a31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dazl/default.nix           | 59 +++++++++----------
 1 file changed, 28 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/dazl/default.nix b/pkgs/development/python-modules/dazl/default.nix
index 7eed8c62f1c6..9658de515077 100644
--- a/pkgs/development/python-modules/dazl/default.nix
+++ b/pkgs/development/python-modules/dazl/default.nix
@@ -1,26 +1,17 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-
+  fetchFromGitHub,
   poetry-core,
-
-  aiohttp,
   googleapis-common-protos,
   grpcio,
   protobuf,
-  requests,
   semver,
-  toposort,
-
-  #, async_exit_stack
-  #, dataclasses
-  google-auth,
-  oauthlib,
-  prometheus-client,
   pygments,
   pyopenssl,
   typing-extensions,
+  pytestCheckHook,
+  pyyaml,
 }:
 
 buildPythonPackage rec {
@@ -28,40 +19,46 @@ buildPythonPackage rec {
   version = "8.2.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-RwLjvVRAb7B1y0Hqd0lwYiqS8qrL8MhoH92RIMPWLqQ=";
+  src = fetchFromGitHub {
+    owner = "digital-asset";
+    repo = "dazl-client";
+    tag = "v${version}";
+    hash = "sha256-JeAdg+OW3Zd275zIYDmfBaF7RWEb+sLQ7xFIl67L2R8=";
   };
 
   pythonRelaxDeps = [
     "grpcio"
   ];
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
-    aiohttp
+  dependencies = [
     googleapis-common-protos
     grpcio
     protobuf
-    requests
     semver
-    toposort
+    typing-extensions
+  ];
 
-    # optional
+  optional-dependencies = {
+    pygments = [ pygments ];
+    tls-testing = [ pyopenssl ];
+  };
 
-    #async-exit-stack
-    #dataclasses
-    google-auth
-    oauthlib
-    prometheus-client
-    pygments
-    pyopenssl
-    typing-extensions
+  pythonImportsCheck = [ "dazl" ];
+
+  # daml: command not found
+  doCheck = false;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyyaml
   ];
 
-  meta = with lib; {
+  meta = {
     description = "High-level Ledger API client for Daml ledgers";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/digital-asset/dazl-client";
+    changelog = "https://github.com/digital-asset/dazl-client/releases/tag/v${version}";
   };
 }
