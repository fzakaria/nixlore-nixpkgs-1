From: "e1mo" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ttkbootstrap: init at 1.10.1
Date: Sun, 23 Mar 2025 19:43:16 +0000
Message-ID: <392493.patch.cd731da800a4@nixpkgs.nixlore.dev>
In-Reply-To: <392493@nixpkgs.nixlore.dev>
References: <392493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392493/commits/cd731da800a49c369d3b546907183aada132023c
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ttkbootstrap/default.nix   | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/ttkbootstrap/default.nix

diff --git a/pkgs/development/python-modules/ttkbootstrap/default.nix b/pkgs/development/python-modules/ttkbootstrap/default.nix
new file mode 100644
index 000000000000..c1307c09d94c
--- /dev/null
+++ b/pkgs/development/python-modules/ttkbootstrap/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pillow,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ttkbootstrap";
+  version = "1.10.1";
+
+  src = fetchFromGitHub {
+    owner = "israel-dryer";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-aUqr30Tgz3ZLjLbNIt9yi6bqhXj+31heZoOLOZHYUiU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pillow
+  ];
+
+  # As far as I can tell, all tests require a display and are not normal-ish pytests
+  # but appear to just be python scripts that run demos of components?
+  doCheck = false;
+
+  meta = {
+    description = "Supercharged theme extension for tkinter inspired by Bootstrap";
+    homepage = "https://github.com/israel-dryer/ttkbootstrap";
+    maintainers = with lib.maintainers; [ e1mo ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 97068be9ca58..847c86b27126 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17476,6 +17476,8 @@ self: super: with self; {
 
   ttfautohint-py = callPackage ../development/python-modules/ttfautohint-py { };
 
+  ttkbootstrap = callPackage ../development/python-modules/ttkbootstrap { };
+
   ttls = callPackage ../development/python-modules/ttls { };
 
   ttn-client = callPackage ../development/python-modules/ttn-client { };
