From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.fireworks-ai: 0.15.13 -> 0.17.16
Date: Sat, 14 Jun 2025 18:50:02 +0000
Message-ID: <416762.patch.c9be4e509ea3@nixpkgs.nixlore.dev>
In-Reply-To: <416762@nixpkgs.nixlore.dev>
References: <416762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416762/commits/c9be4e509ea3e8a0614443a559ce4ad5f28c4be3
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fireworks-ai/default.nix   | 102 ++++++++++++++++--
 1 file changed, 91 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
index acdbd3815c56..7006fbfddf3f 100644
--- a/pkgs/development/python-modules/fireworks-ai/default.nix
+++ b/pkgs/development/python-modules/fireworks-ai/default.nix
@@ -4,15 +4,26 @@
   fetchPypi,
 
   # build-system
-  setuptools,
-  versioneer,
+  pdm-backend,
+
+  # local dependencies
+  black,
+  mypy,
 
   # dependencies
-  httpx,
-  httpx-ws,
+  grpcio,
+  grpclib,
   httpx-sse,
-  pydantic,
+  httpx-ws,
+  httpx,
+  mmh3,
+  openai,
   pillow,
+  protobuf,
+  pydantic,
+  python-dateutil,
+  rich,
+  typing-extensions,
 
   # optional dependencies
   fastapi,
@@ -25,29 +36,98 @@
   tqdm,
 }:
 
+let
+  asyncstdlib-fw = buildPythonPackage rec {
+    pname = "asyncstdlib_fw";
+    version = "3.13.2";
+    pyproject = true;
+
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-Ua0JTCBMWTbDBA84wy/W1UmzkcmA8h8foJW2X7aAah8=";
+    };
+
+    build-system = [
+      pdm-backend
+    ];
+
+    dependencies = [
+      black
+      mypy
+    ];
+
+    pythonImportsCheck = [
+      "asyncstdlib"
+    ];
+  };
+
+  betterproto-fw = buildPythonPackage rec {
+    pname = "betterproto_fw";
+    version = "2.0.3";
+    pyproject = true;
+
+    src = fetchPypi {
+      inherit version pname;
+      hash = "sha256-ut5GchUiTygHhC2hj+gSWKCoVnZrrV8KIKFHTFzba5M=";
+    };
+
+    build-system = [
+      pdm-backend
+    ];
+
+    dependencies = [
+      grpclib
+      python-dateutil
+      typing-extensions
+    ];
+
+    pythonImportsCheck = [
+      "betterproto"
+    ];
+
+  };
+in
 buildPythonPackage rec {
   pname = "fireworks-ai";
-  version = "0.15.13";
+  version = "0.17.16";
   pyproject = true;
 
   # no source available
   src = fetchPypi {
     pname = "fireworks_ai";
     inherit version;
-    hash = "sha256-ZZSF4R1HOYpNmKnL2OPWoUwdSJJ2j2e3+hzW0QH55io=";
+    hash = "sha256-WblcAaYjnzwPS4n5rixNHbHLNGTE3bTPXvQ9lYZ1f9A=";
   };
 
   build-system = [
-    setuptools
-    versioneer
+    pdm-backend
+  ];
+
+  pythonRelaxDeps = [
+    "protobuf"
   ];
 
   dependencies = [
+    asyncstdlib-fw
+    betterproto-fw
+    grpcio
+    grpclib
+    httpx
     httpx
-    httpx-ws
     httpx-sse
-    pydantic
+    httpx-sse
+    httpx-ws
+    httpx-ws
+    mmh3
+    openai
+    pillow
     pillow
+    protobuf
+    pydantic
+    pydantic
+    python-dateutil
+    rich
+    typing-extensions
   ];
 
   optional-dependencies = {
