From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/45] python3Packages.libpyfoscamcgi: init at 0.0.6
Date: Thu, 03 Jul 2025 17:46:30 +0000
Message-ID: <422162.patch.35fac70ae859@nixpkgs.nixlore.dev>
In-Reply-To: <422162@nixpkgs.nixlore.dev>
References: <422162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422162/commits/35fac70ae85946d938418197b3fe64cbe6fd0024
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libpyfoscamcgi/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/libpyfoscamcgi/default.nix

diff --git a/pkgs/development/python-modules/libpyfoscamcgi/default.nix b/pkgs/development/python-modules/libpyfoscamcgi/default.nix
new file mode 100644
index 000000000000..ebd3e294a6c4
--- /dev/null
+++ b/pkgs/development/python-modules/libpyfoscamcgi/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  defusedxml,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "libpyfoscamcgi";
+  version = "0.0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Foscam-wangzhengyu";
+    repo = "libfoscamcgi";
+    tag = "v${version}";
+    hash = "sha256-L9QGXBEK1cehP/eJ2++Um4WCgQMG5Rv8UAnZg4Mfwu4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    defusedxml
+  ];
+
+  pythonImportsCheck = [ "libpyfoscamcgi" ];
+
+  # tests need access to a camera
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/Foscam-wangzhengyu/libfoscamcgi/releases/tag/${src.tag}";
+    description = "Python Library for Foscam IP Cameras";
+    homepage = "https://github.com/Foscam-wangzhengyu/libfoscamcgi";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 324afdf61bbe..bdc549cf469f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8082,6 +8082,8 @@ self: super: with self; {
 
   libpyfoscam = callPackage ../development/python-modules/libpyfoscam { };
 
+  libpyfoscamcgi = callPackage ../development/python-modules/libpyfoscamcgi { };
+
   libpysal = callPackage ../development/python-modules/libpysal { };
 
   libpyvivotek = callPackage ../development/python-modules/libpyvivotek { };
