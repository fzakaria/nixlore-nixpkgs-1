From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/72] meson: convert pkgconfig patch to diff
Date: Sun, 17 Mar 2024 07:48:06 +0000
Message-ID: <296581.patch.04e3501a5839@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/04e3501a58399fb83243aaa06b37d1971bab0010
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../me/meson/007-freebsd-pkgconfig-path.patch       | 13 +++++++++++++
 pkgs/by-name/me/meson/package.nix                   |  9 ++++-----
 2 files changed, 17 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/me/meson/007-freebsd-pkgconfig-path.patch

diff --git a/pkgs/by-name/me/meson/007-freebsd-pkgconfig-path.patch b/pkgs/by-name/me/meson/007-freebsd-pkgconfig-path.patch
new file mode 100644
index 000000000000..8c08f9281926
--- /dev/null
+++ b/pkgs/by-name/me/meson/007-freebsd-pkgconfig-path.patch
@@ -0,0 +1,13 @@
+diff --git a/mesonbuild/modules/pkgconfig.py b/mesonbuild/modules/pkgconfig.py
+index ebe0d92d5..99f84f8e3 100644
+--- a/mesonbuild/modules/pkgconfig.py
++++ b/mesonbuild/modules/pkgconfig.py
+@@ -693,7 +693,7 @@ def parse_variable_list(vardict: T.Dict[str, str]) -> T.List[T.Tuple[str, str]]:
+         pcfile = filebase + '.pc'
+         pkgroot = pkgroot_name = kwargs['install_dir'] or default_install_dir
+         if pkgroot is None:
+-            if mesonlib.is_freebsd():
++            if False:
+                 pkgroot = os.path.join(_as_str(state.environment.coredata.get_option(mesonlib.OptionKey('prefix'))), 'libdata', 'pkgconfig')
+                 pkgroot_name = os.path.join('{prefix}', 'libdata', 'pkgconfig')
+             elif mesonlib.is_haiku():
diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 51eea03731fb..8fb6ffde31db 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -68,6 +68,10 @@ python3.pkgs.buildPythonApplication rec {
 
     # Nixpkgs cctools does not have bitcode support.
     ./006-disable-bitcode.patch
+
+  ] ++ lib.optionals stdenv.isFreeBSD [
+    # This edge case is explicitly part of meson but is wrong for nix
+    ./007-freebsd-pkgconfig-path.patch
   ];
 
   buildInputs = lib.optionals (python3.pythonOlder "3.9") [
@@ -98,11 +102,6 @@ python3.pkgs.buildPythonApplication rec {
     llvmPackages.openmp
   ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
-    # This edge case is explicilty part of meson but is wrong for nix
-    sed -E -i -e s/mesonlib.is_freebsd../False/g mesonbuild/modules/pkgconfig.py
-  '';
-
   checkPhase = lib.concatStringsSep "\n" ([
     "runHook preCheck"
     ''
