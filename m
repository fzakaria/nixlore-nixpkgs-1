From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apparmor-utils: fix libapparmor.python cross-build
Date: Sun, 31 Mar 2024 04:13:32 +0000
Message-ID: <300404.patch.0b61e81dcb5d@nixpkgs.nixlore.dev>
In-Reply-To: <300404@nixpkgs.nixlore.dev>
References: <300404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300404/commits/0b61e81dcb5d6d129571dd72cfc7f56489560873
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `python-config` that is executable on the build platform
while returns correct values for the targetPlatform.

Fix incorrect python shared library name from output of setuptools
build_ext.
---
 pkgs/os-specific/linux/apparmor/default.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
index cebae9b8402d..cc8a13d4bf29 100644
--- a/pkgs/os-specific/linux/apparmor/default.nix
+++ b/pkgs/os-specific/linux/apparmor/default.nix
@@ -4,7 +4,7 @@
 , linuxHeaders ? stdenv.cc.libc.linuxHeaders
 , gawk
 , withPerl ? stdenv.hostPlatform == stdenv.buildPlatform && lib.meta.availableOn stdenv.hostPlatform perl, perl
-, withPython ? stdenv.hostPlatform == stdenv.buildPlatform && lib.meta.availableOn stdenv.hostPlatform python3, python3
+, withPython ? true, python3
 , swig
 , ncurses
 , pam
@@ -67,6 +67,7 @@ let
   ];
 
   python = python3.withPackages (ps: with ps; [ setuptools ]);
+  buildPython = buildPackages.python3.withPackages (ps: with ps; [ setuptools ]);
 
   # Set to `true` after the next FIXME gets fixed or this gets some
   # common derivation infra. Too much copy-paste to fix one by one.
@@ -94,7 +95,11 @@ let
       ncurses
       which
       perl
-    ] ++ lib.optional withPython python;
+    ] ++ lib.optional withPython buildPython;
+
+    # The python env uses a makeCWrapper python-config which breaks cross-builds,
+    # for the purposes of this build, the original shell script is sufficient.
+    PYTHON_CONFIG = "${stdenv.shell} ${python.python}/bin/python-config";
 
     buildInputs = [ libxcrypt ]
       ++ lib.optional withPerl perl
@@ -123,6 +128,12 @@ let
     postInstall = lib.optionalString withPython ''
       mkdir -p $python/lib
       mv $out/lib/python* $python/lib/
+    '' # setuptools incorrectly names shared library with buildPlatform architecture name.
+    + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+      pushd $python/lib/*/site-packages/LibAppArmor
+      OLD=$(ls _LibAppArmor.*.so)
+      mv $OLD ''${OLD/${stdenv.buildPlatform.qemuArch}/${stdenv.targetPlatform.qemuArch}}
+      popd
     '';
 
     inherit doCheck;
@@ -184,7 +195,7 @@ let
     inherit doCheck;
 
     meta = apparmor-meta "user-land utilities" // {
-      broken = !(withPython && withPerl);
+      broken = !(withPython);
     };
   };
 
