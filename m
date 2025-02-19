From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/lomiri: Add location indicator
Date: Wed, 19 Feb 2025 00:08:57 +0000
Message-ID: <383205.patch.3a223abb714f@nixpkgs.nixlore.dev>
In-Reply-To: <383205@nixpkgs.nixlore.dev>
References: <383205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383205/commits/3a223abb714f4cee37b29e91a1d563f8124cef69
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/lomiri.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index 016b1a95691b..77ae7770c0f5 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -155,6 +155,7 @@ in
           ++ (
             with pkgs.lomiri;
             [ lomiri-telephony-service ]
+            ++ lib.optionals config.services.geoclue2.enable [ lomiri-indicator-location ]
             ++ lib.optionals config.networking.networkmanager.enable [ lomiri-indicator-network ]
           );
       };
