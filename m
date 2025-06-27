From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nero-umu: 1.1.1 -> 1.1.2
Date: Fri, 27 Jun 2025 06:17:37 +0000
Message-ID: <420441.patch.43bbaca7b33d@nixpkgs.nixlore.dev>
In-Reply-To: <420441@nixpkgs.nixlore.dev>
References: <420441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420441/commits/43bbaca7b33d3062c8ba0eba1c96d814b0947c97
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nero-umu/nerofs.patch     | 57 -----------------------
 pkgs/by-name/ne/nero-umu/neroprefix.patch | 11 -----
 pkgs/by-name/ne/nero-umu/package.nix      | 10 +---
 3 files changed, 2 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/by-name/ne/nero-umu/nerofs.patch
 delete mode 100644 pkgs/by-name/ne/nero-umu/neroprefix.patch

diff --git a/pkgs/by-name/ne/nero-umu/nerofs.patch b/pkgs/by-name/ne/nero-umu/nerofs.patch
deleted file mode 100644
index cb310004970f..000000000000
--- a/pkgs/by-name/ne/nero-umu/nerofs.patch
+++ /dev/null
@@ -1,57 +0,0 @@
---- a/src/nerofs.cpp
-+++ b/src/nerofs.cpp
-@@ -173,31 +173,19 @@
- 
- QString NeroFS::GetIcoextract()
- {
--    // TODO: this is for flexibility in sandboxed environments(?)
--    // idk what the "good" path should be for Flatpak, so...
--    if(QDir("/usr/bin").exists("icoextract")) {
--        return "/usr/bin/icoextract";
--    } else return "";
-+    return QStandardPaths::findExecutable("icoextract");
- }
- 
- 
- QString NeroFS::GetIcoutils()
- {
--    // TODO: this is for flexibility in sandboxed environments(?)
--    // idk what the "good" path should be for Flatpak, so...
--    if(QDir("/usr/bin").exists("icotool")) {
--        return "/usr/bin/icotool";
--    } else return "";
-+    return QStandardPaths::findExecutable("icotool");
- }
- 
- 
- QString NeroFS::GetUmU()
- {
--    // TODO: this is for flexibility in sandboxed environments(?)
--    // idk what the "good" path should be for Flatpak, so...
--    if(QDir("/usr/bin").exists("umu-run")) {
--        return "/usr/bin/umu-run";
--    } else return "";
-+    return QStandardPaths::findExecutable("umu-run");
- }
- 
- QString NeroFS::GetWinetricks(const QString &runner)
-@@ -207,17 +195,13 @@
-             return protonsPath.path() + '/' + runner + "/protonfixes/winetricks";
-         else {
-             // fall back to system winetricks
--            if(QDir("/usr/bin").exists("winetricks"))
--                return "/usr/bin/winetricks";
--            else return "";
-+            return QStandardPaths::findExecutable("winetricks");
-         }
-     } else if(QDir(protonsPath.path() + '/' + currentRunner + "/protonfixes").exists("winetricks"))
-         return protonsPath.path() + '/' + currentRunner + "/protonfixes/winetricks";
-     else {
-         // fall back to system winetricks
--        if(QDir("/usr/bin").exists("winetricks"))
--            return "/usr/bin/winetricks";
--        else return "";
-+        return QStandardPaths::findExecutable("winetricks");
-     }
- }
- 
diff --git a/pkgs/by-name/ne/nero-umu/neroprefix.patch b/pkgs/by-name/ne/nero-umu/neroprefix.patch
deleted file mode 100644
index 733237d6cdf6..000000000000
--- a/pkgs/by-name/ne/nero-umu/neroprefix.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/neroprefixsettings.cpp
-+++ b/src/neroprefixsettings.cpp
-@@ -598,7 +598,7 @@
-         tmpDir.mkdir("nero-manager");
-     QProcess process;
-     process.setWorkingDirectory(tmpDir.path()+"/nero-manager");
--    process.start("/usr/bin/curl", { "-o", "bridge.zip", "-L", "https://github.com/EnderIce2/rpc-bridge/releases/latest/download/bridge.zip" });
-+    process.start(QStandardPaths::findExecutable("curl"), { "-o", "bridge.zip", "-L", "https://github.com/EnderIce2/rpc-bridge/releases/latest/download/bridge.zip" });
-     printf("Downloading Discord RPC Bridge...\n");
- 
-     NeroPrefixSettingsWindow::blockSignals(true);
diff --git a/pkgs/by-name/ne/nero-umu/package.nix b/pkgs/by-name/ne/nero-umu/package.nix
index a0374f0925ad..639d09366e95 100644
--- a/pkgs/by-name/ne/nero-umu/package.nix
+++ b/pkgs/by-name/ne/nero-umu/package.nix
@@ -18,13 +18,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nero-umu";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "SeongGino";
     repo = "Nero-umu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sX/Z/b5stauut8qg6IV/DdsCIkdx1N3+y1jwoXHr1LY=";
+    hash = "sha256-7Wmha/WsSmbEgD2Dw2izSRzw8ldIrWcRIdUMp2okHWY=";
   };
 
   #Replace quazip git submodule with pre-packaged quazip
@@ -62,12 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "NERO_QT_VERSION" "Qt6")
   ];
 
-  #Fixes to be able to find binaries for nix
-  patches = [
-    ./nerofs.patch
-    ./neroprefix.patch
-  ];
-
   installPhase = ''
     runHook preInstall
     install -Dm755 "nero-umu" "$out/bin/nero-umu"
