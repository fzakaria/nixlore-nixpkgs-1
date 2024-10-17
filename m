From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3.pkgs.geoarrow-types: init at 0.2.0
Date: Thu, 17 Oct 2024 15:53:28 +0000
Message-ID: <349312.patch.5f6dd3654ce8@nixpkgs.nixlore.dev>
In-Reply-To: <349312@nixpkgs.nixlore.dev>
References: <349312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349312/commits/5f6dd3654ce8bb2dd7f6b7f8a8f8dc0950343c11
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geoarrow-types/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/geoarrow-types/default.nix

diff --git a/pkgs/development/python-modules/geoarrow-types/default.nix b/pkgs/development/python-modules/geoarrow-types/default.nix
new file mode 100644
index 000000000000..366fa20eeee4
--- /dev/null
+++ b/pkgs/development/python-modules/geoarrow-types/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  pytestCheckHook,
+  pyarrow,
+  setuptools-scm,
+}:
+buildPythonPackage rec {
+  pname = "geoarrow-types";
+  version = "0.2.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    repo = "geoarrow-python";
+    owner = "geoarrow";
+    rev = "refs/tags/geoarrow-types-${version}";
+    hash = "sha256-LySb4AsRuSirDJ73MAPpnMwPM2WFfG6X82areR4Y4lI=";
+  };
+
+  sourceRoot = "${src.name}/geoarrow-types";
+
+  build-system = [ setuptools-scm ];
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyarrow
+  ];
+
+  pythonImportsCheck = [ "geoarrow.types" ];
+
+  meta = with lib; {
+    description = "PyArrow types for geoarrow";
+    homepage = "https://github.com/geoarrow/geoarrow-python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      cpcloud
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61fd9424c546..ef18f89beb47 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4964,6 +4964,8 @@ self: super: with self; {
 
   geoalchemy2 = callPackage ../development/python-modules/geoalchemy2 { };
 
+  geoarrow-types = callPackage ../development/python-modules/geoarrow-types { };
+
   geocachingapi = callPackage ../development/python-modules/geocachingapi { };
 
   geocoder = callPackage ../development/python-modules/geocoder { };
