From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.plover-dict-commands: init at 0.2.5
Date: Tue, 08 Oct 2024 21:32:35 +0000
Message-ID: <347354.patch.77bd8f9cb0c9@nixpkgs.nixlore.dev>
In-Reply-To: <347354@nixpkgs.nixlore.dev>
References: <347354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347354/commits/77bd8f9cb0c9fabf419cdb4fea75a29861cdf1a8
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plover-dict-commands/default.nix          | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/plover-dict-commands/default.nix

diff --git a/pkgs/development/python-modules/plover-dict-commands/default.nix b/pkgs/development/python-modules/plover-dict-commands/default.nix
new file mode 100644
index 000000000000..2fe631d05ebb
--- /dev/null
+++ b/pkgs/development/python-modules/plover-dict-commands/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+  plover,
+  setuptools,
+  setuptools-scm,
+  pythonImportsCheckHook,
+}:
+python3Packages.buildPythonPackage rec {
+  pname = "plover-dict-commands";
+  version = "0.2.5";
+  pyproject = true;
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  meta = with lib; {
+    description = "Plugin for enabling, disabling, and changing the priority of dictionaries in Plover";
+    maintainers = with maintainers; [ twey ];
+    license = licenses.gpl2Plus;
+  };
+
+  src = fetchPypi {
+    pname = "plover_dict_commands";
+    inherit version;
+    hash = "sha256-ki/M5V106YbQMjZQmkTNyBzFboVYi/x0hkLAXqPyk8Q=";
+  };
+
+  nativeCheckInputs = [
+    pythonImportsCheckHook
+  ];
+
+  propagatedBuildInputs = [ plover ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81f00d5bc68f..0c86778d5ffb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9896,6 +9896,8 @@ self: super: with self; {
     inherit (pkgs.libsForQt5) wrapQtAppsHook;
   };
 
+  plover-dict-commands = callPackage ../development/python-modules/plover-dict-commands { };
+
   plover-stitching = callPackage ../development/python-modules/plover-stitching { };
 
   plover-stroke = callPackage ../development/python-modules/plover-stroke { };
