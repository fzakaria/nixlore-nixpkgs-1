From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] signalbackup-tools: update to new darwin SDK pattern
Date: Mon, 28 Oct 2024 18:44:53 +0000
Message-ID: <351956.patch.0a8d9266d69a@nixpkgs.nixlore.dev>
In-Reply-To: <351956@nixpkgs.nixlore.dev>
References: <351956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351956/commits/0a8d9266d69a2e21c1abb614eaa2acdf3718a097
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../signalbackup-tools/default.nix            | 56 ------------------
 .../by-name/si/signalbackup-tools/package.nix | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 -
 3 files changed, 59 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
 create mode 100644 pkgs/by-name/si/signalbackup-tools/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
deleted file mode 100644
index 5eeab919a4a3..000000000000
--- a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  cmake,
-  pkg-config,
-
-  darwin,
-  dbus,
-  openssl,
-  sqlite,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "signalbackup-tools";
-  version = "20241105-2";
-
-  src = fetchFromGitHub {
-    owner = "bepaald";
-    repo = "signalbackup-tools";
-    rev = version;
-    hash = "sha256-ucyNJTn/wt4X4ptDrMu/XbeQrbeMKms8c0oXqH280H0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-    sqlite
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    dbus
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk_11_0.frameworks.Security
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    cp signalbackup-tools $out/bin/
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Tool to work with Signal Backup files";
-    mainProgram = "signalbackup-tools";
-    homepage = "https://github.com/bepaald/signalbackup-tools";
-    license = licenses.gpl3Only;
-    maintainers = [ maintainers.malo ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/si/signalbackup-tools/package.nix b/pkgs/by-name/si/signalbackup-tools/package.nix
new file mode 100644
index 000000000000..a8fe62996d32
--- /dev/null
+++ b/pkgs/by-name/si/signalbackup-tools/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  cmake,
+  pkg-config,
+
+  apple-sdk_11,
+  darwinMinVersionHook,
+  dbus,
+  openssl,
+  sqlite,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "signalbackup-tools";
+  version = "20241105-2";
+
+  src = fetchFromGitHub {
+    owner = "bepaald";
+    repo = "signalbackup-tools";
+    rev = version;
+    hash = "sha256-ucyNJTn/wt4X4ptDrMu/XbeQrbeMKms8c0oXqH280H0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    sqlite
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    dbus
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Needed for `utimensat` on `x86_64-darwin`
+    apple-sdk_11
+    (darwinMinVersionHook "11.3")
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp signalbackup-tools $out/bin/
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Tool to work with Signal Backup files";
+    mainProgram = "signalbackup-tools";
+    homepage = "https://github.com/bepaald/signalbackup-tools";
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.malo ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee5cf9af5d83..fdca75f21de7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12077,9 +12077,6 @@ with pkgs;
 
   sigil = libsForQt5.callPackage ../applications/editors/sigil { };
 
-  signalbackup-tools = darwin.apple_sdk_11_0.callPackage
-    ../applications/networking/instant-messengers/signalbackup-tools { };
-
   signald = callPackage ../applications/networking/instant-messengers/signald { };
 
   signaldctl = callPackage ../applications/networking/instant-messengers/signaldctl { };
