From: "maryjane" <ndukauba.oluchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.urwid-satext: init at 0.8.0-unstable-2023-04-08
Date: Mon, 05 May 2025 13:30:58 +0000
Message-ID: <404373.patch.d65dcb5da828@nixpkgs.nixlore.dev>
In-Reply-To: <404373@nixpkgs.nixlore.dev>
References: <404373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404373/commits/d65dcb5da828a0e617294d59e492a9e71d20a54a
X-GitHub-Login: OluchiTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/urwid-satext/default.nix   | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/urwid-satext/default.nix

diff --git a/pkgs/development/python-modules/urwid-satext/default.nix b/pkgs/development/python-modules/urwid-satext/default.nix
new file mode 100644
index 000000000000..ca58706767ff
--- /dev/null
+++ b/pkgs/development/python-modules/urwid-satext/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchhg,
+  setuptools,
+  urwid,
+}:
+
+buildPythonPackage rec {
+  pname = "urwid-satext";
+  version = "0.8.0-unstable-2023-04-08";
+  pyproject = true;
+
+  src = fetchhg {
+    url = "https://repos.goffi.org/urwid-satext";
+    rev = "6689aa54b20cb38731c68d4d39d86d01d25c21fa";
+    hash = "sha256-llCONyYV2kVVmT4EsugnW9j5X5PIeYEnnk4i5rQnE0w=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    urwid
+  ];
+
+  pythonImportsCheck = [
+    "urwid_satext"
+  ];
+
+  meta = {
+    description = "SàT extension widgets for Urwid";
+    homepage = "https://libervia.org";
+    changelog = "https://repos.goffi.org/urwid-satext/file/${src.rev}/CHANGELOG";
+    license = lib.licenses.lgpl3Plus;
+    teams = with lib.teams; [ ngi ];
+    maintainers = [ lib.maintainers.oluchitheanalyst ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb05b2d1c6de..f9526a0f4d4c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18493,6 +18493,8 @@ self: super: with self; {
 
   urwid-readline = callPackage ../development/python-modules/urwid-readline { };
 
+  urwid-satext = callPackage ../development/python-modules/urwid-satext { };
+
   urwidgets = callPackage ../development/python-modules/urwidgets { };
 
   urwidtrees = callPackage ../development/python-modules/urwidtrees { };
