From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nchat:_3.67_=E2=86=92_4.86?=
Date: Fri, 07 Jun 2024 21:01:08 +0000
Message-ID: <318096.patch.90beba850d28@nixpkgs.nixlore.dev>
In-Reply-To: <318096@nixpkgs.nixlore.dev>
References: <318096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318096/commits/90beba850d2886073116f5271142d2435b150728
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/nchat/default.nix      | 45 ------------
 pkgs/by-name/nc/nchat/package.nix             | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 71 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/nchat/default.nix
 create mode 100644 pkgs/by-name/nc/nchat/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/nchat/default.nix b/pkgs/applications/networking/instant-messengers/nchat/default.nix
deleted file mode 100644
index 0e3c7f6803fb..000000000000
--- a/pkgs/applications/networking/instant-messengers/nchat/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib, stdenv,  fetchFromGitHub, cmake, gperf
-, file, ncurses, openssl, readline, sqlite, zlib
-, AppKit, Cocoa, Foundation
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nchat";
-  version = "3.67";
-
-  src = fetchFromGitHub {
-    owner = "d99kris";
-    repo = "nchat";
-    rev = "v${version}";
-    hash = "sha256-PhvZejtSoDptzoMP5uIe6T0Ws/bQQXVuYH9uoZo3JsI=";
-  };
-
-  postPatch = ''
-    substituteInPlace lib/tgchat/ext/td/CMakeLists.txt \
-      --replace "get_git_head_revision" "#get_git_head_revision"
-  '';
-
-  nativeBuildInputs = [ cmake gperf ];
-
-  buildInputs = [
-    file # for libmagic
-    ncurses
-    openssl
-    readline
-    sqlite
-    zlib
-  ] ++ lib.optionals stdenv.isDarwin [ AppKit Cocoa Foundation ];
-
-  cmakeFlags = [
-    "-DHAS_WHATSAPP=OFF" # go module build required
-  ];
-
-  meta = with lib; {
-    description = "Terminal-based chat client with support for Telegram and WhatsApp";
-    mainProgram = "nchat";
-    homepage = "https://github.com/d99kris/nchat";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
new file mode 100644
index 000000000000..639aeef25d41
--- /dev/null
+++ b/pkgs/by-name/nc/nchat/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  fetchFromGitHub,
+  file, # for libmagic
+  ncurses,
+  openssl,
+  readline,
+  sqlite,
+  zlib,
+  cmake,
+  gperf,
+  stdenv,
+  darwin,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nchat";
+  version = "4.86";
+
+  src = fetchFromGitHub {
+    owner = "d99kris";
+    repo = "nchat";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ju9FabCxh/OvEFZee6ZzJEG5RpaCwR297SFk7leKnhA=";
+  };
+
+  postPatch = ''
+    substituteInPlace lib/tgchat/ext/td/CMakeLists.txt \
+      --replace "get_git_head_revision" "#get_git_head_revision"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gperf
+  ];
+
+  buildInputs =
+    [
+      file # for libmagic
+      ncurses
+      openssl
+      readline
+      sqlite
+      zlib
+    ]
+    ++ lib.optionals stdenv.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        AppKit
+        Cocoa
+        Foundation
+      ]
+    );
+
+  cmakeFlags = [
+    "-DHAS_WHATSAPP=OFF" # go module build required
+  ];
+
+  meta = with lib; {
+    description = "Terminal-based chat client with support for Telegram and WhatsApp";
+    changelog = "https://github.com/d99kris/nchat/releases/tag/v${version}";
+    homepage = "https://github.com/d99kris/nchat";
+    license = licenses.mit;
+    mainProgram = "nchat";
+    maintainers = with maintainers; [
+      luftmensch-luftmensch
+      sikmir
+    ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67c3c0e2bf76..63eead577efa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33336,10 +33336,6 @@ with pkgs;
 
   ngt = callPackage ../development/libraries/ngt { };
 
-  nchat = callPackage ../applications/networking/instant-messengers/nchat {
-    inherit (darwin.apple_sdk.frameworks) AppKit Cocoa Foundation;
-  };
-
   nheko = libsForQt5.callPackage ../applications/networking/instant-messengers/nheko { };
 
   notepad-next = libsForQt5.callPackage ../applications/editors/notepad-next { };
