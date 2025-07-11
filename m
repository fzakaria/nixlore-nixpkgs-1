From: "jokatzke" <jokatzke@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pybloomfilter3: init at 0.7.3
Date: Fri, 11 Jul 2025 13:17:07 +0000
Message-ID: <424318.patch.62faa0f26d9b@nixpkgs.nixlore.dev>
In-Reply-To: <424318@nixpkgs.nixlore.dev>
References: <424318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424318/commits/62faa0f26d9bec304c697f9e0cd9bed86fd56e21
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybloomfilter3/default.nix | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybloomfilter3/default.nix

diff --git a/pkgs/development/python-modules/pybloomfilter3/default.nix b/pkgs/development/python-modules/pybloomfilter3/default.nix
new file mode 100644
index 000000000000..59d4a513df0b
--- /dev/null
+++ b/pkgs/development/python-modules/pybloomfilter3/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build
+  setuptools,
+  cython,
+  # check
+  pytest,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pybloomfilter3";
+  version = "0.7.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cavoq";
+    repo = "pybloomfiltermmap3";
+    rev = "237631c181423c42043ba8003a305dd1d8e0b700"; # repo has no tags or branches
+    hash = "sha256-vUaU0U5Smmm+k+i54uKu/R2qpoCbdq3LrjU4/BBEMq8=";
+  };
+
+  build-system = [
+    setuptools
+    cython
+  ];
+
+  # tests are not discovered by pytestCheckHook
+  nativeCheckInputs = [ pytest ];
+  checkPhase = ''
+    runHook preCheck
+    python -m unittest discover -s tests -p "*.py"
+    runHook postCheck
+  '';
+
+  meta = {
+    changelog = "https://github.com/prashnts/pybloomfilter3/blob/${finalAttrs.src.rev}/CHANGELOG";
+    description = "Fast Python Bloom Filter using Mmap";
+    homepage = "https://github.com/prashnts/pybloomfilter3";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jokatzke ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 566ff9ef990e..7ed7c0724307 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13130,6 +13130,8 @@ self: super: with self; {
 
   pybloom-live = callPackage ../development/python-modules/pybloom-live { };
 
+  pybloomfilter3 = callPackage ../development/python-modules/pybloomfilter3 { };
+
   pyblu = callPackage ../development/python-modules/pyblu { };
 
   pybluez = callPackage ../development/python-modules/pybluez { inherit (pkgs) bluez; };
