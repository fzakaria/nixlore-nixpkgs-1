From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pycompliace: init at 0.0.1
Date: Fri, 16 Aug 2024 14:46:05 +0000
Message-ID: <335134.patch.af637e8489f0@nixpkgs.nixlore.dev>
In-Reply-To: <335134@nixpkgs.nixlore.dev>
References: <335134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335134/commits/af637e8489f026002d071b23c2ab243d8b24f48b
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/rhmdnd/pycompliance/releases/tag/0.0.1

Co-authored-by: Florian <florian.brandes@posteo.de>
---
 .../python-modules/pycompliance/default.nix   | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycompliance/default.nix

diff --git a/pkgs/development/python-modules/pycompliance/default.nix b/pkgs/development/python-modules/pycompliance/default.nix
new file mode 100644
index 000000000000..af1d976c0471
--- /dev/null
+++ b/pkgs/development/python-modules/pycompliance/default.nix
@@ -0,0 +1,33 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  lib,
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pycompliance";
+  version = "0.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rhmdnd";
+    repo = "pycompliance";
+    rev = version;
+    hash = "sha256-gCrKbKqRDlh9q9bETQ9NEPbf+40WKF1ltfBy6LYjlVw=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  pythonImportsCheck = [ "pycompliance" ];
+
+  meta = {
+    description = "Simply library to represent compliance benchmarks as tree structures";
+    homepage = "https://github.com/rhmdnd/pycompliance";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tochiaha ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d0625948c0b7..7b8140fa845e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10310,6 +10310,8 @@ self: super: with self; {
 
   pycomm3 = callPackage ../development/python-modules/pycomm3 { };
 
+  pycompliance = callPackage ../development/python-modules/pycompliance { };
+
   pycomposefile = callPackage ../development/python-modules/pycomposefile { };
   pycontrol4 = callPackage ../development/python-modules/pycontrol4 { };
 
