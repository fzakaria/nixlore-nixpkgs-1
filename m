From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dualsensectl: migrate to pkgs/by-name and other enhancements
Date: Mon, 13 May 2024 03:50:44 +0000
Message-ID: <311254.patch.4c0f9d5733b7@nixpkgs.nixlore.dev>
In-Reply-To: <311254@nixpkgs.nixlore.dev>
References: <311254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311254/commits/4c0f9d5733b7efeed4d32cf2a071a3e0da867b66
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Format using nixfmt-rfc-style
- Switch to finalAttrs pattern
- Add passthru.tests.version
- Add passthru.updateScript
- Add meta.changelog
---
 pkgs/by-name/du/dualsensectl/package.nix  | 52 +++++++++++++++++++++++
 pkgs/tools/games/dualsensectl/default.nix | 47 --------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 52 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/du/dualsensectl/package.nix
 delete mode 100644 pkgs/tools/games/dualsensectl/default.nix

diff --git a/pkgs/by-name/du/dualsensectl/package.nix b/pkgs/by-name/du/dualsensectl/package.nix
new file mode 100644
index 000000000000..63eefab713dc
--- /dev/null
+++ b/pkgs/by-name/du/dualsensectl/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  dbus,
+  hidapi,
+  udev,
+  testers,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dualsensectl";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "nowrep";
+    repo = "dualsensectl";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+OSp9M0A0J4nm7ViDXG63yrUZuZxR7gyckwSCdy3qm0=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile --replace "/usr/" "/"
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    dbus
+    hidapi
+    udev
+  ];
+
+  makeFlags = [ "DESTDIR=$(out)" ];
+
+  passthru = {
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/nowrep/dualsensectl/releases/tag/v${finalAttrs.version}";
+    description = "Linux tool for controlling PS5 DualSense controller";
+    homepage = "https://github.com/nowrep/dualsensectl";
+    license = licenses.gpl2Only;
+    mainProgram = "dualsensectl";
+    maintainers = with maintainers; [ azuwis ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/tools/games/dualsensectl/default.nix b/pkgs/tools/games/dualsensectl/default.nix
deleted file mode 100644
index 12b3a8492f62..000000000000
--- a/pkgs/tools/games/dualsensectl/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, dbus
-, hidapi
-, udev
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dualsensectl";
-  version = "0.5";
-
-  src = fetchFromGitHub {
-    owner = "nowrep";
-    repo = "dualsensectl";
-    rev = "v${version}";
-    hash = "sha256-+OSp9M0A0J4nm7ViDXG63yrUZuZxR7gyckwSCdy3qm0=";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile --replace "/usr/" "/"
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    dbus
-    hidapi
-    udev
-  ];
-
-  makeFlags = [
-    "DESTDIR=$(out)"
-  ];
-
-  meta = with lib; {
-    description = "Linux tool for controlling PS5 DualSense controller";
-    homepage = "https://github.com/nowrep/dualsensectl";
-    license = licenses.gpl2Only;
-    mainProgram = "dualsensectl";
-    maintainers = with maintainers; [ azuwis ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f133b168a9f..071687546972 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1758,8 +1758,6 @@ with pkgs;
 
   donkey = callPackage ../tools/security/donkey { };
 
-  dualsensectl = callPackage ../tools/games/dualsensectl { };
-
   dwarfs = callPackage ../tools/filesystems/dwarfs { };
 
   dysk = callPackage ../tools/filesystems/dysk { };
