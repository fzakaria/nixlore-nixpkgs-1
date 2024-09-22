From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swith-to-configuration-ng: don't remount nix-store.mount during upgrade
Date: Sun, 22 Sep 2024 12:25:10 +0000
Message-ID: <343709.patch.cecf849b7b64@nixpkgs.nixlore.dev>
In-Reply-To: <343709@nixpkgs.nixlore.dev>
References: <343709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343709/commits/cecf849b7b649b1fd5a4340df416f4c024bb5081
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mount can be busy and the update fails.
---
 pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 802b5e64f101..46a60a811adc 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -1293,7 +1293,8 @@ won't take effect until you reboot the system.
                 units_to_reload.insert(unit.to_string(), ());
                 record_unit(RELOAD_LIST_FILE, &unit)
             }
-        } else {
+        // systemd creates a transient mount unit for /nix/store, that we shouldn't try to unmount
+        } else if !matches!(mountpoint.as_str(), "/nix/store") {
             // Filesystem entry disappeared, so unmount it.
             units_to_stop.insert(unit, ());
         }
