From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyopenjtalk: init at 0.4.1
Date: Thu, 20 Mar 2025 22:40:00 +0000
Message-ID: <391690.patch.0bb98f2d7367@nixpkgs.nixlore.dev>
In-Reply-To: <391690@nixpkgs.nixlore.dev>
References: <391690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391690/commits/0bb98f2d7367b36e54fa1d5009b2f34ae370a48a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

useful to enable japanese voice in kokoro via its misaki dependency
---
 .../python-modules/pyopenjtalk/default.nix    | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyopenjtalk/default.nix

diff --git a/pkgs/development/python-modules/pyopenjtalk/default.nix b/pkgs/development/python-modules/pyopenjtalk/default.nix
new file mode 100644
index 000000000000..efc59b4b952e
--- /dev/null
+++ b/pkgs/development/python-modules/pyopenjtalk/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  python,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchzip,
+
+  cmake,
+  cython,
+  numpy,
+  setuptools,
+  setuptools-scm,
+
+  tqdm,
+
+  pytestCheckHook,
+}:
+
+let
+  dic-dirname = "open_jtalk_dic_utf_8-1.11";
+  dic-src = fetchzip {
+    name = dic-dirname;
+    url = "https://github.com/r9y9/open_jtalk/releases/download/v1.11.1/${dic-dirname}.tar.gz";
+    hash = "sha256-+6cHKujNEzmJbpN9Uan6kZKsPdwxRRzT3ZazDnCNi3s=";
+  };
+in
+buildPythonPackage rec {
+  pname = "pyopenjtalk";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "r9y9";
+    repo = "pyopenjtalk";
+    tag = "v${version}";
+    hash = "sha256-f0JNiMCeKpTY+jH3/9LuCkX2DRb9U8sN0SezT6OTm/E=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    cmake
+    cython
+    numpy
+    setuptools
+    setuptools-scm
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  dependencies = [
+    numpy
+    tqdm
+  ];
+
+  postInstall = ''
+    # the package searches for a cached dic directory in this location
+    ln -s ${dic-src} $out/${python.sitePackages}/pyopenjtalk/${dic-dirname}
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    # the built extension modules are only present in $out
+    # so we make sure to resolve pyopenjtalk from $out
+    rm -r pyopenjtalk
+  '';
+
+  pythonImportsCheck = [ "pyopenjtalk" ];
+
+  meta = {
+    changelog = "https://github.com/r9y9/pyopenjtalk/releases/tag/${src.tag}";
+    description = "Python wrapper for OpenJTalk";
+    homepage = "https://github.com/r9y9/pyopenjtalk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f0fa61be522..e38df59bb951 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13522,6 +13522,8 @@ self: super: with self; {
 
   pyopengltk = callPackage ../development/python-modules/pyopengltk { };
 
+  pyopenjtalk = callPackage ../development/python-modules/pyopenjtalk { };
+
   pyopensprinkler = callPackage ../development/python-modules/pyopensprinkler { };
 
   pyopenssl = callPackage ../development/python-modules/pyopenssl { };
