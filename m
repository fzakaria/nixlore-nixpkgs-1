From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] {mcaimi-,x,}st: move to pkgs/by-name
Date: Sat, 12 Jul 2025 16:26:56 +0000
Message-ID: <424634.patch.593f2739dda8@nixpkgs.nixlore.dev>
In-Reply-To: <424634@nixpkgs.nixlore.dev>
References: <424634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424634/commits/593f2739dda83a0788dd4430873e2c056f10ed62
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/st/default.nix         | 85 -------------------
 .../terminal-emulators/st/mcaimi-st.nix       | 51 -----------
 .../terminal-emulators/st/xst.nix             | 51 -----------
 pkgs/by-name/mc/mcaimi-st/package.nix         | 51 +++++++++++
 pkgs/by-name/st/st/package.nix                | 85 +++++++++++++++++++
 pkgs/by-name/xs/xst/package.nix               | 51 +++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 7 files changed, 187 insertions(+), 191 deletions(-)
 delete mode 100644 pkgs/applications/terminal-emulators/st/default.nix
 delete mode 100644 pkgs/applications/terminal-emulators/st/mcaimi-st.nix
 delete mode 100644 pkgs/applications/terminal-emulators/st/xst.nix
 create mode 100644 pkgs/by-name/mc/mcaimi-st/package.nix
 create mode 100644 pkgs/by-name/st/st/package.nix
 create mode 100644 pkgs/by-name/xs/xst/package.nix

diff --git a/pkgs/applications/terminal-emulators/st/default.nix b/pkgs/applications/terminal-emulators/st/default.nix
deleted file mode 100644
index 23de36481dc5..000000000000
--- a/pkgs/applications/terminal-emulators/st/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  fontconfig,
-  freetype,
-  libX11,
-  libXft,
-  ncurses,
-  writeText,
-  config,
-  conf ? config.st.conf or null,
-  patches ? config.st.patches or [ ],
-  extraLibs ? config.st.extraLibs or [ ],
-  nixosTests,
-  # update script dependencies
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "st";
-  version = "0.9.2";
-
-  src = fetchurl {
-    url = "https://dl.suckless.org/st/st-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ayFdT0crIdYjLzDyIRF6d34kvP7miVXd77dCZGf5SUs=";
-  };
-
-  outputs = [
-    "out"
-    "terminfo"
-  ];
-
-  inherit patches;
-
-  configFile = lib.optionalString (conf != null) (writeText "config.def.h" conf);
-
-  postPatch =
-    lib.optionalString (conf != null) "cp ${finalAttrs.configFile} config.def.h"
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace config.mk --replace "-lrt" ""
-    '';
-
-  strictDeps = true;
-
-  makeFlags = [
-    "PKG_CONFIG=${stdenv.cc.targetPrefix}pkg-config"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    ncurses
-    fontconfig
-    freetype
-  ];
-  buildInputs = [
-    libX11
-    libXft
-  ] ++ extraLibs;
-
-  preInstall = ''
-    export TERMINFO=$terminfo/share/terminfo
-    mkdir -p $TERMINFO $out/nix-support
-    echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
-  '';
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  passthru = {
-    tests.test = nixosTests.terminal-emulators.st;
-    updateScript = gitUpdater {
-      url = "git://git.suckless.org/st";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://st.suckless.org/";
-    description = "Simple Terminal for X from Suckless.org Community";
-    license = licenses.mit;
-    maintainers = with maintainers; [ qusic ];
-    platforms = platforms.unix;
-    mainProgram = "st";
-  };
-})
diff --git a/pkgs/applications/terminal-emulators/st/mcaimi-st.nix b/pkgs/applications/terminal-emulators/st/mcaimi-st.nix
deleted file mode 100644
index 972b6523df16..000000000000
--- a/pkgs/applications/terminal-emulators/st/mcaimi-st.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fontconfig,
-  libX11,
-  libXext,
-  libXft,
-  ncurses,
-  pkg-config,
-}:
-
-stdenv.mkDerivation {
-  pname = "mcaimi-st";
-  version = "0.pre+unstable=2021-08-30";
-
-  src = fetchFromGitHub {
-    owner = "mcaimi";
-    repo = "st";
-    rev = "1a8cad03692ee6d32c03a136cdc76bdb169e15d8";
-    hash = "sha256-xyVEvD8s1J9Wj9NB4Gg+0ldvde7M8IVpzCOTttC1IY0=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-  buildInputs = [
-    fontconfig
-    libX11
-    libXext
-    libXft
-    ncurses
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    TERMINFO=$out/share/terminfo make install PREFIX=$out
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/gnotclub/xst";
-    description = "Suckless Terminal fork";
-    mainProgram = "st";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/terminal-emulators/st/xst.nix b/pkgs/applications/terminal-emulators/st/xst.nix
deleted file mode 100644
index 904f939c6b8e..000000000000
--- a/pkgs/applications/terminal-emulators/st/xst.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fontconfig,
-  libX11,
-  libXext,
-  libXft,
-  ncurses,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xst";
-  version = "0.10.0";
-
-  src = fetchFromGitHub {
-    owner = "gnotclub";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-2pXR9U2tTBd0lyeQ3BjnXW+Ne9aUQg/+rnpmYPPG06A=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-  buildInputs = [
-    fontconfig
-    libX11
-    libXext
-    libXft
-    ncurses
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    TERMINFO=$out/share/terminfo make install PREFIX=$out
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/gnotclub/xst";
-    description = "Simple terminal fork that can load config from Xresources";
-    mainProgram = "xst";
-    license = licenses.mit;
-    maintainers = [ maintainers.vyp ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/mc/mcaimi-st/package.nix b/pkgs/by-name/mc/mcaimi-st/package.nix
new file mode 100644
index 000000000000..972b6523df16
--- /dev/null
+++ b/pkgs/by-name/mc/mcaimi-st/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fontconfig,
+  libX11,
+  libXext,
+  libXft,
+  ncurses,
+  pkg-config,
+}:
+
+stdenv.mkDerivation {
+  pname = "mcaimi-st";
+  version = "0.pre+unstable=2021-08-30";
+
+  src = fetchFromGitHub {
+    owner = "mcaimi";
+    repo = "st";
+    rev = "1a8cad03692ee6d32c03a136cdc76bdb169e15d8";
+    hash = "sha256-xyVEvD8s1J9Wj9NB4Gg+0ldvde7M8IVpzCOTttC1IY0=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    fontconfig
+    libX11
+    libXext
+    libXft
+    ncurses
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    TERMINFO=$out/share/terminfo make install PREFIX=$out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/gnotclub/xst";
+    description = "Suckless Terminal fork";
+    mainProgram = "st";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/st/st/package.nix b/pkgs/by-name/st/st/package.nix
new file mode 100644
index 000000000000..23de36481dc5
--- /dev/null
+++ b/pkgs/by-name/st/st/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  fontconfig,
+  freetype,
+  libX11,
+  libXft,
+  ncurses,
+  writeText,
+  config,
+  conf ? config.st.conf or null,
+  patches ? config.st.patches or [ ],
+  extraLibs ? config.st.extraLibs or [ ],
+  nixosTests,
+  # update script dependencies
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "st";
+  version = "0.9.2";
+
+  src = fetchurl {
+    url = "https://dl.suckless.org/st/st-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ayFdT0crIdYjLzDyIRF6d34kvP7miVXd77dCZGf5SUs=";
+  };
+
+  outputs = [
+    "out"
+    "terminfo"
+  ];
+
+  inherit patches;
+
+  configFile = lib.optionalString (conf != null) (writeText "config.def.h" conf);
+
+  postPatch =
+    lib.optionalString (conf != null) "cp ${finalAttrs.configFile} config.def.h"
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace config.mk --replace "-lrt" ""
+    '';
+
+  strictDeps = true;
+
+  makeFlags = [
+    "PKG_CONFIG=${stdenv.cc.targetPrefix}pkg-config"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    ncurses
+    fontconfig
+    freetype
+  ];
+  buildInputs = [
+    libX11
+    libXft
+  ] ++ extraLibs;
+
+  preInstall = ''
+    export TERMINFO=$terminfo/share/terminfo
+    mkdir -p $TERMINFO $out/nix-support
+    echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
+  '';
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  passthru = {
+    tests.test = nixosTests.terminal-emulators.st;
+    updateScript = gitUpdater {
+      url = "git://git.suckless.org/st";
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://st.suckless.org/";
+    description = "Simple Terminal for X from Suckless.org Community";
+    license = licenses.mit;
+    maintainers = with maintainers; [ qusic ];
+    platforms = platforms.unix;
+    mainProgram = "st";
+  };
+})
diff --git a/pkgs/by-name/xs/xst/package.nix b/pkgs/by-name/xs/xst/package.nix
new file mode 100644
index 000000000000..904f939c6b8e
--- /dev/null
+++ b/pkgs/by-name/xs/xst/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fontconfig,
+  libX11,
+  libXext,
+  libXft,
+  ncurses,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xst";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "gnotclub";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-2pXR9U2tTBd0lyeQ3BjnXW+Ne9aUQg/+rnpmYPPG06A=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    fontconfig
+    libX11
+    libXext
+    libXft
+    ncurses
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    TERMINFO=$out/share/terminfo make install PREFIX=$out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/gnotclub/xst";
+    description = "Simple terminal fork that can load config from Xresources";
+    mainProgram = "xst";
+    license = licenses.mit;
+    maintainers = [ maintainers.vyp ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8044575c5462..01664628ec11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1567,10 +1567,6 @@ with pkgs;
     emojiSupport = true;
   };
 
-  st = callPackage ../applications/terminal-emulators/st { };
-  xst = callPackage ../applications/terminal-emulators/st/xst.nix { };
-  mcaimi-st = callPackage ../applications/terminal-emulators/st/mcaimi-st.nix { };
-
   termite = callPackage ../applications/terminal-emulators/termite/wrapper.nix {
     termite = termite-unwrapped;
   };
