From: =?utf-8?q?Matthias_Ri=C3=9Fe?= <m.risse@fz-juelich.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] pythonPackages.skyfield-data: init at 6.0.0
Date: Thu, 13 Jun 2024 15:13:13 +0000
Message-ID: <319585.patch.3abb581f4492@nixpkgs.nixlore.dev>
In-Reply-To: <319585@nixpkgs.nixlore.dev>
References: <319585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319585/commits/3abb581f44923152a3ec2ce68047ef499c43d368
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skyfield-data/default.nix  | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/skyfield-data/default.nix

diff --git a/pkgs/development/python-modules/skyfield-data/default.nix b/pkgs/development/python-modules/skyfield-data/default.nix
new file mode 100644
index 000000000000..1ff7329eaa6e
--- /dev/null
+++ b/pkgs/development/python-modules/skyfield-data/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, mock
+, pytestCheckHook
+, setuptools
+, skyfield
+}:
+
+buildPythonPackage rec {
+  pname = "skyfield-data";
+  version = "6.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "brunobord";
+    repo = pname;
+    rev = version;
+    hash = "sha256-3DyPBgiyMOqoKM7pViHrRLkL52P9XwqYvGZ5Rr0LFeI=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [ mock skyfield ];
+
+  meta = with lib; {
+    homepage = "https://github.com/brunobord/skyfield-data";
+    description = "Minimal data files to work with python-skyfield";
+    license = licenses.mit;
+    maintainers = with maintainers; [ matrss ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5fab3b99fce5..ad6335977c8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14168,6 +14168,8 @@ self: super: with self; {
 
   skyfield = callPackage ../development/python-modules/skyfield { };
 
+  skyfield-data = callPackage ../development/python-modules/skyfield-data { };
+
   skytemple-dtef = callPackage ../development/python-modules/skytemple-dtef { };
 
   skytemple-eventserver = callPackage ../development/python-modules/skytemple-eventserver { };
