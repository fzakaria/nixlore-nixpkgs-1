From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.yassi: drop
Date: Tue, 25 Mar 2025 15:11:58 +0000
Message-ID: <393106.patch.214346fdfad2@nixpkgs.nixlore.dev>
In-Reply-To: <393106@nixpkgs.nixlore.dev>
References: <393106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393106/commits/214346fdfad2f0929ca0c95ce7cf17c9602b913a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work with latest pysmartthings, and upstream will have
native support for these devices in 2025.4.
---
 .../custom-components/yassi/package.nix       | 29 -------------------
 1 file changed, 29 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/yassi/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/yassi/package.nix b/pkgs/servers/home-assistant/custom-components/yassi/package.nix
deleted file mode 100644
index 50a81b463dbc..000000000000
--- a/pkgs/servers/home-assistant/custom-components/yassi/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  pysmartthings,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "samuelspagl";
-  domain = "samsung_soundbar";
-  version = "0.4.1";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "ha_samsung_soundbar";
-    rev = version;
-    hash = "sha256-uhyUQebAx4g1PT/urbyx8EZNFE9vIY0bUAKmgCwY3aQ=";
-  };
-
-  dependencies = [ pysmartthings ];
-
-  meta = with lib; {
-    description = "HomeAssistant integration for Samsung Soundbars";
-    homepage = "https://ha-samsung-soundbar.vercel.app/";
-    changelog = "https://github.com/samuelspagl/ha_samsung_soundbar/releases/tag/${version}";
-    maintainers = with maintainers; [ k900 ];
-    license = licenses.mit;
-  };
-}
