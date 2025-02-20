From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/lomiri: Add transfer indicator
Date: Thu, 20 Feb 2025 22:36:30 +0000
Message-ID: <383771.patch.dc62257b496a@nixpkgs.nixlore.dev>
In-Reply-To: <383771@nixpkgs.nixlore.dev>
References: <383771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383771/commits/dc62257b496a7cd59779c4c29f8c09ff39019165
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/lomiri.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index 016b1a95691b..e09f410bc4db 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -154,7 +154,10 @@ in
           )
           ++ (
             with pkgs.lomiri;
-            [ lomiri-telephony-service ]
+            [
+              lomiri-indicator-transfer
+              lomiri-telephony-service
+            ]
             ++ lib.optionals config.networking.networkmanager.enable [ lomiri-indicator-network ]
           );
       };
