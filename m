From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttkbootstrap: init at 1.10.1
Date: Tue, 05 Nov 2024 18:36:04 +0000
Message-ID: <353883.patch.95c274e8f2de@nixpkgs.nixlore.dev>
In-Reply-To: <353883@nixpkgs.nixlore.dev>
References: <353883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353883/commits/95c274e8f2debb795d797bdfa14a2b6684515fe5
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ttkbootstrap/default.nix   | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/ttkbootstrap/default.nix

diff --git a/pkgs/development/python-modules/ttkbootstrap/default.nix b/pkgs/development/python-modules/ttkbootstrap/default.nix
new file mode 100644
index 000000000000..7e86b613654e
--- /dev/null
+++ b/pkgs/development/python-modules/ttkbootstrap/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pillow,
+  setuptools,
+  tkinter,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "ttkbootstrap";
+  version = "1.10.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "israel-dryer";
+    repo = "ttkbootstrap";
+    rev = "v${version}";
+    hash = "sha256-aUqr30Tgz3ZLjLbNIt9yi6bqhXj+31heZoOLOZHYUiU=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    pillow
+    tkinter
+  ];
+
+  pythonImportsCheck = [ "ttkbootstrap" ];
+
+  meta = {
+    description = "Supercharged theme extension for tkinter that enables on-demand modern flat style themes inspired by Bootstrap";
+    homepage = "https://github.com/israel-dryer/ttkbootstrap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ PopeRigby ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d823896acbb3..e7071633b0f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16128,6 +16128,8 @@ self: super: with self; {
 
   ttfautohint-py = callPackage ../development/python-modules/ttfautohint-py { };
 
+  ttkbootstrap = callPackage ../development/python-modules/ttkbootstrap { };
+
   ttls = callPackage ../development/python-modules/ttls { };
 
   ttn-client = callPackage ../development/python-modules/ttn-client { };
