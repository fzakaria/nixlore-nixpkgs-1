From: "hexchen" <hexchen@lilwit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.bundlewrap-keepass: init at 0.1.0
Date: Wed, 08 Nov 2023 12:23:10 +0000
Message-ID: <266258.patch.9137a06f9408@nixpkgs.nixlore.dev>
In-Reply-To: <266258@nixpkgs.nixlore.dev>
References: <266258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266258/commits/9137a06f940826a94431b8bf8452130c428c44de
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bundlewrap-keepass/default.nix            | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/bundlewrap-keepass/default.nix

diff --git a/pkgs/development/python-modules/bundlewrap-keepass/default.nix b/pkgs/development/python-modules/bundlewrap-keepass/default.nix
new file mode 100644
index 000000000000..82c09dbc1080
--- /dev/null
+++ b/pkgs/development/python-modules/bundlewrap-keepass/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, bundlewrap
+, pykeepass
+}:
+
+buildPythonPackage rec {
+  pname = "bundlewrap-keepass";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-P41VtI8VIqSp1IXe7fzKDBGmmXmDLRm7v1qV1g35IC4";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [ bundlewrap pykeepass ];
+
+  # upstream has no checks
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "bwkeepass"
+  ];
+
+  meta = with lib; {
+    homepage = "https://pypi.org/project/bundlewrap-keepass";
+    description = "Use secrets from keepass in your BundleWrap repo";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ hexchen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6745be677d11..7b6015544d7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1804,6 +1804,8 @@ self: super: with self; {
 
   bundlewrap = callPackage ../development/python-modules/bundlewrap { };
 
+  bundlewrap-keepass = callPackage ../development/python-modules/bundlewrap-keepass { };
+
   bundlewrap-teamvault = callPackage ../development/python-modules/bundlewrap-teamvault { };
 
   busypie = callPackage ../development/python-modules/busypie { };
