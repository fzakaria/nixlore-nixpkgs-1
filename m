From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/plasma6: install kio-gdrive by default
Date: Thu, 19 Sep 2024 13:10:23 +0000
Message-ID: <343023.patch.30e0f1fea943@nixpkgs.nixlore.dev>
In-Reply-To: <343023@nixpkgs.nixlore.dev>
References: <343023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343023/commits/30e0f1fea9436495f8a507fa42f5dbead730506b
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/plasma6.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index ea2c3d15d06d..1e0c5e5a01c9 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -149,6 +149,7 @@ in {
         krdp
         kaccounts-integration
         kaccounts-providers
+        kio-gdrive # google drive interface for KIO
       ] ++ lib.optionals config.services.flatpak.enable [
         # Since PackageKit Nix support is not there yet,
         # only install discover if flatpak is enabled.
