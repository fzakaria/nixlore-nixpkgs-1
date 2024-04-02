From: "Julio" <julio.grillo98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rawpy: init at 0.19.1
Date: Tue, 02 Apr 2024 18:20:10 +0000
Message-ID: <301017.patch.ff94c03981cf@nixpkgs.nixlore.dev>
In-Reply-To: <301017@nixpkgs.nixlore.dev>
References: <301017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301017/commits/ff94c03981cf03039f5ae82c4a652178613e3c32
X-GitHub-Login: ear7h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../python-modules/rawpy/default.nix          | 58 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/rawpy/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b3ec4fc0140a..c630b20e68d2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5439,6 +5439,12 @@
     githubId = 424946;
     name = "James Earl Douglas";
   };
+  ear7h = {
+    email = "julio.grillo98@gmail.com";
+    github = "ear7h";
+    githubId = 23175084;
+    name = "Julio Grillo";
+  };
   EBADBEEF = {
     name = "EBADBEEF";
     email = "errno@ebadf.com";
diff --git a/pkgs/development/python-modules/rawpy/default.nix b/pkgs/development/python-modules/rawpy/default.nix
new file mode 100644
index 000000000000..2cec98978330
--- /dev/null
+++ b/pkgs/development/python-modules/rawpy/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pkg-config
+, numpy
+, libraw
+, pythonOlder
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "rawpy";
+  version = "0.19.1";
+
+  disabled = pythonOlder "3.8";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "letmaik";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-4/3aDCZWHO9c+HgRC+jLuN9qjNSE2HEN74CLR+Y8i68=";
+  };
+
+  RAWPY_USE_SYSTEM_LIBRAW = "1";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    libraw
+  ];
+
+  buildInputs = [
+    cython
+  ];
+
+  nativeCheckInputs = [
+    scikit-image
+    opencv4
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "rawpy"
+  ];
+
+  meta = with lib; {
+    description = "rawpy is an easy-to-use Python wrapper for the LibRaw library. It also contains some extra functionality for finding and repairing hot/dead pixels";
+    homepage = "https://github.com/letmaik/rawpy/tree/main";
+    changelog = "https://github.com/letmaik/rawpy/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ear7h ];
+  };
+}
