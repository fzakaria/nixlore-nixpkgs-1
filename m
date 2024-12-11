From: "Frederik Hansen" <frederik@altofte.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.octave-kernel: init at 0.36.0
Date: Wed, 11 Dec 2024 19:31:51 +0000
Message-ID: <364327.patch.9575a71ce795@nixpkgs.nixlore.dev>
In-Reply-To: <364327@nixpkgs.nixlore.dev>
References: <364327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364327/commits/9575a71ce795d03051bce112ab02dce3c00c3ad1
X-GitHub-Login: fred441a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows people to use the popular GNU octave scientific programming language in jupyter. https://github.com/Calysto/octave_kernel
---
 .../python-modules/octave-kernel/default.nix  | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/octave-kernel/default.nix

diff --git a/pkgs/development/python-modules/octave-kernel/default.nix b/pkgs/development/python-modules/octave-kernel/default.nix
new file mode 100644
index 000000000000..844748aa1961
--- /dev/null
+++ b/pkgs/development/python-modules/octave-kernel/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  hatchling,
+  metakernel,
+  jupyter-client,
+  ipykernel,
+  nbconvert,
+  pytest,
+  fetchFromGitHub,
+}:
+
+buildPythonPackage rec {
+  pname = "octave_kernel";
+  version = "0.36.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "Calysto";
+    repo = "octave_kernel";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/EmKUWCqlFlpJugIx7PLL99KJ5Lhyb/ropmfe9Symlw=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    metakernel
+    jupyter-client
+    ipykernel
+  ];
+
+  optional-dependencies = {
+    test = [
+      pytest
+      nbconvert
+    ];
+  };
+
+  meta = with lib; {
+    description = "A Jupyter kernel for Octave.";
+    license = licenses.bsd3;
+    homepage = "https://github.com/Calysto/octave_kernel";
+    maintainers = with maintainers; [ fred441a ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 635c2d2ac947..742249328f12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9449,6 +9449,8 @@ self: super: with self; {
     tesseract = pkgs.tesseract5;
   };
 
+  octave-kernel = callPackage ../development/python-modules/octave-kernel {};
+
   od = callPackage ../development/python-modules/od { };
 
   oddsprout = callPackage ../development/python-modules/oddsprout { };
