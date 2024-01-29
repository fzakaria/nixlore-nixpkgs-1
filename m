From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] j: migrate to by-name
Date: Mon, 29 Jan 2024 03:32:04 +0000
Message-ID: <284672.patch.3f1e24c89249@nixpkgs.nixlore.dev>
In-Reply-To: <284672@nixpkgs.nixlore.dev>
References: <284672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284672/commits/3f1e24c89249d66b8e0c450fd0958cbd8ce9aae4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/j/j/0000-fix-install-path.patch  | 10 +++
 pkgs/by-name/j/j/package.nix                  | 87 +++++++++++++++++++
 pkgs/development/interpreters/j/default.nix   | 87 -------------------
 .../interpreters/j/fix-install-path.patch     | 10 ---
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 97 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/j/j/0000-fix-install-path.patch
 create mode 100644 pkgs/by-name/j/j/package.nix
 delete mode 100644 pkgs/development/interpreters/j/default.nix
 delete mode 100644 pkgs/development/interpreters/j/fix-install-path.patch

diff --git a/pkgs/by-name/j/j/0000-fix-install-path.patch b/pkgs/by-name/j/j/0000-fix-install-path.patch
new file mode 100644
index 000000000000..08f3f98962c9
--- /dev/null
+++ b/pkgs/by-name/j/j/0000-fix-install-path.patch
@@ -0,0 +1,10 @@
+--- a/jlibrary/bin/profile.ijs	2022-11-23 18:45:50.049675025 +0100
++++ b/jlibrary/bin/profile.ijs	2022-11-23 18:47:43.798532581 +0100
+@@ -13,6 +13,7 @@
+ fhs=. (FHS"_)^:(0=4!:0<'FHS')(5=systype)*.0=#1!:0<BINPATH,'/../system/util/boot.ijs'
+ install=. (0&~:fhs){::install;install,'/share/j/',omitversion{::'9.03';'0'
+ install=. (INSTALLROOT"_)^:(0=4!:0<'INSTALLROOT') install
++install=. bin,'/../share/j'
+ addons=. install,'/addons'
+ system=. install,'/system'
+ tools=. install,'/tools'
diff --git a/pkgs/by-name/j/j/package.nix b/pkgs/by-name/j/j/package.nix
new file mode 100644
index 000000000000..a9e05bb105b9
--- /dev/null
+++ b/pkgs/by-name/j/j/package.nix
@@ -0,0 +1,87 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, which
+, gmp
+, avx2Support ? stdenv.hostPlatform.avx2Support
+}:
+
+stdenv.mkDerivation rec {
+  pname = "j";
+  version = "9.5.1";
+
+  src = fetchFromGitHub {
+    owner = "jsoftware";
+    repo = "jsource";
+    rev = "${version}";
+    hash = "sha256-QRQhE8138+zaGQOdq9xUOrifkVIprzbJWbmMK+WhEOU=";
+  };
+
+  nativeBuildInputs = [ which ];
+  buildInputs = [ gmp ];
+
+  patches = [
+    ./0000-fix-install-path.patch
+  ];
+
+  enableParallelBuilding = true;
+
+  dontConfigure = true;
+
+  # Emulate jplatform64.sh configuration variables
+  jplatform =
+    if stdenv.isDarwin then "darwin"
+    else if stdenv.hostPlatform.isAarch then "raspberry"
+    else if stdenv.isLinux then "linux"
+    else "unsupported";
+
+  j64x =
+    if stdenv.is32bit then "j32"
+    else if stdenv.isx86_64 then
+      if stdenv.isLinux && avx2Support then "j64avx2" else "j64"
+    else if stdenv.isAarch64 then
+      if stdenv.isDarwin then "j64arm" else "j64"
+    else "unsupported";
+
+  env.NIX_LDFLAGS = "-lgmp";
+
+  buildPhase = ''
+    runHook preBuild
+    MAKEFLAGS+=" ''${enableParallelBuilding:+-j$NIX_BUILD_CORES}" \
+      jplatform=${jplatform} j64x=${j64x} make2/build_all.sh
+    cp -v bin/${jplatform}/${j64x}/* jlibrary/bin/
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/j
+    cp -r jlibrary/{addons,system} $out/share/j/
+    cp -r jlibrary/bin $out/
+    runHook postInstall
+  '';
+
+  doInstallCheck = false; # The "gregex" test fails due to not finding PCRE2
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    HOME="$TMPDIR" $out/bin/jconsole -lib $out/bin/libj* script/testga.ijs
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    homepage = "https://jsoftware.com/";
+    description = "J programming language, an ASCII-based APL successor";
+    longDescription = ''
+      J is a high-level, general-purpose programming language that is
+      particularly suited to the mathematical, statistical, and logical analysis
+      of data. It is a powerful tool for developing algorithms and exploring
+      problems that are not already well understood.
+    '';
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ raskin synthetica AndersonTorres ];
+    broken = stdenv.isDarwin;
+    platforms = platforms.all;
+    mainProgram = "jconsole";
+  };
+}
diff --git a/pkgs/development/interpreters/j/default.nix b/pkgs/development/interpreters/j/default.nix
deleted file mode 100644
index 97a8064cc60d..000000000000
--- a/pkgs/development/interpreters/j/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, which
-, gmp
-, avx2Support ? stdenv.hostPlatform.avx2Support
-}:
-
-stdenv.mkDerivation rec {
-  pname = "j";
-  version = "9.5.1";
-
-  src = fetchFromGitHub {
-    owner = "jsoftware";
-    repo = "jsource";
-    rev = "${version}";
-    hash = "sha256-QRQhE8138+zaGQOdq9xUOrifkVIprzbJWbmMK+WhEOU=";
-  };
-
-  nativeBuildInputs = [ which ];
-  buildInputs = [ gmp ];
-
-  patches = [
-    ./fix-install-path.patch
-  ];
-
-  enableParallelBuilding = true;
-
-  dontConfigure = true;
-
-  # Emulate jplatform64.sh configuration variables
-  jplatform =
-    if stdenv.isDarwin then "darwin"
-    else if stdenv.hostPlatform.isAarch then "raspberry"
-    else if stdenv.isLinux then "linux"
-    else "unsupported";
-
-  j64x =
-    if stdenv.is32bit then "j32"
-    else if stdenv.isx86_64 then
-      if stdenv.isLinux && avx2Support then "j64avx2" else "j64"
-    else if stdenv.isAarch64 then
-      if stdenv.isDarwin then "j64arm" else "j64"
-    else "unsupported";
-
-  env.NIX_LDFLAGS = "-lgmp";
-
-  buildPhase = ''
-    runHook preBuild
-    MAKEFLAGS+=" ''${enableParallelBuilding:+-j$NIX_BUILD_CORES}" \
-      jplatform=${jplatform} j64x=${j64x} make2/build_all.sh
-    cp -v bin/${jplatform}/${j64x}/* jlibrary/bin/
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/j
-    cp -r jlibrary/{addons,system} $out/share/j/
-    cp -r jlibrary/bin $out/
-    runHook postInstall
-  '';
-
-  doInstallCheck = false; # The "gregex" test fails due to not finding PCRE2
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-    HOME="$TMPDIR" $out/bin/jconsole -lib $out/bin/libj* script/testga.ijs
-    runHook postInstallCheck
-  '';
-
-  meta = with lib; {
-    homepage = "https://jsoftware.com/";
-    description = "J programming language, an ASCII-based APL successor";
-    longDescription = ''
-      J is a high-level, general-purpose programming language that is
-      particularly suited to the mathematical, statistical, and logical analysis
-      of data. It is a powerful tool for developing algorithms and exploring
-      problems that are not already well understood.
-    '';
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ raskin synthetica AndersonTorres ];
-    broken = stdenv.isDarwin;
-    platforms = platforms.all;
-    mainProgram = "jconsole";
-  };
-}
diff --git a/pkgs/development/interpreters/j/fix-install-path.patch b/pkgs/development/interpreters/j/fix-install-path.patch
deleted file mode 100644
index 08f3f98962c9..000000000000
--- a/pkgs/development/interpreters/j/fix-install-path.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/jlibrary/bin/profile.ijs	2022-11-23 18:45:50.049675025 +0100
-+++ b/jlibrary/bin/profile.ijs	2022-11-23 18:47:43.798532581 +0100
-@@ -13,6 +13,7 @@
- fhs=. (FHS"_)^:(0=4!:0<'FHS')(5=systype)*.0=#1!:0<BINPATH,'/../system/util/boot.ijs'
- install=. (0&~:fhs){::install;install,'/share/j/',omitversion{::'9.03';'0'
- install=. (INSTALLROOT"_)^:(0=4!:0<'INSTALLROOT') install
-+install=. bin,'/../share/j'
- addons=. install,'/addons'
- system=. install,'/system'
- tools=. install,'/tools'
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8cb2b021154..cbe2513e55ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17635,8 +17635,6 @@ with pkgs;
 
   ivy = callPackage ../development/interpreters/ivy { };
 
-  j = callPackage ../development/interpreters/j { };
-
   jacinda = haskell.lib.compose.justStaticExecutables haskellPackages.jacinda;
 
   janet = callPackage ../development/interpreters/janet { };
