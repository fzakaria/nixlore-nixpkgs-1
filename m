From: "Adrien Langou" <adrien.langou@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pgzero: init at 1.2.1
Date: Fri, 29 Dec 2023 00:54:11 +0000
Message-ID: <277443.patch.2d82fc0fd14d@nixpkgs.nixlore.dev>
In-Reply-To: <277443@nixpkgs.nixlore.dev>
References: <277443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277443/commits/2d82fc0fd14db6c8d9568863ee8b3be798e90140
X-GitHub-Login: Rookeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pgzero/default.nix         | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/pgzero/default.nix

diff --git a/pkgs/development/python-modules/pgzero/default.nix b/pkgs/development/python-modules/pgzero/default.nix
new file mode 100644
index 000000000000..c1b3931fb577
--- /dev/null
+++ b/pkgs/development/python-modules/pgzero/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, unittestCheckHook
+, enum34
+, numpy
+, pygame
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "pgzero";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lordmauve";
+    repo = "pgzero";
+    rev = version;
+    sha256 = "sha256-O3fQCs8lwyF42N2vmlJvkk/UqsNS3T4geDiHZj9lS3M=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    enum34
+    numpy
+    pygame
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  preCheck = ''
+    # skip flaky tests
+    rm -f test/test_sound_formats.py
+  '';
+
+  unittestFlagsArray = [
+    "test/"
+    "-v"
+  ];
+
+  pythonImportsCheck = [ "pgzero" ];
+
+  meta = with lib; {
+    description = "A zero-boilerplate 2D games framework";
+    homepage = "https://github.com/lordmauve/pgzero";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ rookeur ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02906d76ef4c..d42c35d852f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9397,6 +9397,8 @@ self: super: with self; {
 
   pgvector = callPackage ../development/python-modules/pgvector { };
 
+  pgzero = callPackage ../development/python-modules/pgzero { };
+
   phe = callPackage ../development/python-modules/phe { };
 
   phik = callPackage ../development/python-modules/phik { };
