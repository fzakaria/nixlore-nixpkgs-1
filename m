From: "James Atkins" <james@jamesatkins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tinyproxy: allow listening on all interfaces
Date: Tue, 14 Jan 2025 22:26:19 +0000
Message-ID: <373870.patch.7f706bb8de15@nixpkgs.nixlore.dev>
In-Reply-To: <373870@nixpkgs.nixlore.dev>
References: <373870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373870/commits/7f706bb8de15e7e06e846854737ccbfebb12bac5
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the Listen option is not present, tinyproxy will bind to all
interfaces.
---
 nixos/modules/services/networking/tinyproxy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tinyproxy.nix b/nixos/modules/services/networking/tinyproxy.nix
index 5712f7949ef0..98bb0ad9587b 100644
--- a/nixos/modules/services/networking/tinyproxy.nix
+++ b/nixos/modules/services/networking/tinyproxy.nix
@@ -63,7 +63,7 @@ in
             freeformType = settingsFormat.type;
             options = {
               Listen = mkOption {
-                type = types.str;
+                type = types.nullOr types.str;
                 default = "127.0.0.1";
                 description = ''
                   Specify which address to listen to.
