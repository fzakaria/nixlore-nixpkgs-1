From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-lovelace-modules.zigbee2mqtt-networkmap: Fix updateScript
Date: Thu, 27 Mar 2025 12:03:34 +0000
Message-ID: <393701.patch.5cd806515d0c@nixpkgs.nixlore.dev>
In-Reply-To: <393701@nixpkgs.nixlore.dev>
References: <393701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393701/commits/5cd806515d0cadb832ffa09728d00233a096faa7
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- .../default.nix renamed to .../package.nix
- Auto update package.json
---
 .../zigbee2mqtt-networkmap/update.sh                        | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/update.sh b/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/update.sh
index b2675bc5c3d9..6370cc85efcc 100755
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/update.sh
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/update.sh
@@ -6,4 +6,8 @@ set -xe
 dirname="$(dirname "$0")"
 
 # nix-update picks the wrong file `pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix`
-nix-update --override-filename "$dirname/default.nix" home-assistant-custom-lovelace-modules.zigbee2mqtt-networkmap
+nix-update --override-filename "$dirname/package.nix" home-assistant-custom-lovelace-modules.zigbee2mqtt-networkmap
+
+# update package.json
+source=$(nix-build -A home-assistant-custom-lovelace-modules.zigbee2mqtt-networkmap.src)
+cp "$source/package.json" "$dirname/package.json"
