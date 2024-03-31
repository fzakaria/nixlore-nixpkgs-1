From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python311Packages.aifs: init at 0.0.9
Date: Sun, 31 Mar 2024 13:53:53 +0000
Message-ID: <300481.patch.06bed05cb4db@nixpkgs.nixlore.dev>
In-Reply-To: <300481@nixpkgs.nixlore.dev>
References: <300481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300481/commits/06bed05cb4db6f8469f647c2bce676b829402032
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aifs: fixes
---
 .../python-modules/aifs/default.nix           | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/aifs/default.nix

diff --git a/pkgs/development/python-modules/aifs/default.nix b/pkgs/development/python-modules/aifs/default.nix
new file mode 100644
index 000000000000..28a6c08b8aa3
--- /dev/null
+++ b/pkgs/development/python-modules/aifs/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+, chromadb
+, unstructured
+, pytestCheckHook
+}:
+
+buildPythonPackage {
+  pname = "aifs";
+  # versions are not tagged on github yet
+  version = "0.0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenInterpreter";
+    repo = "aifs";
+    # Releases are not tagged on github yet
+    rev = "912547bfa576f4f8b9f8908b15179173376d630e";
+    hash = "sha256-ki84Ls14jcL6OrvFZmmZfQKReVg/yKqDLXXumVsLrsY=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    chromadb
+    unstructured
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # tests try to download a model
+  doCheck = false;
+
+  pythonImportsCheck = [ "aifs" ];
+
+  meta = with lib; {
+    description = "Local semantic search. Stupidly simple";
+    homepage = "https://github.com/OpenInterpreter/aifs";
+    license = with licenses; [ asl20 mit ];
+    maintainers = with maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33ef31d18848..122241429993 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -127,6 +127,8 @@ self: super: with self; {
 
   aggdraw = callPackage ../development/python-modules/aggdraw { };
 
+  aifs = callPackage ../development/python-modules/aifs { };
+
   aigpy = callPackage ../development/python-modules/aigpy { };
 
   aio-geojson-client = callPackage ../development/python-modules/aio-geojson-client { };
@@ -5842,6 +5844,7 @@ self: super: with self; {
 
   iso-639 = callPackage ../development/python-modules/iso-639 { };
 
+
   iso4217 = callPackage ../development/python-modules/iso4217 { };
 
   iso8601 = callPackage ../development/python-modules/iso8601 { };
