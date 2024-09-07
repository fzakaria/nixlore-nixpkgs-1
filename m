From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos/lomiri: Add LOA
Date: Sat, 07 Sep 2024 22:01:44 +0000
Message-ID: <340391.patch.49012eb52ade@nixpkgs.nixlore.dev>
In-Reply-To: <340391@nixpkgs.nixlore.dev>
References: <340391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340391/commits/49012eb52ade5dad32bdefa861c9da40aa486dea
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/lomiri.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index a05923fd82b5..988de71ee6f5 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -119,6 +119,7 @@ in
             lomiri-history-service
             lomiri-mediaplayer-app
             lomiri-music-app
+            lomiri-online-accounts
             lomiri-polkit-agent
             lomiri-schemas # exposes some required dbus interfaces
             lomiri-session # wrappers to properly launch the session
@@ -200,6 +201,8 @@ in
       };
 
       environment.pathsToLink = [
+        # Accounts SSO information, for online account management
+        "/share/accounts"
         # Configs for inter-app data exchange system
         "/share/lomiri-content-hub/peers"
         # Configs for inter-app URL requests
