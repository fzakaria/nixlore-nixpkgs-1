From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] sddm: 0.20.0-unstable -> 0.21.0
Date: Mon, 05 Feb 2024 16:10:27 +0000
Message-ID: <286522.patch.7b74d9a4acf3@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522/commits/7b74d9a4acf3cad61612a83dccb115eaec06fb1a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/sddm.nix    |  2 +-
 .../display-managers/sddm/default.nix         |  2 +-
 .../display-managers/sddm/greeter-path.patch  | 40 +++++--------------
 .../display-managers/sddm/unwrapped.nix       | 10 ++---
 4 files changed, 18 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index d95b3f51fdea..d556bcc8b163 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -220,7 +220,7 @@ in
                 keymap_variant = xcfg.xkb.variant;
                 keymap_options = xcfg.xkb.options;
               };
-            }; in "${pkgs.weston}/bin/weston --shell=fullscreen-shell.so -c ${westonIni}";
+            }; in "${pkgs.weston}/bin/weston --shell=kiosk -c ${westonIni}";
           description = lib.mdDoc "Command used to start the selected compositor";
         };
       };
diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
index 0e09fd43f0c6..d565d2d1213f 100644
--- a/pkgs/applications/display-managers/sddm/default.nix
+++ b/pkgs/applications/display-managers/sddm/default.nix
@@ -29,6 +29,6 @@ runCommand "sddm-wrapped" {
   done
 
   for i in bin/*; do
-    makeQtWrapper ${unwrapped}/$i $out/$i --set SDDM_GREETER $out/bin/sddm-greeter
+    makeQtWrapper ${unwrapped}/$i $out/$i --set SDDM_GREETER_DIR $out/bin
   done
 ''
diff --git a/pkgs/applications/display-managers/sddm/greeter-path.patch b/pkgs/applications/display-managers/sddm/greeter-path.patch
index d8dbc8b30647..b314108952a9 100644
--- a/pkgs/applications/display-managers/sddm/greeter-path.patch
+++ b/pkgs/applications/display-managers/sddm/greeter-path.patch
@@ -1,32 +1,14 @@
 diff --git a/src/daemon/Greeter.cpp b/src/daemon/Greeter.cpp
-index c0437ae..f814146 100644
+index 07fccde..dd22a07 100644
 --- a/src/daemon/Greeter.cpp
 +++ b/src/daemon/Greeter.cpp
-@@ -85,6 +85,9 @@ namespace SDDM {
-         if (m_started)
-             return false;
- 
-+        // Nixpkgs: use wrapped greeter if available
-+        QString greeter = qEnvironmentVariable("SDDM_GREETER", QStringLiteral("%1/sddm-greeter").arg(QStringLiteral(BIN_INSTALL_DIR)));
-+
-         // themes
-         QString xcursorTheme = mainConfig.Theme.CursorTheme.get();
-         if (m_themeConfig->contains(QLatin1String("cursorTheme")))
-@@ -139,7 +142,7 @@ namespace SDDM {
-                 m_process->setProcessEnvironment(env);
-             }
-             // Greeter command
--            m_process->start(QStringLiteral("%1/sddm-greeter").arg(QStringLiteral(BIN_INSTALL_DIR)), args);
-+            m_process->start(greeter, args);
- 
-             //if we fail to start bail immediately, and don't block in waitForStarted
-             if (m_process->state() == QProcess::NotRunning) {
-@@ -173,7 +176,7 @@ namespace SDDM {
- 
-             // command
-             QStringList cmd;
--            cmd << QStringLiteral("%1/sddm-greeter").arg(QStringLiteral(BIN_INSTALL_DIR))
-+            cmd << greeter
-                 << args;
- 
-             // greeter environment
+@@ -83,7 +83,8 @@ namespace SDDM {
+     QString Greeter::greeterPathForQt(int qtVersion)
+     {
+         const QString suffix = qtVersion == 5 ? QString() : QStringLiteral("-qt%1").arg(qtVersion);
+-        return QStringLiteral(BIN_INSTALL_DIR "/sddm-greeter%1").arg(suffix);
++        const QString greeterDir = qEnvironmentVariable("SDDM_GREETER_DIR", QStringLiteral(BIN_INSTALL_DIR));
++        return QStringLiteral("%1/sddm-greeter%2").arg(greeterDir).arg(suffix);
+     }
+ 
+     bool Greeter::start() {
diff --git a/pkgs/applications/display-managers/sddm/unwrapped.nix b/pkgs/applications/display-managers/sddm/unwrapped.nix
index a18c33b0f20b..430e62a5ef4a 100644
--- a/pkgs/applications/display-managers/sddm/unwrapped.nix
+++ b/pkgs/applications/display-managers/sddm/unwrapped.nix
@@ -5,15 +5,15 @@
 }:
 let
   isQt6 = lib.versions.major qtbase.version == "6";
-in stdenv.mkDerivation {
+in stdenv.mkDerivation(finalAttrs: {
   pname = "sddm-unwrapped";
-  version = "0.20.0-unstable-2023-12-29";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "sddm";
     repo = "sddm";
-    rev = "501129294be1487f753482c29949fc1c19ef340e";
-    hash = "sha256-mLm987Ah0X9s0tBK2a45iERwYoh5JzWb3TFlSoxi8CA=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-r5mnEWham2WnoEqRh5tBj/6rn5mN62ENOCmsLv2Ht+w=";
   };
 
   patches = [
@@ -83,4 +83,4 @@ in stdenv.mkDerivation {
     platforms   = platforms.linux;
     license     = licenses.gpl2Plus;
   };
-}
+})
