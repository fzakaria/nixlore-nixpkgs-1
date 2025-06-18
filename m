From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-tzlocal: init at 5.1.0.1
Date: Wed, 18 Jun 2025 15:05:50 +0000
Message-ID: <417885.patch.4c7f49cd6113@nixpkgs.nixlore.dev>
In-Reply-To: <417885@nixpkgs.nixlore.dev>
References: <417885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417885/commits/4c7f49cd61138bf7b584301444052d02537f11ff
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-tzlocal/default.nix  | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/types-tzlocal/default.nix

diff --git a/pkgs/development/python-modules/types-tzlocal/default.nix b/pkgs/development/python-modules/types-tzlocal/default.nix
new file mode 100644
index 000000000000..676f3f72e906
--- /dev/null
+++ b/pkgs/development/python-modules/types-tzlocal/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  types-pytz,
+}:
+
+buildPythonPackage rec {
+  pname = "types-tzlocal";
+  version = "5.1.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-uEoRXAxo8ND6mvHFfwZF7u8OU5FHgG+vH5WsOsAc5Hs=";
+  };
+
+  propagatedBuildInputs = [
+    types-pytz
+  ];
+
+  # Module doesn't have tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "tzlocal-stubs"
+  ];
+
+  meta = with lib; {
+    description = "Typing stubs for tzlocal";
+    homepage = "https://github.com/python/typeshed";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ YorikSar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 95f3fe42791a..865fcfd85b60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18611,6 +18611,8 @@ self: super: with self; {
 
   types-tqdm = callPackage ../development/python-modules/types-tqdm { };
 
+  types-tzlocal = callPackage ../development/python-modules/types-tzlocal { };
+
   types-ujson = callPackage ../development/python-modules/types-ujson { };
 
   types-urllib3 = callPackage ../development/python-modules/types-urllib3 { };
