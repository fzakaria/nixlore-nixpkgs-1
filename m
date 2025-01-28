From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] python3Packages.cppyy-cling: init at 6.32.8
Date: Tue, 28 Jan 2025 10:32:29 +0000
Message-ID: <377524.patch.c61e0630cb93@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/c61e0630cb93002acf9d70df7c4e76aa00949dee
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cppyy-cling/default.nix    | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/cppyy-cling/default.nix

diff --git a/pkgs/development/python-modules/cppyy-cling/default.nix b/pkgs/development/python-modules/cppyy-cling/default.nix
new file mode 100644
index 000000000000..de844fd1fda9
--- /dev/null
+++ b/pkgs/development/python-modules/cppyy-cling/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchurl,
+  cmake,
+  setuptools,
+  buildPythonPackage,
+  rootVersion ? "6.32.08",
+}:
+buildPythonPackage rec {
+  pname = "cppyy-cling";
+  version = "6.32.8";
+
+  sourceRoot = ".";
+  srcs =
+    let
+      clingwrapper = fetchFromGitHub {
+        owner = "wlav";
+        repo = "cppyy-backend";
+        rev = "cppyy-cling-${version}";
+        hash = "sha256-XTocvkAT5fKH49BnNjnv6ASWU7YGlotKqRMRZrN5HhA=";
+      };
+      cern-root = fetchurl {
+        url = "https://root.cern/download/root_v${rootVersion}.source.tar.gz";
+        hash = "sha256-Ka1JRact/xoAnDJqZbb6XuJHhJiCMlHTzvhqLL63eyc=";
+      };
+    in
+    [
+      clingwrapper
+      cern-root
+    ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  propagatedBuildInputs = [
+    setuptools
+  ];
+
+  patchPhase = ''
+    # facilitate generation of compiledata.h
+    patchShebangs source/cling/src/build/unix/compiledata.sh
+
+    # https://github.com/wlav/cppyy-backend/blob/master/cling/create_src_directory.py#L39
+    # Give build process the CERN root tarball due to sandbox
+    mkdir -p source/cling/releases
+    tar czf root_v${rootVersion}.source.tar.gz root-${rootVersion}
+    cp root_v${rootVersion}.source.tar.gz source/cling/releases/
+    cd source/cling
+    python setup.py egg_info
+    python create_src_directory.py
+  '';
+
+  dontUseCmakeConfigure = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/wlav/cppyy-backend/blob/master/cling/";
+    description = "Re-packaged Cling, as backend for cppyy";
+    license = licenses.bsd3Lbnl;
+    maintainers = with maintainers; [ kittywitch ];
+  };
+}
