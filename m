From: "hexchen" <hexchen@lilwit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.bundlewrap-teamvault: init at 3.1.3
Date: Wed, 08 Nov 2023 12:39:37 +0000
Message-ID: <266261.patch.dd18f84edae3@nixpkgs.nixlore.dev>
In-Reply-To: <266261@nixpkgs.nixlore.dev>
References: <266261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266261/commits/dd18f84edae3893a9fc3afde359d257c26f403ad
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bundlewrap-teamvault/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/bundlewrap-teamvault/default.nix

diff --git a/pkgs/development/python-modules/bundlewrap-teamvault/default.nix b/pkgs/development/python-modules/bundlewrap-teamvault/default.nix
new file mode 100644
index 000000000000..8190b1436a5b
--- /dev/null
+++ b/pkgs/development/python-modules/bundlewrap-teamvault/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, bundlewrap
+, passlib
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "bundlewrap-teamvault";
+  version = "3.1.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ePGt+XbhTcTrh0bkZHrfM4Uur3oNL7uW78kQHkjXhQ8=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [ bundlewrap passlib requests ];
+
+  # upstream has no checks
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "bwtv"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/trehn/bundlewrap-teamvault";
+    description = "Pull secrets from TeamVault into your BundleWrap repo";
+    license = [ licenses.gpl3 ] ;
+    maintainers = with maintainers; [ hexchen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad4748773e0a..d22a4b638426 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1699,6 +1699,8 @@ self: super: with self; {
 
   bundlewrap = callPackage ../development/python-modules/bundlewrap { };
 
+  bundlewrap-teamvault = callPackage ../development/python-modules/bundlewrap-teamvault { };
+
   busypie = callPackage ../development/python-modules/busypie { };
 
   bx-py-utils = callPackage ../development/python-modules/bx-py-utils { };
