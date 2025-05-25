From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lib50: init at 2.0.9
Date: Sun, 25 May 2025 20:05:48 +0000
Message-ID: <410911.patch.f72358440979@nixpkgs.nixlore.dev>
In-Reply-To: <410911@nixpkgs.nixlore.dev>
References: <410911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410911/commits/f72358440979a87c6960586d6d20fe6b785ee74c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used for check50 package.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/lib50/default.nix          | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/lib50/default.nix

diff --git a/pkgs/development/python-modules/lib50/default.nix b/pkgs/development/python-modules/lib50/default.nix
new file mode 100644
index 000000000000..4dedfc40b05b
--- /dev/null
+++ b/pkgs/development/python-modules/lib50/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  attrs,
+  pexpect,
+  pyyaml,
+  requests,
+  termcolor,
+  jellyfish,
+  cryptography,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "lib50";
+  version = "3.0.12";
+  pyproject = true;
+
+  # latest GitHub release is several years old. Pypi is up to date.
+  src = fetchPypi {
+    pname = "lib50";
+    inherit version;
+    hash = "sha256-Fc4Hb1AbSeetK3gH1/dRCUfHGDlMzfzgF1cnK3Se01U=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    attrs
+    pexpect
+    pyyaml
+    requests
+    termcolor
+    jellyfish
+    cryptography
+  ];
+
+  pythonRelaxDeps = [
+    "attrs"
+    "pyyaml"
+    "termcolor"
+    "jellyfish"
+  ];
+
+  pythonImportsCheck = [ "lib50" ];
+
+  # latest GitHub release is several years old and doesn't include
+  # tests and neither does pypi version include tests
+  doCheck = false;
+
+  meta = {
+    description = "CS50's own internal library used in many of its tools";
+    homepage = "https://github.com/cs50/lib50";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7517bfd26122..62d1ca5855c2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7791,6 +7791,8 @@ self: super: with self; {
 
   lib4vex = callPackage ../development/python-modules/lib4vex { };
 
+  lib50 = callPackage ../development/python-modules/lib50 { };
+
   libagent = callPackage ../development/python-modules/libagent { };
 
   libais = callPackage ../development/python-modules/libais { };
