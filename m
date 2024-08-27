From: "In'Maldrerah Eyllisitryanmitore" <i@httpssec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: wait restart and start jobs together
Date: Tue, 27 Aug 2024 09:14:27 +0000
Message-ID: <337667.patch.c52df39ef87b@nixpkgs.nixlore.dev>
In-Reply-To: <337667@nixpkgs.nixlore.dev>
References: <337667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337667/commits/c52df39ef87b337afaa040a128df9014bb96cf9c
X-GitHub-Login: inmaldrerah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index 057604b03178..b4afa086ed60 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -1781,11 +1781,6 @@ won't take effect until you reboot the system.
                 }
             }
         }
-
-        block_on_jobs(&dbus_conn, &submitted_jobs);
-
-        remove_file_if_exists(RESTART_LIST_FILE)
-            .with_context(|| format!("Failed to remove {}", RESTART_LIST_FILE))?;
     }
 
     // Start all active targets, as well as changed units we stopped above. The latter is necessary
@@ -1818,6 +1813,9 @@ won't take effect until you reboot the system.
 
     block_on_jobs(&dbus_conn, &submitted_jobs);
 
+    remove_file_if_exists(RESTART_LIST_FILE)
+        .with_context(|| format!("Failed to remove {}", RESTART_LIST_FILE))?;
+
     remove_file_if_exists(START_LIST_FILE)
         .with_context(|| format!("Failed to remove {}", START_LIST_FILE))?;
 
