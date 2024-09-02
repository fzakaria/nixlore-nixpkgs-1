From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pkgsStatic.perl: fix build
Date: Mon, 02 Sep 2024 17:26:57 +0000
Message-ID: <339063.patch.d18448ffaa08@nixpkgs.nixlore.dev>
In-Reply-To: <339063@nixpkgs.nixlore.dev>
References: <339063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339063/commits/d18448ffaa0856a901c22e1394d46e59df31d70e
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/perl/interpreter.nix         | 40 ++++++++++++++-----
 .../perl-modules/generic/default.nix          |  2 +-
 2 files changed, 30 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 62d4807550b7..0275423cb08e 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -28,7 +28,7 @@
 assert (enableCrypt -> (libxcrypt != null));
 
 let
-  crossCompiling = stdenv.buildPlatform != stdenv.hostPlatform;
+  crossCompiling = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
   libc = if stdenv.cc.libc or null != null then stdenv.cc.libc else "/usr";
   libcInc = lib.getDev libc;
   libcLib = lib.getLib libc;
@@ -99,12 +99,31 @@ stdenv.mkDerivation (rec {
   # Miniperl needs -lm. perl needs -lrt.
   configureFlags =
     (if crossCompiling
-    then [ "-Dlibpth=\"\"" "-Dglibpth=\"\"" "-Ddefault_inc_excludes_dot" ]
-    else [ "-de" "-Dcc=cc" ])
+    then [
+      "-Dlibpth=\"\""
+      "-Dglibpth=\"\""
+      "-Ddefault_inc_excludes_dot"
+    ]
+    else [
+      "-de"
+      "-Dprefix=${placeholder "out"}"
+      "-Dman1dir=${placeholder "out"}/share/man/man1"
+      "-Dman3dir=${placeholder "out"}/share/man/man3"
+    ]) ++
+    (if stdenv.hostPlatform.isStatic
+    then [
+      "-Dcc=${stdenv.cc.targetPrefix}cc"
+      "-Dnm=${stdenv.cc.targetPrefix}nm"
+      "-Dar=${stdenv.cc.targetPrefix}ar"
+      "-Uusedl"
+    ]
+    else [
+      "-Dcc=cc"
+      "-Duseshrplib"
+    ])
     ++ [
       "-Uinstallusrbinperl"
       "-Dinstallstyle=lib/perl5"
-    ] ++ lib.optional (!crossCompiling) "-Duseshrplib" ++ [
       "-Dlocincpth=${libcInc}/include"
       "-Dloclibpth=${libcLib}/lib"
     ]
@@ -112,12 +131,6 @@ stdenv.mkDerivation (rec {
     ++ lib.optional stdenv.isSunOS "-Dcc=gcc"
     ++ lib.optional enableThreading "-Dusethreads"
     ++ lib.optional (!enableCrypt) "-A clear:d_crypt_r"
-    ++ lib.optional stdenv.hostPlatform.isStatic "--all-static"
-    ++ lib.optionals (!crossCompiling) [
-      "-Dprefix=${placeholder "out"}"
-      "-Dman1dir=${placeholder "out"}/share/man/man1"
-      "-Dman3dir=${placeholder "out"}/share/man/man3"
-    ]
     ++ lib.optionals (stdenv.isFreeBSD && crossCompiling && enableCrypt) [
       # https://github.com/Perl/perl5/issues/22295
       # configure cannot figure out that we have crypt automatically, but we really do
@@ -126,6 +139,11 @@ stdenv.mkDerivation (rec {
 
   configureScript = lib.optionalString (!crossCompiling) "${stdenv.shell} ./Configure";
 
+  postConfigure = lib.optionalString stdenv.hostPlatform.isStatic ''
+    substituteInPlace Makefile \
+      --replace-fail "AR = ar" "AR = ${stdenv.cc.targetPrefix}ar"
+  '';
+
   dontAddStaticConfigureFlags = true;
 
   dontAddPrefix = !crossCompiling;
@@ -246,7 +264,7 @@ stdenv.mkDerivation (rec {
     priority = 6; # in `buildEnv' (including the one inside `perl.withPackages') the library files will have priority over files in `perl`
     mainProgram = "perl";
   };
-} // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) rec {
+} // lib.optionalAttrs crossCompiling rec {
   crossVersion = "1.6";
 
   perl-cross-src = fetchFromGitHub {
diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
index e7afedf5d63c..73c09f4dbe9f 100644
--- a/pkgs/development/perl-modules/generic/default.nix
+++ b/pkgs/development/perl-modules/generic/default.nix
@@ -43,7 +43,7 @@ lib.throwIf (attrs ? name) "buildPerlPackage: `name` (\"${attrs.name}\") is depr
     builder = ./builder.sh;
 
     buildInputs = buildInputs ++ [ perl ];
-    nativeBuildInputs = nativeBuildInputs ++ (if stdenv.buildPlatform != stdenv.hostPlatform then [ perl.mini ] else [ perl ]);
+    nativeBuildInputs = nativeBuildInputs ++ (if !(stdenv.buildPlatform.canExecute stdenv.hostPlatform) then [ perl.mini ] else [ perl ]);
 
     inherit outputs src doCheck checkTarget enableParallelBuilding;
     env = {
