From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyside6-essentials: init at 6.7.0
Date: Fri, 24 Nov 2023 06:06:47 +0000
Message-ID: <269569.patch.a41ada507615@nixpkgs.nixlore.dev>
In-Reply-To: <269569@nixpkgs.nixlore.dev>
References: <269569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269569/commits/a41ada5076157fddef23e236c5da8cd3f141b5fa
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyside6-essentials/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyside6-essentials/default.nix

diff --git a/pkgs/development/python-modules/pyside6-essentials/default.nix b/pkgs/development/python-modules/pyside6-essentials/default.nix
new file mode 100644
index 000000000000..553310a88f87
--- /dev/null
+++ b/pkgs/development/python-modules/pyside6-essentials/default.nix
@@ -0,0 +1,51 @@
+{ autoPatchelfHook
+, buildPythonPackage
+, fetchurl
+, lib
+, shiboken6
+
+  # libraries
+, gtk3
+, libxkbcommon
+, mysql80
+, postgresql
+, qt6
+, unixODBC
+}:
+
+buildPythonPackage rec {
+  pname = "pyside6-essentials";
+  inherit (shiboken6) version;
+  format = "wheel";
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/d8/f7/7a8a0c3a87fc9a898a521ae34aea5806f71f7bef1a0e032a6d954550fcea/PySide6_Essentials-${version}-cp39-abi3-manylinux_2_28_x86_64.whl";
+    sha256 = "sha256-4BMjj+QFlrgEBo40rBc1FJQ6Qb+OX7tO38fDCwBDG9U=";
+  };
+
+  propagatedBuildInputs = [
+    shiboken6
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    gtk3 # libgtk-3.so.0 and more
+    libxkbcommon # libxkbcommon.so.0
+    mysql80 # libmysqlclient.so.21
+    postgresql.lib # libpq.so.5
+    qt6.full # libGL.so.1, and more
+    unixODBC # libodbc.so.2
+  ];
+
+  autoPatchelfIgnoreMissingDeps = [ "libmimerapi.so" ]; # not in nixpkgs yet
+
+  meta = with lib; {
+    description = "Python bindings for Qt (Essentials)";
+    homepage = "https://www.pyside.org";
+    license = licenses.lgpl3; # unsure which LGPL version
+    maintainers = with maintainers; [ getpsyched ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 180c167c1f82..395da334386a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11832,6 +11832,8 @@ self: super: with self; {
     inherit (pkgs) cmake ninja;
   });
 
+  pyside6-essentials = callPackage ../development/python-modules/pyside6-essentials { };
+
   pysigma = callPackage ../development/python-modules/pysigma { };
 
   pysigma-backend-elasticsearch = callPackage ../development/python-modules/pysigma-backend-elasticsearch { };
