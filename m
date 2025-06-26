From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/lomiri: Add lomiri-keyboard service
Date: Thu, 26 Jun 2025 10:39:32 +0000
Message-ID: <420192.patch.5863ddc6f4d7@nixpkgs.nixlore.dev>
In-Reply-To: <420192@nixpkgs.nixlore.dev>
References: <420192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420192/commits/5863ddc6f4d79e64452940098d604a10ffb145b5
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktop-managers/lomiri.nix      | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index 57b38f81f0f3..151eac70931e 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -97,6 +97,7 @@ in
             lomiri-filemanager-app
             lomiri-gallery-app
             lomiri-history-service
+            lomiri-keyboard
             lomiri-mediaplayer-app
             lomiri-music-app
             lomiri-polkit-agent
@@ -250,6 +251,25 @@ in
               ExecStart = "${lib.getExe pkgs.lomiri.mediascanner2}";
             };
           };
+
+          "lomiri-keyboard" = {
+            description = "Lomiri Keyboard";
+            wantedBy = lomiriServiceNames;
+            after = lomiriServiceNames;
+            environment = {
+              # needed to fix lp:1233550
+              QML_BAD_GUI_RENDER_LOOP = "1";
+
+              PULSE_PROP = "media.role=feedbacksound";
+
+              # Allow keyboard vibration to bypass "Other vibrations" settings.
+              HFD_USE_PRIVILEGED_INTERFACE = "1";
+            };
+            serviceConfig = {
+              ExecStart = "${lib.getExe pkgs.lomiri.lomiri-keyboard}";
+              Restart = "on-failure";
+            };
+          };
         };
 
       systemd.services = {
