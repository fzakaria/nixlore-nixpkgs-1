From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] python3Packages.cpycppy: init at 1.13.0
Date: Tue, 28 Jan 2025 10:32:30 +0000
Message-ID: <377524.patch.b07063853932@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/b07063853932d01f260f656917b389aedaffcb32
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cpycppyy/cpycppy-setup.patch              | 16 +++++
 .../python-modules/cpycppyy/default.nix       | 69 +++++++++++++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/cpycppyy/cpycppy-setup.patch
 create mode 100644 pkgs/development/python-modules/cpycppyy/default.nix

diff --git a/pkgs/development/python-modules/cpycppyy/cpycppy-setup.patch b/pkgs/development/python-modules/cpycppyy/cpycppy-setup.patch
new file mode 100644
index 000000000000..c04666932142
--- /dev/null
+++ b/pkgs/development/python-modules/cpycppyy/cpycppy-setup.patch
@@ -0,0 +1,16 @@
+diff --git a/setup.py b/setup.py
+index 0bab79e..0548d03 100755
+--- a/setup.py
++++ b/setup.py
+@@ -40,10 +40,7 @@ def _get_config_exec():
+     return [sys.executable, '-m', 'cppyy_backend._cling_config']
+ 
+ def get_cflags():
+-    config_exec_args = _get_config_exec()
+-    config_exec_args.append('--auxcflags')
+-    cli_arg = subprocess.check_output(config_exec_args)
+-    return cli_arg.decode("utf-8").strip()
++    %cflags_placeholder%
+ 
+ 
+ #
diff --git a/pkgs/development/python-modules/cpycppyy/default.nix b/pkgs/development/python-modules/cpycppyy/default.nix
new file mode 100644
index 000000000000..06ab44153bfd
--- /dev/null
+++ b/pkgs/development/python-modules/cpycppyy/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  fetchFromGitHub,
+  cppyy-cling,
+  cppyy-backend,
+  cmake,
+  buildPythonPackage,
+  setuptools,
+  python3,
+  wheel,
+  pip,
+  stdenv,
+}:
+
+buildPythonPackage rec {
+  pname = "CPyCppyy";
+  version = "1.13.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    inherit pname version;
+    owner = "wlav";
+    repo = pname;
+    rev = "8bd9d9e10d658a33294a4ba9b2251bf1f9223469";
+    hash = "sha256-IEwdJSXG6diz7j2N7WQys5na7+xj1CYu7J3FCkW9/AQ=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+    pip
+    cmake
+    cppyy-cling
+    cppyy-backend
+  ];
+
+  propagatedBuildInputs = [
+    cppyy-cling
+    cppyy-backend
+  ];
+
+  patches = [
+    ./cpycppy-setup.patch
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  configurePhase = ''
+    sed -i "s|%cflags_placeholder%|return '${lib.optionalString stdenv.hostPlatform.isLinux "-pthread"} -std=c++2a'|" setup.py
+  '';
+
+  pipInstallFlags = [
+    "--no-use-pep517"
+    "--no-deps"
+  ];
+
+  postInstall = ''
+    cmake ../${pname}-${version}
+    make
+    cp libcppyy${stdenv.hostPlatform.extensions.sharedLibrary} $out/${python3.sitePackages}/
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/wlav/CPyCppyy";
+    description = "CPyCppyy: Python-C++ bindings interface based on Cling/LLVM";
+    license = licenses.bsd3Lbnl;
+    maintainers = with maintainers; [ kittywitch ];
+  };
+}
