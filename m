From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] taler: 0.14 -> 1.0
Date: Wed, 14 May 2025 11:14:11 +0000
Message-ID: <406967.c2879796476@nixpkgs.nixlore.dev>
In-Reply-To: <406967@nixpkgs.nixlore.dev>
References: <406967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406967#issuecomment-2879796476
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it worked after a few more tries. I made some adjustments to the packages as I tried to get cross-compilation working. They are not strictly related to the update, so I'll make another PR. Unless you want to include them here?

```diff
diff --git a/pkgs/applications/networking/p2p/gnunet/default.nix b/pkgs/applications/networking/p2p/gnunet/default.nix
index 9127c0af06c8..c80cce89cd84 100644
--- a/pkgs/applications/networking/p2p/gnunet/default.nix
+++ b/pkgs/applications/networking/p2p/gnunet/default.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
+    gettext # msgfmt
     libtool
     makeWrapper
     meson
@@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     libopus
     libpulseaudio
     libsodium
+    libtool
     libunistring
     libxml2
     ncurses
@@ -122,5 +124,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ pstn ];
     platforms = lib.platforms.unix;
     changelog = "https://git.gnunet.org/gnunet.git/tree/ChangeLog?h=v${finalAttrs.version}";
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
 })
diff --git a/pkgs/by-name/li/libeufin/package.nix b/pkgs/by-name/li/libeufin/package.nix
index 71717721a894..f21f53b2d24a 100644
--- a/pkgs/by-name/li/libeufin/package.nix
+++ b/pkgs/by-name/li/libeufin/package.nix
@@ -8,9 +8,10 @@
   makeWrapper,
   postgresql,
   postgresqlTestHook,
+  buildPackages,
 }:
 let
-  customPython = python3.withPackages (p: [ p.setuptools ]);
+  customPython = buildPackages.python3.withPackages (p: [ p.setuptools ]);
   # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
   gradle = gradle_8;
 in
@@ -34,9 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
-  patchPhase = ''
-    runHook prePatch
-
+  postPatch = ''
     # The .git folder had to be deleted. Read hash from file instead of using the git command.
     substituteInPlace build.gradle \
       --replace-fail "commandLine 'git', 'rev-parse', '--short', 'HEAD'" 'commandLine "cat", "$projectDir/common/src/main/resources/HEAD.txt"'
@@ -44,8 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Use gradle repo to download dependencies
     substituteInPlace build.gradle \
       --replace-fail 'mavenCentral()' "gradlePluginPortal()"
-
-    runHook postPatch
   '';
 
   preConfigure = ''
@@ -121,5 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
       fromSource
       binaryBytecode # mitm cache
     ];
+    # ./configure doesn't understand --build / --host
+    broken = stdenv.buildPlatform != stdenv.hostPlatform;
   };
 })
diff --git a/pkgs/by-name/ta/taler-exchange/package.nix b/pkgs/by-name/ta/taler-exchange/package.nix
index d9be94b66252..84da6d73898b 100644
--- a/pkgs/by-name/ta/taler-exchange/package.nix
+++ b/pkgs/by-name/ta/taler-exchange/package.nix
@@ -18,6 +18,7 @@
   jq,
   gettext,
   texinfo,
+  libtool,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,7 +36,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoreconfHook
+    recutils # recfix
     pkg-config
+    python3.pkgs.jinja2
+    texinfo # makeinfo
+    # jq is necessary for some tests and is checked by configure script
+    jq
   ];
 
   buildInputs = [
@@ -44,14 +50,10 @@ stdenv.mkDerivation (finalAttrs: {
     jansson
     libsodium
     libpq
+    libtool
     curl
-    recutils
     gettext
-    texinfo # Fix 'makeinfo' is missing on your system.
     libunistring
-    python3.pkgs.jinja2
-    # jq is necessary for some tests and is checked by configure script
-    jq
   ];
 
   propagatedBuildInputs = [ gnunet ];
diff --git a/pkgs/by-name/ta/taler-merchant/package.nix b/pkgs/by-name/ta/taler-merchant/package.nix
index c144c8a607b6..19a6c47d598f 100644
--- a/pkgs/by-name/ta/taler-merchant/package.nix
+++ b/pkgs/by-name/ta/taler-merchant/package.nix
@@ -11,6 +11,8 @@
   autoreconfHook,
   makeWrapper,
   jq,
+  libgcrypt,
+  texinfo,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -42,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     autoreconfHook
     makeWrapper
+    libgcrypt # AM_PATH_LIBGCRYPT
+    texinfo # makeinfo
   ];
 
   buildInputs = taler-exchange.buildInputs ++ [
diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
index 7b58ab29e424..93569d89447e 100644
--- a/pkgs/by-name/ta/taler-wallet-core/package.nix
+++ b/pkgs/by-name/ta/taler-wallet-core/package.nix
@@ -13,6 +13,7 @@
   gitMinimal,
   jq,
   zip,
+  buildPackages,
 }:
 let
   nodeSources = srcOnly nodejs_20;
@@ -33,7 +34,7 @@ let
         }
       );
   };
-  customPython = python3.withPackages (p: [ p.setuptools ]);
+  customPython = buildPackages.python3.withPackages (p: [ p.setuptools ]);
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "taler-wallet-core";
@@ -104,5 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     teams = [ lib.teams.ngi ];
     platforms = lib.platforms.linux;
     mainProgram = "taler-wallet-cli";
+    # ./configure doesn't understand --build / --host
+    broken = stdenv.buildPlatform != stdenv.hostPlatform;
   };
 })
```
