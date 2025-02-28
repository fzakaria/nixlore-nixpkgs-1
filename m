From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] nixos/mobilizon: create launch wrapper through runCommand
Date: Fri, 28 Feb 2025 01:55:17 +0000
Message-ID: <385695.patch.f9f83598a870@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/f9f83598a870b1e646629100c469b55f03d7b4d3
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 16fda46db7f39b608388a222f4072708c80eca28)
---
 nixos/modules/services/web-apps/mobilizon.nix | 51 +++++++++----------
 1 file changed, 23 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
index b139fc836125..d130ed905428 100644
--- a/nixos/modules/services/web-apps/mobilizon.nix
+++ b/nixos/modules/services/web-apps/mobilizon.nix
@@ -28,34 +28,29 @@ let
   # Make a package containing launchers with the correct envirenment, instead of
   # setting it with systemd services, so that the user can also use them without
   # troubles
-  launchers = pkgs.stdenv.mkDerivation {
-    pname = "${cfg.package.pname}-launchers";
-    inherit (cfg.package) version;
-
-    src = cfg.package;
-
-    nativeBuildInputs = with pkgs; [ makeWrapper ];
-
-    dontBuild = true;
-
-    installPhase = ''
-      mkdir -p $out/bin
-
-      makeWrapper \
-        $src/bin/mobilizon \
-        $out/bin/mobilizon \
-        --run '. ${secretEnvFile}' \
-        --set MOBILIZON_CONFIG_PATH "${configFile}" \
-        --set-default RELEASE_TMP "/tmp"
-
-      makeWrapper \
-        $src/bin/mobilizon_ctl \
-        $out/bin/mobilizon_ctl \
-        --run '. ${secretEnvFile}' \
-        --set MOBILIZON_CONFIG_PATH "${configFile}" \
-        --set-default RELEASE_TMP "/tmp"
-    '';
-  };
+  launchers =
+    pkgs.runCommand "${cfg.package.pname}-launchers-${cfg.package.version}"
+      {
+        src = cfg.package;
+        nativeBuildInputs = with pkgs; [ makeWrapper ];
+      }
+      ''
+        mkdir -p $out/bin
+
+        makeWrapper \
+          $src/bin/mobilizon \
+          $out/bin/mobilizon \
+          --run '. ${secretEnvFile}' \
+          --set MOBILIZON_CONFIG_PATH "${configFile}" \
+          --set-default RELEASE_TMP "/tmp"
+
+        makeWrapper \
+          $src/bin/mobilizon_ctl \
+          $out/bin/mobilizon_ctl \
+          --run '. ${secretEnvFile}' \
+          --set MOBILIZON_CONFIG_PATH "${configFile}" \
+          --set-default RELEASE_TMP "/tmp"
+      '';
 
   repoSettings = cfg.settings.":mobilizon"."Mobilizon.Storage.Repo";
   instanceSettings = cfg.settings.":mobilizon".":instance";
