From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] python3Packages.cppyy-backend: init at 1.15.3
Date: Tue, 28 Jan 2025 10:32:28 +0000
Message-ID: <377524.patch.8b6fce80d896@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/8b6fce80d8968efc30c238b2aa3fcbd7a83ddfa1
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cppyy-backend/backend-setup.patch         | 24 ++++++++
 .../python-modules/cppyy-backend/default.nix  | 58 +++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/development/python-modules/cppyy-backend/backend-setup.patch
 create mode 100644 pkgs/development/python-modules/cppyy-backend/default.nix

diff --git a/pkgs/development/python-modules/cppyy-backend/backend-setup.patch b/pkgs/development/python-modules/cppyy-backend/backend-setup.patch
new file mode 100644
index 000000000000..5d247eb86602
--- /dev/null
+++ b/pkgs/development/python-modules/cppyy-backend/backend-setup.patch
@@ -0,0 +1,24 @@
+diff --git a/clingwrapper/setup.py b/clingwrapper/setup.py
+index f94d93a..1566b9e 100755
+--- a/clingwrapper/setup.py
++++ b/clingwrapper/setup.py
+@@ -53,17 +53,10 @@ def _get_config_exec():
+     return [sys.executable, '-m', 'cppyy_backend._cling_config']
+
+ def get_include_path():
+-    config_exec_args = _get_config_exec()
+-    config_exec_args.append('--incdir')
+-    cli_arg = subprocess.check_output(config_exec_args)
+-    return cli_arg.decode("utf-8").strip()
++    %includes_placeholder%
+
+ def get_cflags():
+-    config_exec_args = _get_config_exec()
+-    config_exec_args.append('--auxcflags')
+-    cli_arg = subprocess.check_output(config_exec_args)
+-    return cli_arg.decode("utf-8").strip()
+-
++    %cflags_placeholder%
+
+ #
+ # customized commands
diff --git a/pkgs/development/python-modules/cppyy-backend/default.nix b/pkgs/development/python-modules/cppyy-backend/default.nix
new file mode 100644
index 000000000000..e9b49e36eba2
--- /dev/null
+++ b/pkgs/development/python-modules/cppyy-backend/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  cppyy-cling,
+  setuptools,
+  buildPythonPackage,
+  stdenv,
+  python,
+  pip,
+}:
+buildPythonPackage rec {
+  pname = "cppyy-backend";
+  version = "1.15.3";
+
+  src = fetchFromGitHub {
+    owner = "wlav";
+    repo = "cppyy-backend";
+    rev = "clingwrapper-${version}";
+    hash = "sha256-XTocvkAT5fKH49BnNjnv6ASWU7YGlotKqRMRZrN5HhA=";
+  };
+
+  patches = [
+    ./backend-setup.patch
+  ];
+
+  nativeBuildInputs = [
+    setuptools
+    cmake
+    cppyy-cling
+    pip
+  ];
+
+  propagatedBuildInputs = [ cppyy-cling ];
+
+  configurePhase = ''
+    cd clingwrapper
+    sed -i "s|%includes_placeholder%|return '\${cppyy-cling}/${python.sitePackages}/cppyy_backend/include'|" setup.py
+    sed -i "s|%cflags_placeholder%|return '${lib.optionalString stdenv.hostPlatform.isLinux "-pthread"} -std=c++2a'|" setup.py
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    env PIP_PREFIX=$out pip install dist/*.whl --no-use-pep517 --no-deps
+  '';
+
+  dontUseCmakeConfigure = true;
+
+  pythonImportsCheck = [ "cppyy_backend" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/wlav/cppyy-backend/blob/master/clingwrapper/";
+    description = "C/C++ wrapper for Cling";
+    license = licenses.bsd3Lbnl;
+    maintainers = with maintainers; [ kittywitch ];
+  };
+}
