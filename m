From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/plasma5: enable Orca by default
Date: Mon, 02 Sep 2024 17:51:41 +0000
Message-ID: <339069.patch.cda3c82d9219@nixpkgs.nixlore.dev>
In-Reply-To: <339069@nixpkgs.nixlore.dev>
References: <339069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339069/commits/cda3c82d92197513fcdb61a8ba725cf595703c46
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 1893eb5d7f9a..90a1596d57e6 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -357,6 +357,9 @@ in
         pkgs.media-player-info
       ];
 
+      # Enable screen reader by default
+      services.orca.enable = mkDefault true;
+
       services.displayManager.sddm = {
         theme = mkDefault "breeze";
       };
