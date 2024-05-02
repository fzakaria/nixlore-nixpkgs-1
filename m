From: "arkannon" <arkannon@arkmac.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] changed to by-name
Date: Thu, 02 May 2024 04:09:43 +0000
Message-ID: <308428.patch.e4f7bf5c18e2@nixpkgs.nixlore.dev>
In-Reply-To: <308428@nixpkgs.nixlore.dev>
References: <308428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308428/commits/e4f7bf5c18e2f26e65814bf8386b6c7c3cbc9294
X-GitHub-Login: ArkieSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nextcloud-client-bin/default.nix          |  2 -
 .../nextcloud-client-bin/generic.nix          | 50 -------------------
 .../nextcloud-client-bin-darwin.nix           |  7 ---
 .../ne/nextcloud-client-bin/default.nix       |  2 +
 .../ne/nextcloud-client-bin/generic.nix       | 50 +++++++++++++++++++
 .../nextcloud-client-bin-darwin.nix           |  7 +++
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 59 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/applications/networking/nextcloud-client-bin/default.nix
 delete mode 100644 pkgs/applications/networking/nextcloud-client-bin/generic.nix
 delete mode 100644 pkgs/applications/networking/nextcloud-client-bin/nextcloud-client-bin-darwin.nix
 create mode 100644 pkgs/by-name/ne/nextcloud-client-bin/default.nix
 create mode 100644 pkgs/by-name/ne/nextcloud-client-bin/generic.nix
 create mode 100644 pkgs/by-name/ne/nextcloud-client-bin/nextcloud-client-bin-darwin.nix

diff --git a/pkgs/applications/networking/nextcloud-client-bin/default.nix b/pkgs/applications/networking/nextcloud-client-bin/default.nix
deleted file mode 100644
index 62b661d12e68..000000000000
--- a/pkgs/applications/networking/nextcloud-client-bin/default.nix
+++ /dev/null
@@ -1,2 +0,0 @@
-{ callPackage, targetPlatform }:
-callPackage ./nextcloud-client-bin-darwin.nix { }
diff --git a/pkgs/applications/networking/nextcloud-client-bin/generic.nix b/pkgs/applications/networking/nextcloud-client-bin/generic.nix
deleted file mode 100644
index 4d68f9427e94..000000000000
--- a/pkgs/applications/networking/nextcloud-client-bin/generic.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ darwin
-, p7zip
-, libarchive
-, stdenv
-, lib
-, fetchurl
-}:
-{ pname, version, url, hash }:
-
-let
-  inherit (stdenv) targetPlatform;
-  ARCH = if targetPlatform.isArch64 then "arm64" else "x64";
-in stdenv.mkDerivation rec {
-  inherit pname version;
-
-  src = fetchurl {
-    inherit url hash;
-  };
-
-  unpackPhase = lib.optionalString stdenv.isDarwin
-  ''
-    7z x $src
-    bsdtar -xf Payload~
-  '';
-
-  nativeBuildInputs = lib.optionalString stdenv.isDarwin [
-    p7zip
-    libarchive
-  ];
-
-  installPhase = lib.optionalString stdenv.isDarwin
-  ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    ls
-    cp -R Applications/Nextcloud.app $out/Applications
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://nextcloud.com";
-    license = licenses.gpl2Plus;
-    maintainers = [  ];
-    platforms = platforms.darwin;
-    mainProgrm = "nextcloud";
-  };
-}
-
diff --git a/pkgs/applications/networking/nextcloud-client-bin/nextcloud-client-bin-darwin.nix b/pkgs/applications/networking/nextcloud-client-bin/nextcloud-client-bin-darwin.nix
deleted file mode 100644
index 0594023f6429..000000000000
--- a/pkgs/applications/networking/nextcloud-client-bin/nextcloud-client-bin-darwin.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ callPackage }:
-callPackage ./generic.nix { } rec {
-  pname = "nextcloud-client-bin";
-  version = "3.13.0";
-  url = "https://github.com/nextcloud-releases/desktop/releases/latest/download/Nextcloud-3.13.0.pkg";
-  hash = "sha256-xqrOJxkFCQcTN7N0ZEjT85zn+u/o/fJUMZdaMBizls0=";
-}
diff --git a/pkgs/by-name/ne/nextcloud-client-bin/default.nix b/pkgs/by-name/ne/nextcloud-client-bin/default.nix
new file mode 100644
index 000000000000..62b661d12e68
--- /dev/null
+++ b/pkgs/by-name/ne/nextcloud-client-bin/default.nix
@@ -0,0 +1,2 @@
+{ callPackage, targetPlatform }:
+callPackage ./nextcloud-client-bin-darwin.nix { }
diff --git a/pkgs/by-name/ne/nextcloud-client-bin/generic.nix b/pkgs/by-name/ne/nextcloud-client-bin/generic.nix
new file mode 100644
index 000000000000..4d68f9427e94
--- /dev/null
+++ b/pkgs/by-name/ne/nextcloud-client-bin/generic.nix
@@ -0,0 +1,50 @@
+{ darwin
+, p7zip
+, libarchive
+, stdenv
+, lib
+, fetchurl
+}:
+{ pname, version, url, hash }:
+
+let
+  inherit (stdenv) targetPlatform;
+  ARCH = if targetPlatform.isArch64 then "arm64" else "x64";
+in stdenv.mkDerivation rec {
+  inherit pname version;
+
+  src = fetchurl {
+    inherit url hash;
+  };
+
+  unpackPhase = lib.optionalString stdenv.isDarwin
+  ''
+    7z x $src
+    bsdtar -xf Payload~
+  '';
+
+  nativeBuildInputs = lib.optionalString stdenv.isDarwin [
+    p7zip
+    libarchive
+  ];
+
+  installPhase = lib.optionalString stdenv.isDarwin
+  ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    ls
+    cp -R Applications/Nextcloud.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://nextcloud.com";
+    license = licenses.gpl2Plus;
+    maintainers = [  ];
+    platforms = platforms.darwin;
+    mainProgrm = "nextcloud";
+  };
+}
+
diff --git a/pkgs/by-name/ne/nextcloud-client-bin/nextcloud-client-bin-darwin.nix b/pkgs/by-name/ne/nextcloud-client-bin/nextcloud-client-bin-darwin.nix
new file mode 100644
index 000000000000..0594023f6429
--- /dev/null
+++ b/pkgs/by-name/ne/nextcloud-client-bin/nextcloud-client-bin-darwin.nix
@@ -0,0 +1,7 @@
+{ callPackage }:
+callPackage ./generic.nix { } rec {
+  pname = "nextcloud-client-bin";
+  version = "3.13.0";
+  url = "https://github.com/nextcloud-releases/desktop/releases/latest/download/Nextcloud-3.13.0.pkg";
+  hash = "sha256-xqrOJxkFCQcTN7N0ZEjT85zn+u/o/fJUMZdaMBizls0=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aba0edcb6fc0..5d6d04d8de07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11018,8 +11018,6 @@ with pkgs;
 
   nextcloud-client = libsForQt5.callPackage ../applications/networking/nextcloud-client { };
 
-  nextcloud-client-bin = callPackage ../applications/networking/nextcloud-client-bin { };
-
   nextcloud-news-updater = callPackage ../servers/nextcloud/news-updater.nix { };
 
   nextcloud-notify_push = callPackage ../servers/nextcloud/notify_push.nix { };
