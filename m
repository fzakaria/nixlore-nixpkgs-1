From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.plover-stitching: init at 0.1.0
Date: Wed, 09 Oct 2024 16:26:02 +0000
Message-ID: <347535.patch.f2abc7fc2bc2@nixpkgs.nixlore.dev>
In-Reply-To: <347535@nixpkgs.nixlore.dev>
References: <347535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347535/commits/f2abc7fc2bc2053184b5ca5b59fba046f55fce3c
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plover-stitching/default.nix              | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/plover-stitching/default.nix

diff --git a/pkgs/development/python-modules/plover-stitching/default.nix b/pkgs/development/python-modules/plover-stitching/default.nix
new file mode 100644
index 000000000000..22c68233d987
--- /dev/null
+++ b/pkgs/development/python-modules/plover-stitching/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+  plover,
+  setuptools,
+  pythonImportsCheckHook,
+}:
+python3Packages.buildPythonPackage rec {
+  pname = "plover-stitching";
+  version = "0.1.0";
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  meta = with lib; {
+    description = "Write stitched words like T-H-I-S or define stitched sequences like heh-heh-heh";
+    maintainers = with maintainers; [ twey ];
+    license = licenses.gpl2Plus;
+  };
+
+  src = fetchPypi {
+    pname = "plover_stitching";
+    inherit version;
+    hash = "sha256-08wsVTf89kKattOM0Uj/R/heW9zSX7JQBcza8aJJwxc=";
+  };
+
+  # pytestCheckHook disabled because tests rely on an old Plover
+  # testing API
+  nativeCheckInputs = [
+    pythonImportsCheckHook
+  ];
+
+  propagatedBuildInputs = [ plover ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed6712ea9d90..81f00d5bc68f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9896,6 +9896,8 @@ self: super: with self; {
     inherit (pkgs.libsForQt5) wrapQtAppsHook;
   };
 
+  plover-stitching = callPackage ../development/python-modules/plover-stitching { };
+
   plover-stroke = callPackage ../development/python-modules/plover-stroke { };
 
   micloud = callPackage ../development/python-modules/micloud { };
