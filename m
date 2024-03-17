From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/72] meson: clean up dramatically
Date: Sun, 17 Mar 2024 07:49:03 +0000
Message-ID: <296581.patch.9c98c7e54da6@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/9c98c7e54da6241f0f6c163a5b43a0462ee888f5
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../me/meson/007-freebsd-pkgconfig-path.patch   | 17 +++++++++--------
 pkgs/by-name/me/meson/package.nix               |  5 -----
 2 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/me/meson/007-freebsd-pkgconfig-path.patch b/pkgs/by-name/me/meson/007-freebsd-pkgconfig-path.patch
index fc97a9da0f0c..3a9ba6f092dd 100644
--- a/pkgs/by-name/me/meson/007-freebsd-pkgconfig-path.patch
+++ b/pkgs/by-name/me/meson/007-freebsd-pkgconfig-path.patch
@@ -1,14 +1,15 @@
---- a/mesonbuild/modules/pkgconfig.py	2024-03-17 12:15:12.232889178 -0700
-+++ a/mesonbuild/modules/pkgconfig.py	2024-03-17 12:21:40.107485379 -0700
-@@ -703,8 +703,9 @@
+diff -ur a/mesonbuild/modules/pkgconfig.py b/mesonbuild/modules/pkgconfig.py
+--- a/mesonbuild/modules/pkgconfig.py	2024-05-17 17:52:30.880877000 -0700
++++ b/mesonbuild/modules/pkgconfig.py	2024-05-17 17:53:10.901068000 -0700
+@@ -693,10 +693,7 @@
+         pcfile = filebase + '.pc'
          pkgroot = pkgroot_name = kwargs['install_dir'] or default_install_dir
          if pkgroot is None:
-             if mesonlib.is_freebsd():
+-            if mesonlib.is_freebsd():
 -                pkgroot = os.path.join(_as_str(state.environment.coredata.get_option(mesonlib.OptionKey('prefix'))), 'libdata', 'pkgconfig')
 -                pkgroot_name = os.path.join('{prefix}', 'libdata', 'pkgconfig')
-+                pass
-+                #pkgroot = os.path.join(_as_str(state.environment.coredata.get_option(mesonlib.OptionKey('prefix'))), 'libdata', 'pkgconfig')
-+                #pkgroot_name = os.path.join('{prefix}', 'libdata', 'pkgconfig')
-             elif mesonlib.is_haiku():
+-            elif mesonlib.is_haiku():
++            if mesonlib.is_haiku():
                  pkgroot = os.path.join(_as_str(state.environment.coredata.get_option(mesonlib.OptionKey('prefix'))), 'develop', 'lib', 'pkgconfig')
                  pkgroot_name = os.path.join('{prefix}', 'develop', 'lib', 'pkgconfig')
+             else:
diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 09a244977223..5f4311e7ff00 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -81,8 +81,6 @@ python3.pkgs.buildPythonApplication rec {
     libxcrypt
   ];
 
-  propagatedNativeBuildInputs = lib.optionals stdenv.isFreeBSD [ buildPackages.freebsd.ldd ];
-
   nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs = [
@@ -130,9 +128,6 @@ python3.pkgs.buildPythonApplication rec {
   ] ++ lib.optionals stdenv.isFreeBSD [
     # pch doesn't work quite right on FreeBSD, I think
     ''test cases/common/13 pch''
-    # tests hardcode lib instead of libdata, which FreeBSD uses
-    ''test cases/common/44 pkgconfig-gen''
-    ''test cases/common/230 external project''
   ]))
   ++ [
     ''HOME="$TMPDIR" python ./run_project_tests.py''
