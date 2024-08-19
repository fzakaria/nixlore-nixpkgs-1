From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python312Packages.ewmhlib: 0.2
Date: Mon, 19 Aug 2024 17:43:39 +0000
Message-ID: <335869.patch.add69bfc4e0a@nixpkgs.nixlore.dev>
In-Reply-To: <335869@nixpkgs.nixlore.dev>
References: <335869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335869/commits/add69bfc4e0a125c58205484dab047c8558a63bb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ewmhlib/default.nix        | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/ewmhlib/default.nix

diff --git a/pkgs/development/python-modules/ewmhlib/default.nix b/pkgs/development/python-modules/ewmhlib/default.nix
new file mode 100644
index 000000000000..378aff81da0f
--- /dev/null
+++ b/pkgs/development/python-modules/ewmhlib/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  xlib,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  version = "0.2";
+  pname = "ewmhlib";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Kalmat";
+    repo = "EWMHlib";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-NELOgUV8KuN+CqmoSbLYImguHlp8dyhGmJtoxJjOBkA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    xlib
+    typing-extensions
+  ];
+
+  # requires x session (call to defaultDisplay.screen() on import)
+  pythonImportsCheck = [ ];
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/Kalmat/EWMHlib";
+    license = lib.licenses.bsd3;
+    description = "Extended Window Manager Hints implementation in Python 3";
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 544b1df9a562..996ec331317a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4379,6 +4379,8 @@ self: super: with self; {
 
   ewmh = callPackage ../development/python-modules/ewmh { };
 
+  ewmhlib = callPackage ../development/python-modules/ewmhlib { };
+
   example-robot-data = toPythonModule (pkgs.example-robot-data.override {
     pythonSupport = true;
     python3Packages = self;
