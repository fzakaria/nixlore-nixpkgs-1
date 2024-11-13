From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vinput: init at 0.6.2
Date: Wed, 13 Nov 2024 21:29:56 +0000
Message-ID: <355754.patch.4c455cf2c76a@nixpkgs.nixlore.dev>
In-Reply-To: <355754@nixpkgs.nixlore.dev>
References: <355754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355754/commits/4c455cf2c76a3cf6f001728a70a3c8cc47e86be7
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.vinput: add meta

python3Packages.vinput: update
---
 .../python-modules/vinput/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/vinput/default.nix

diff --git a/pkgs/development/python-modules/vinput/default.nix b/pkgs/development/python-modules/vinput/default.nix
new file mode 100644
index 000000000000..6eb2c72affc2
--- /dev/null
+++ b/pkgs/development/python-modules/vinput/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  wheel,
+  testers,
+  vinput,
+}:
+
+buildPythonPackage rec {
+  pname = "vinput";
+  version = "0.6.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "xslendix";
+    repo = "libvinput.py";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-86oNsbdw59zvxQvn05Q493mAoZdIBWUu/GtQvIJiEEY=";
+  };
+
+  postPatch = ''
+    substituteInPlace "vinput/_binding.py" \
+      --replace-fail  "dir_path = os.path.dirname(os.path.realpath(__file__))" "dir_path = "$out/""
+  '';
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  pythonImports = [
+    "vinput"
+  ];
+
+  passthru = {
+    tests.version = testers.testVersion { package = vinput; };
+  };
+
+  meta = {
+    description = "Python bindings for libvinput";
+    homepage = "https://github.com/xslendix/libvinput.py";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ genga898 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9999d745e3ac..f86aa8357756 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17430,6 +17430,8 @@ self: super: with self; {
 
   vine = callPackage ../development/python-modules/vine { };
 
+  vinput = callPackage ../development/python-modules/vinput { };
+
   virt-firmware = callPackage ../development/python-modules/virt-firmware { };
 
   virtkey = callPackage ../development/python-modules/virtkey { };
