From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-appservice-irc: fix signing key
Date: Tue, 21 Jan 2025 16:49:23 +0000
Message-ID: <375589.patch.dd1123fd85b5@nixpkgs.nixlore.dev>
In-Reply-To: <375589@nixpkgs.nixlore.dev>
References: <375589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375589/commits/dd1123fd85b5992a8b234fe6f6aa9d22783b0246
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generation for media proxying support

(cherry picked from commit 001492fe1715fc4d02c64824163ceeb2163c3d7b)
---
 nixos/modules/services/matrix/appservice-irc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/appservice-irc.nix b/nixos/modules/services/matrix/appservice-irc.nix
index c7cd341a9229..1360969203b5 100644
--- a/nixos/modules/services/matrix/appservice-irc.nix
+++ b/nixos/modules/services/matrix/appservice-irc.nix
@@ -228,7 +228,7 @@ in
           sed -i "s/^hs_token:.*$/$hs_token/g" ${registrationFile}
           sed -i "s/^as_token:.*$/$as_token/g" ${registrationFile}
         fi
-        if ! [ -f "${cfg.settings.ircService.mediaProxy.signingKeyPath}"]; then
+        if ! [ -f "${cfg.settings.ircService.mediaProxy.signingKeyPath}" ]; then
           ${lib.getExe pkgs.nodejs} ${pkg}/lib/generate-signing-key.js > "${cfg.settings.ircService.mediaProxy.signingKeyPath}"
         fi
         # Allow synapse access to the registration
