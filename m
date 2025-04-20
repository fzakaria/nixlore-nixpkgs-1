From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] textadept: move to by-name
Date: Sun, 20 Apr 2025 02:47:53 +0000
Message-ID: <400233.patch.a291b0d57257@nixpkgs.nixlore.dev>
In-Reply-To: <400233@nixpkgs.nixlore.dev>
References: <400233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400233/commits/a291b0d572578731460b8fad0d84f3bee39463da
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/textadept/default.nix             | 60 -------------------
 pkgs/applications/editors/textadept/deps.nix  | 57 ------------------
 pkgs/by-name/te/textadept/deps.nix            | 57 ++++++++++++++++++
 pkgs/by-name/te/textadept/package.nix         | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 117 insertions(+), 119 deletions(-)
 delete mode 100644 pkgs/applications/editors/textadept/default.nix
 delete mode 100644 pkgs/applications/editors/textadept/deps.nix
 create mode 100644 pkgs/by-name/te/textadept/deps.nix
 create mode 100644 pkgs/by-name/te/textadept/package.nix

diff --git a/pkgs/applications/editors/textadept/default.nix b/pkgs/applications/editors/textadept/default.nix
deleted file mode 100644
index 44632c5797dd..000000000000
--- a/pkgs/applications/editors/textadept/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  cmake,
-  withQt ? true,
-  libsForQt5,
-  withCurses ? false,
-  ncurses,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  version = "12.4";
-  pname = "textadept";
-
-  src = fetchFromGitHub {
-    name = "textadept11";
-    owner = "orbitalquark";
-    repo = "textadept";
-    tag = "textadept_${finalAttrs.version}";
-    hash = "sha256-nPgpQeBq5Stv2o0Ke4W2Ltnx6qLe5TIC5a8HSYVkmfI=";
-  };
-
-  nativeBuildInputs = [ cmake ] ++ lib.optionals withQt [ libsForQt5.wrapQtAppsHook ];
-
-  buildInputs = lib.optionals withQt [ libsForQt5.qtbase ] ++ lib.optionals withCurses ncurses;
-
-  cmakeFlags =
-    lib.optional withQt [ "-DQT=ON" ]
-    ++ lib.optional withCurses [
-      "-DCURSES=ON"
-      "-DQT=OFF"
-    ];
-
-  preConfigure =
-    ''
-      mkdir -p $PWD/build/_deps
-
-    ''
-    + lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (
-        name: params: "ln -s ${fetchurl params} $PWD/build/_deps/${name}"
-      ) (import ./deps.nix)
-    );
-
-  meta = {
-    description = "Extensible text editor based on Scintilla with Lua scripting";
-    homepage = "http://foicica.com/textadept";
-    downloadPage = "https://github.com/orbitalquark/textadept";
-    changelog = "https://github.com/orbitalquark/textadept/releases/tag/textadept_${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      raskin
-      mirrexagon
-      arcuru
-    ];
-    platforms = lib.platforms.linux;
-    mainProgram = "textadept";
-  };
-})
diff --git a/pkgs/applications/editors/textadept/deps.nix b/pkgs/applications/editors/textadept/deps.nix
deleted file mode 100644
index 0018eb15849a..000000000000
--- a/pkgs/applications/editors/textadept/deps.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  # scintilla
-  "scintilla550.tgz" = {
-    url = "https://www.scintilla.org/scintilla550.tgz";
-    sha256 = "sha256-5VPpVQnwH5KqFX+gLQanEmQuE9aaEewaAqfd8ixAYjE=";
-  };
-  # lexilla
-  "lexilla510.tgz" = {
-    url = "https://www.scintilla.org/lexilla510.tgz";
-    sha256 = "sha256-azWVJ0AFSYZxuFTPV73uwiVJZvNxcS/POnFtl6p/P9g=";
-  };
-  # scinterm
-  "scinterm_5.0.zip" = {
-    url = "https://github.com/orbitalquark/scinterm/archive/scinterm_5.0.zip";
-    sha256 = "sha256-l1qeLMCrhyoZA/GfmXFR20rY5EsUoO5e+1vZJtYdb24=";
-  };
-  # scintillua
-  "scintillua_6.3.zip" = {
-    url = "https://github.com/orbitalquark/scintillua/archive/scintillua_6.3.zip";
-    sha256 = "sha256-SAFmu3q8T1UtVjdUcFy9NPu0DOLqewvU/Vb9b7XjgQM=";
-  };
-  # lua
-  "lua-5.4.6.tar.gz" = {
-    url = "http://www.lua.org/ftp/lua-5.4.6.tar.gz";
-    sha256 = "sha256-fV6huctqoLWco93hxq3LV++DobqOVDLA7NBr9DmzrYg=";
-  };
-  # lpeg
-  "lpeg-1.1.0.tar.gz" = {
-    url = "http://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz";
-    sha256 = "sha256-SxVdZ9IkbB/6ete8RmweqJm7xA/vAlfMnAPOy67UNSo=";
-  };
-  # luafilesystem
-  "v1_8_0.zip" = {
-    url = "https://github.com/keplerproject/luafilesystem/archive/v1_8_0.zip";
-    sha256 = "sha256-46a+ynqKkFIu7THbbM3F7WWkM4JlAMaGJ4TidnG54Yo=";
-  };
-  # cdk
-  "t20200923.tar.gz" = {
-    url = "http://github.com/ThomasDickey/cdk-snapshots/archive/refs/tags/t20200923.tar.gz";
-    sha256 = "sha256-rjL4oMSDJZWAZJ8pG8FApfpvrVNJvY+6D8ZV+gwvDnI=";
-  };
-  # libtermkey
-  "libtermkey-0.22.tar.gz" = {
-    url = "http://www.leonerd.org.uk/code/libtermkey/libtermkey-0.22.tar.gz";
-    sha256 = "sha256-aUW9PEqqg9qD2AoEXFVj2k7dfQN0xiwNNa7AnrMBRgA=";
-  };
-  # lua-std-regex
-  "1.0.zip" = {
-    url = "https://github.com/orbitalquark/lua-std-regex/archive/1.0.zip";
-    sha256 = "sha256-W2hKHOfqYyo3qk+YvPJlzZfZ1wxZmMVphSlcaql+dOE=";
-  };
-  # singleapp
-  "v3.4.0.zip" = {
-    url = "https://github.com/itay-grudev/SingleApplication/archive/refs/tags/v3.4.0.zip";
-    sha256 = "sha256-FwyzM+R9ALpGH9u2RXab4Sqi4Q+p3Qs+8EdfhjPGcXY=";
-  };
-}
diff --git a/pkgs/by-name/te/textadept/deps.nix b/pkgs/by-name/te/textadept/deps.nix
new file mode 100644
index 000000000000..0018eb15849a
--- /dev/null
+++ b/pkgs/by-name/te/textadept/deps.nix
@@ -0,0 +1,57 @@
+{
+  # scintilla
+  "scintilla550.tgz" = {
+    url = "https://www.scintilla.org/scintilla550.tgz";
+    sha256 = "sha256-5VPpVQnwH5KqFX+gLQanEmQuE9aaEewaAqfd8ixAYjE=";
+  };
+  # lexilla
+  "lexilla510.tgz" = {
+    url = "https://www.scintilla.org/lexilla510.tgz";
+    sha256 = "sha256-azWVJ0AFSYZxuFTPV73uwiVJZvNxcS/POnFtl6p/P9g=";
+  };
+  # scinterm
+  "scinterm_5.0.zip" = {
+    url = "https://github.com/orbitalquark/scinterm/archive/scinterm_5.0.zip";
+    sha256 = "sha256-l1qeLMCrhyoZA/GfmXFR20rY5EsUoO5e+1vZJtYdb24=";
+  };
+  # scintillua
+  "scintillua_6.3.zip" = {
+    url = "https://github.com/orbitalquark/scintillua/archive/scintillua_6.3.zip";
+    sha256 = "sha256-SAFmu3q8T1UtVjdUcFy9NPu0DOLqewvU/Vb9b7XjgQM=";
+  };
+  # lua
+  "lua-5.4.6.tar.gz" = {
+    url = "http://www.lua.org/ftp/lua-5.4.6.tar.gz";
+    sha256 = "sha256-fV6huctqoLWco93hxq3LV++DobqOVDLA7NBr9DmzrYg=";
+  };
+  # lpeg
+  "lpeg-1.1.0.tar.gz" = {
+    url = "http://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz";
+    sha256 = "sha256-SxVdZ9IkbB/6ete8RmweqJm7xA/vAlfMnAPOy67UNSo=";
+  };
+  # luafilesystem
+  "v1_8_0.zip" = {
+    url = "https://github.com/keplerproject/luafilesystem/archive/v1_8_0.zip";
+    sha256 = "sha256-46a+ynqKkFIu7THbbM3F7WWkM4JlAMaGJ4TidnG54Yo=";
+  };
+  # cdk
+  "t20200923.tar.gz" = {
+    url = "http://github.com/ThomasDickey/cdk-snapshots/archive/refs/tags/t20200923.tar.gz";
+    sha256 = "sha256-rjL4oMSDJZWAZJ8pG8FApfpvrVNJvY+6D8ZV+gwvDnI=";
+  };
+  # libtermkey
+  "libtermkey-0.22.tar.gz" = {
+    url = "http://www.leonerd.org.uk/code/libtermkey/libtermkey-0.22.tar.gz";
+    sha256 = "sha256-aUW9PEqqg9qD2AoEXFVj2k7dfQN0xiwNNa7AnrMBRgA=";
+  };
+  # lua-std-regex
+  "1.0.zip" = {
+    url = "https://github.com/orbitalquark/lua-std-regex/archive/1.0.zip";
+    sha256 = "sha256-W2hKHOfqYyo3qk+YvPJlzZfZ1wxZmMVphSlcaql+dOE=";
+  };
+  # singleapp
+  "v3.4.0.zip" = {
+    url = "https://github.com/itay-grudev/SingleApplication/archive/refs/tags/v3.4.0.zip";
+    sha256 = "sha256-FwyzM+R9ALpGH9u2RXab4Sqi4Q+p3Qs+8EdfhjPGcXY=";
+  };
+}
diff --git a/pkgs/by-name/te/textadept/package.nix b/pkgs/by-name/te/textadept/package.nix
new file mode 100644
index 000000000000..44632c5797dd
--- /dev/null
+++ b/pkgs/by-name/te/textadept/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  cmake,
+  withQt ? true,
+  libsForQt5,
+  withCurses ? false,
+  ncurses,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  version = "12.4";
+  pname = "textadept";
+
+  src = fetchFromGitHub {
+    name = "textadept11";
+    owner = "orbitalquark";
+    repo = "textadept";
+    tag = "textadept_${finalAttrs.version}";
+    hash = "sha256-nPgpQeBq5Stv2o0Ke4W2Ltnx6qLe5TIC5a8HSYVkmfI=";
+  };
+
+  nativeBuildInputs = [ cmake ] ++ lib.optionals withQt [ libsForQt5.wrapQtAppsHook ];
+
+  buildInputs = lib.optionals withQt [ libsForQt5.qtbase ] ++ lib.optionals withCurses ncurses;
+
+  cmakeFlags =
+    lib.optional withQt [ "-DQT=ON" ]
+    ++ lib.optional withCurses [
+      "-DCURSES=ON"
+      "-DQT=OFF"
+    ];
+
+  preConfigure =
+    ''
+      mkdir -p $PWD/build/_deps
+
+    ''
+    + lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (
+        name: params: "ln -s ${fetchurl params} $PWD/build/_deps/${name}"
+      ) (import ./deps.nix)
+    );
+
+  meta = {
+    description = "Extensible text editor based on Scintilla with Lua scripting";
+    homepage = "http://foicica.com/textadept";
+    downloadPage = "https://github.com/orbitalquark/textadept";
+    changelog = "https://github.com/orbitalquark/textadept/releases/tag/textadept_${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      raskin
+      mirrexagon
+      arcuru
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "textadept";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a26aeb132c88..bd36fb61ce1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5307,8 +5307,6 @@ with pkgs;
 
   texmaker = qt6Packages.callPackage ../applications/editors/texmaker { };
 
-  textadept = callPackage ../applications/editors/textadept { };
-
   texworks = qt6Packages.callPackage ../applications/editors/texworks { };
 
   theLoungePlugins =
