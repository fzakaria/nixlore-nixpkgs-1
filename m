From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ly: unlock gnome-keyring on login when enabled
Date: Sat, 14 Sep 2024 18:46:26 +0000
Message-ID: <341900.patch.ca139acf0ea5@nixpkgs.nixlore.dev>
In-Reply-To: <341900@nixpkgs.nixlore.dev>
References: <341900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341900/commits/ca139acf0ea5c63c9cd756b35d51bcb2e5de7cc8
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/ly.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 5d42467a6cd8..9475f183a16d 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -96,6 +96,7 @@ in
     security.pam.services.ly = {
       startSession = true;
       unixAuth = true;
+      enableGnomeKeyring = lib.mkDefault config.services.gnome.gnome-keyring.enable;
     };
 
     environment = {
