From: "Pablo Fraile Alonso" <pablo@pablofraile.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.insightface: refactor
Date: Mon, 28 Oct 2024 15:36:05 +0000
Message-ID: <351917.patch.f3048326c03b@nixpkgs.nixlore.dev>
In-Reply-To: <351917@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917/commits/f3048326c03bde4889f33bd563ba99556267f32f
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../im/immich-machine-learning/package.nix    | 18 +++++++------
 .../python-modules/insightface/default.nix    | 25 ++++++++++---------
 2 files changed, 23 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 3b3d3fa423af..c460ed6df6c7 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -57,14 +57,16 @@ python.pkgs.buildPythonApplication rec {
     ]
     ++ uvicorn.optional-dependencies.standard;
 
-  nativeCheckInputs =
-    with python.pkgs;
-    [
-      httpx
-      pytest-asyncio
-      pytest-mock
-    ]
-    ++ lib.optionals (stdenv.buildPlatform.system != "aarch64-linux") [ pytestCheckHook ];
+  # aarch64-linux tries to get cpu information from /sys, which isn't available
+  # inside the nix build sandbox.
+  doCheck = stdenv.buildPlatform.system != "aarch64-linux";
+
+  nativeCheckInputs = with python.pkgs; [
+    httpx
+    pytest-asyncio
+    pytest-mock
+    pytestCheckHook
+  ];
 
   postInstall = ''
     mkdir -p $out/share/immich
diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
index 686717fd7884..534149a1dd97 100644
--- a/pkgs/development/python-modules/insightface/default.nix
+++ b/pkgs/development/python-modules/insightface/default.nix
@@ -60,22 +60,23 @@ buildPythonPackage rec {
 
   # aarch64-linux tries to get cpu information from /sys, which isn't available
   # inside the nix build sandbox.
-  pythonImportsCheck = lib.optionals (stdenv.buildPlatform.system != "aarch64-linux") [
+  dontUsePythonImportsCheck = stdenv.buildPlatform.system == "aarch64-linux";
+
+  passthru.tests = lib.optionalAttrs (stdenv.buildPlatform.system != "aarch64-linux") {
+    version = testers.testVersion {
+      package = insightface;
+      command = "insightface-cli --help";
+      # Doesn't support --version but we still want to make sure the cli is executable
+      # and returns the help output
+      version = "help";
+    };
+  };
+
+  pythonImportsCheck = [
     "insightface"
     "insightface.app"
     "insightface.data"
   ];
-  passthru.tests.version =
-    if (stdenv.buildPlatform.system != "aarch64-linux") then
-      testers.testVersion {
-        package = insightface;
-        command = "insightface-cli --help";
-        # Doesn't support --version but we still want to make sure the cli is executable
-        # and returns the help output
-        version = "help";
-      }
-    else
-      null;
 
   doCheck = false; # Upstream has no tests
 
