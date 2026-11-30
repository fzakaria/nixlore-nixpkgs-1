From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] kotatogram-desktop: move to by-name
Date: Mon, 30 Nov 2026 02:27:31 +0000
Message-ID: <595331.patch.5a61ed59f4ae@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/5a61ed59f4ae4cc4c25bbf2947493f6103342999
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/kotatogram-desktop/default.nix   | 46 -------------------
 .../by-name/ko/kotatogram-desktop/package.nix | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 46 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
 create mode 100644 pkgs/by-name/ko/kotatogram-desktop/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
deleted file mode 100644
index 9c64f305d073..000000000000
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  telegram-desktop,
-  withWebkit ? true,
-}:
-
-let
-  version = "1.4.9";
-in
-telegram-desktop.override {
-  pname = "kotatogram-desktop";
-  inherit withWebkit;
-  unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: {
-    pname = "kotatogram-desktop-unwrapped";
-    version = "${version}-unstable-2026-10-06";
-
-    src = fetchFromGitHub {
-      owner = "kotatogram";
-      repo = "kotatogram-desktop";
-      rev = "4561e1a33bb55feb692282d8ae5ba1bf6f7a72f3";
-      hash = "sha256-P+EDqXzRokgBmf6xbu9g/2wgKfUPKps/GQSXUXojlNI=";
-      fetchSubmodules = true;
-    };
-
-    # Find the Swift SDK overlays needed by the translation provider.
-    # Remove after next release
-    env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-L/usr/lib/swift";
-
-    meta = {
-      description = "Kotatogram – experimental Telegram Desktop fork";
-      longDescription = ''
-        Unofficial desktop client for the Telegram messenger, based on Telegram Desktop.
-
-        It contains some useful (or purely cosmetic) features, but they could be unstable. A detailed list is available here: https://kotatogram.github.io/changes
-      '';
-      license = lib.licenses.gpl3Only;
-      platforms = lib.platforms.all;
-      homepage = "https://kotatogram.github.io";
-      changelog = "https://github.com/kotatogram/kotatogram-desktop/releases/tag/k${version}";
-      maintainers = with lib.maintainers; [ ilya-fedin ];
-      mainProgram = "Kotatogram";
-    };
-  });
-}
diff --git a/pkgs/by-name/ko/kotatogram-desktop/package.nix b/pkgs/by-name/ko/kotatogram-desktop/package.nix
new file mode 100644
index 000000000000..9c64f305d073
--- /dev/null
+++ b/pkgs/by-name/ko/kotatogram-desktop/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  telegram-desktop,
+  withWebkit ? true,
+}:
+
+let
+  version = "1.4.9";
+in
+telegram-desktop.override {
+  pname = "kotatogram-desktop";
+  inherit withWebkit;
+  unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: {
+    pname = "kotatogram-desktop-unwrapped";
+    version = "${version}-unstable-2026-10-06";
+
+    src = fetchFromGitHub {
+      owner = "kotatogram";
+      repo = "kotatogram-desktop";
+      rev = "4561e1a33bb55feb692282d8ae5ba1bf6f7a72f3";
+      hash = "sha256-P+EDqXzRokgBmf6xbu9g/2wgKfUPKps/GQSXUXojlNI=";
+      fetchSubmodules = true;
+    };
+
+    # Find the Swift SDK overlays needed by the translation provider.
+    # Remove after next release
+    env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-L/usr/lib/swift";
+
+    meta = {
+      description = "Kotatogram – experimental Telegram Desktop fork";
+      longDescription = ''
+        Unofficial desktop client for the Telegram messenger, based on Telegram Desktop.
+
+        It contains some useful (or purely cosmetic) features, but they could be unstable. A detailed list is available here: https://kotatogram.github.io/changes
+      '';
+      license = lib.licenses.gpl3Only;
+      platforms = lib.platforms.all;
+      homepage = "https://kotatogram.github.io";
+      changelog = "https://github.com/kotatogram/kotatogram-desktop/releases/tag/k${version}";
+      maintainers = with lib.maintainers; [ ilya-fedin ];
+      mainProgram = "Kotatogram";
+    };
+  });
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98b7cc9dcdcc..a700efc3be2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8027,10 +8027,6 @@ with pkgs;
     ;
   k3s = k3s_1_36;
 
-  kotatogram-desktop =
-    callPackage ../applications/networking/instant-messengers/telegram/kotatogram-desktop
-      { };
-
   kubectl-convert = kubectl.convert;
 
   linkerd = callPackage ../applications/networking/cluster/linkerd { };
