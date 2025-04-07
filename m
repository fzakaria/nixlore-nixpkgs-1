From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] selinux-python: 3.3 -> 3.8.1; fix runtime
Date: Mon, 07 Apr 2025 04:39:39 +0000
Message-ID: <396725.patch.79edf9c8b083@nixpkgs.nixlore.dev>
In-Reply-To: <396725@nixpkgs.nixlore.dev>
References: <396725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396725/commits/79edf9c8b083ce70eee3098884381cac7889a3bc
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/selinux-python/package.nix | 73 +++++++++++++++++-----
 1 file changed, 58 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/se/selinux-python/package.nix b/pkgs/by-name/se/selinux-python/package.nix
index 3d15b6dd502c..7dc4012f7deb 100644
--- a/pkgs/by-name/se/selinux-python/package.nix
+++ b/pkgs/by-name/se/selinux-python/package.nix
@@ -3,47 +3,67 @@
   stdenv,
   fetchurl,
   python3,
+  gettext,
   libselinux,
   libsemanage,
   libsepol,
   setools,
 }:
 
-# this is python3 only because setools only supports python3
-stdenv.mkDerivation rec {
+let
+  selinuxPython3 = python3.withPackages (
+    ps: with ps; [
+      pip
+      setuptools
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "selinux-python";
-  version = "3.3";
+  version = "3.8.1";
 
   inherit (libsepol) se_url;
 
   src = fetchurl {
-    url = "${se_url}/${version}/selinux-python-${version}.tar.gz";
-    sha256 = "1v244hpb45my303793xa4kcn7qnxjgxn4ja7rdn9k1q361hi1nca";
+    url = "${finalAttrs.se_url}/${finalAttrs.version}/selinux-python-${finalAttrs.version}.tar.gz";
+    hash = "sha256-dJAlv6SqDgCb8//EVdVloY1Ntxz+eWvkQFghcXIGwlo=";
   };
 
   strictDeps = true;
 
   nativeBuildInputs = [
-    python3
-    python3.pkgs.distutils
+    selinuxPython3
     python3.pkgs.wrapPython
+    gettext
   ];
-  buildInputs = [ libsepol ];
-  propagatedBuildInputs = [
+
+  buildInputs = [
+    python3
+    libsepol
     libselinux
-    libsemanage
+  ];
+
+  pythonPath = [
+    python3.pkgs.libselinux.py
+    libsemanage.py
     setools
-    python3.pkgs.ipy
   ];
 
   postPatch = ''
-    substituteInPlace sepolicy/Makefile --replace "echo --root" "echo --prefix"
-    substituteInPlace sepolgen/src/share/Makefile --replace "/var/lib/sepolgen" \
-                                                            "\$PREFIX/var/lib/sepolgen"
+    # We would like to disable build isolation so we use the provided setuptools (this is part of a `pip install` command)
+    substituteInPlace sepolicy/Makefile --replace-fail 'echo --root' 'echo --no-build-isolation --root'
+
+    # Replace hardcoded paths.
+    substituteInPlace sepolgen/src/share/Makefile --replace-fail "/var/lib/sepolgen" \
+                                                            '$(PREFIX)/var/lib/sepolgen'
+    substituteInPlace po/Makefile --replace-fail "/usr/bin/install" "install"
   '';
 
   makeFlags = [
     "PREFIX=$(out)"
+    # This makes pip successfully install it (note the test -n "$(DESTDIR)" nonsense)
+    # https://github.com/SELinuxProject/selinux/blob/d1e3170556e1023e07b3c071ce89543ead6ba6f8/python/sepolicy/Makefile#L30
+    "DESTDIR=/"
     "LOCALEDIR=$(out)/share/locale"
     "BASHCOMPLETIONDIR=$(out)/share/bash-completion/completions"
     "PYTHON=python"
@@ -51,10 +71,33 @@ stdenv.mkDerivation rec {
     "LIBSEPOLA=${lib.getLib libsepol}/lib/libsepol.a"
   ];
 
+  preFixup = ''
+    patchShebangs --host $out/bin/*
+  '';
+
   postFixup = ''
     wrapPythonPrograms
   '';
 
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    # Version hasn't changed in 17 years, if it suddenly does these tests deserve to break
+    $out/bin/audit2allow --version | grep -Fm1 'audit2allow .1'
+    $out/bin/audit2why --version | grep -Fm1 'audit2allow .1'
+    $out/bin/sepolgen-ifgen --version | grep -Fm1 'sepolgen-ifgen .1'
+
+    # "chcat: Requires a mls enabled system" or help, which includes chcat
+    { $out/bin/chcat --help || true; } | grep -Fm1 'chcat'
+
+    $out/bin/semanage --help | grep -Fm1 'semanage'
+    $out/bin/sepolgen --help | grep -Fm1 'sepolicy'
+    $out/bin/sepolicy --help | grep -Fm1 'sepolicy'
+
+    # Should at least run, even if we can't provide it a policy file and need to provide /dev/zero
+    { $out/bin/sepolgen-ifgen-attr-helper test /dev/null 2>&1 || true; } | grep -Fm1 'error(s) encountered' >/dev/null
+  '';
+
   meta = with lib; {
     description = "SELinux policy core utilities written in Python";
     license = licenses.gpl2Plus;
@@ -62,4 +105,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     platforms = platforms.linux;
   };
-}
+})
