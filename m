From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gdm: add mainProgram
Date: Fri, 09 Aug 2024 12:25:27 +0000
Message-ID: <333437.patch.2ba76c02c0e1@nixpkgs.nixlore.dev>
In-Reply-To: <333437@nixpkgs.nixlore.dev>
References: <333437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333437/commits/2ba76c02c0e198ff0dfdf6ac5c8818b114db4a10
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/gdm.nix | 2 +-
 pkgs/desktops/gnome/core/gdm/default.nix            | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 7eb9d62a52d9..01678b21c9da 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -165,7 +165,7 @@ in
           # this environment variable.
           GDM_X_SESSION_WRAPPER = "${xSessionWrapper}";
         };
-        execCmd = "exec ${package}/bin/gdm";
+        execCmd = "exec ${lib.getExe package}";
         preStart = lib.optionalString (defaultSessionName != null) ''
           # Set default session in session chooser to a specified values – basically ignore session history.
           ${setSessionScript}/bin/set-session ${config.services.displayManager.sessionData.autologinSession}
diff --git a/pkgs/desktops/gnome/core/gdm/default.nix b/pkgs/desktops/gnome/core/gdm/default.nix
index 3bf5ca788e02..8a9f52957ea9 100644
--- a/pkgs/desktops/gnome/core/gdm/default.nix
+++ b/pkgs/desktops/gnome/core/gdm/default.nix
@@ -193,5 +193,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl2Plus;
     maintainers = teams.gnome.members;
     platforms = platforms.linux;
+    mainProgram = "gdm";
   };
 })
