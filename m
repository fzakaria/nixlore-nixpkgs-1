From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restique: unstable-2022-11-29 -> 0-unstable-2024-10-20
Date: Sat, 29 Mar 2025 14:40:57 +0000
Message-ID: <394340.patch.99f6d318cba3@nixpkgs.nixlore.dev>
In-Reply-To: <394340@nixpkgs.nixlore.dev>
References: <394340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394340/commits/99f6d318cba368e6729a5792fb73e403df845436
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/restique/default.nix | 52 -------------------
 pkgs/by-name/re/restique/package.nix          | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 52 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/applications/backup/restique/default.nix
 create mode 100644 pkgs/by-name/re/restique/package.nix

diff --git a/pkgs/applications/backup/restique/default.nix b/pkgs/applications/backup/restique/default.nix
deleted file mode 100644
index 64625463c83e..000000000000
--- a/pkgs/applications/backup/restique/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitea,
-  cmake,
-  libsecret,
-  qtkeychain,
-  qttools,
-  restic,
-}:
-
-mkDerivation {
-  pname = "restique";
-  version = "unstable-2022-11-29";
-
-  src = fetchFromGitea {
-    domain = "git.srcbox.net";
-    owner = "stefan";
-    repo = "restique";
-    rev = "906b0b1726c26988c910baea9665f540c37c99c4";
-    hash = "sha256-EYoADtYX+gm8T3/3gxTtdFOFGJf2rXryiTu8NIO0Ez4=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    libsecret
-    qtkeychain
-    qttools
-  ];
-
-  qtWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ restic ])
-  ];
-
-  meta = with lib; {
-    description = "Restic GUI for Desktop/Laptop Backups";
-    homepage = "https://git.srcbox.net/stefan/restique";
-    license = with licenses; [
-      gpl3Plus
-      cc-by-sa-40
-      cc0
-    ];
-    maintainers = with maintainers; [ dotlambda ];
-    mainProgram = "restique";
-  };
-}
diff --git a/pkgs/by-name/re/restique/package.nix b/pkgs/by-name/re/restique/package.nix
new file mode 100644
index 000000000000..1018f2d01156
--- /dev/null
+++ b/pkgs/by-name/re/restique/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  qt5,
+  libsForQt5,
+  fetchgit,
+  cmake,
+  libsecret,
+  restic,
+}:
+
+stdenv.mkDerivation {
+  pname = "restique";
+  version = "0-unstable-2024-10-20";
+
+  # using fetchFromGitea returns 404
+  src = fetchgit {
+    url = "https://git.srcbox.net/stefan/restique";
+    rev = "340d8326c2a2221ec155512cc6ffb2c8a866c525";
+    hash = "sha256-IBg8hRJ7nugHP+JLg0fTONgZ+oRdkJpeZzflrwSG20w=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsecret
+    libsForQt5.qtkeychain
+    qt5.qttools
+  ];
+
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ restic ])
+  ];
+
+  meta = {
+    description = "Restic GUI for Desktop/Laptop Backups";
+    homepage = "https://git.srcbox.net/stefan/restique";
+    license = with lib.licenses; [
+      gpl3Plus
+      cc-by-sa-40
+      cc0
+    ];
+    maintainers = with lib.maintainers; [ dotlambda ];
+    mainProgram = "restique";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 732cdf69d832..c75417234128 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13643,8 +13643,6 @@ with pkgs;
 
   rednotebook = python3Packages.callPackage ../applications/editors/rednotebook { };
 
-  restique = libsForQt5.callPackage ../applications/backup/restique { };
-
   retroshare = libsForQt5.callPackage ../applications/networking/p2p/retroshare { };
 
   rgp = libsForQt5.callPackage ../development/tools/rgp { };
