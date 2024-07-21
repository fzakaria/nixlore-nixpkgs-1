From: "ifurther" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jianpu-ly: init at 1.801
Date: Sun, 21 Jul 2024 12:23:36 +0000
Message-ID: <328894.patch.ff0cde38b126@nixpkgs.nixlore.dev>
In-Reply-To: <328894@nixpkgs.nixlore.dev>
References: <328894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328894/commits/ff0cde38b126fbc9f3e4ca5b14a55ba37159fa23
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jianpu-ly/default.nix      | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/jianpu-ly/default.nix

diff --git a/pkgs/development/python-modules/jianpu-ly/default.nix b/pkgs/development/python-modules/jianpu-ly/default.nix
new file mode 100644
index 000000000000..411f7df5ee45
--- /dev/null
+++ b/pkgs/development/python-modules/jianpu-ly/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  lilypond,
+}:
+
+buildPythonPackage rec {
+  pname = "jianpu-ly";
+  version = "1.801";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "jianpu_ly";
+    hash = "sha256-piK9Ym94cKdaHGz/ogX7ylyAF1ww0jCdRXnHN6lu2MI=";
+  };
+
+  dependencies = [ lilypond ];
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "jianpu_ly" ];
+
+  # no tests in shipped with upstream
+  doCheck = false;
+
+  meta = {
+    homepage = "https://ssb22.user.srcf.net/mwrhome/jianpu-ly.html";
+    description = "Assists with printing jianpu";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ifurther ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac6b04ff3897..a332b2953d93 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6285,6 +6285,8 @@ self: super: with self; {
 
   jenkins-job-builder = callPackage ../development/python-modules/jenkins-job-builder { };
 
+  jianpu-ly = callPackage ../development/python-modules/jianpu-ly { };
+
   jieba = callPackage ../development/python-modules/jieba { };
 
   jinja2 = callPackage ../development/python-modules/jinja2 { };
