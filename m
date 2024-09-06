From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] switch-to-configuration-ng: clear environment when reexecing as user
Date: Fri, 06 Sep 2024 16:54:06 +0000
Message-ID: <340139.patch.c80b1661155a@nixpkgs.nixlore.dev>
In-Reply-To: <340139@nixpkgs.nixlore.dev>
References: <340139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340139/commits/c80b1661155a17dfef7be39e87eb7af35f378555
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids weird magic dbus variables leaking in and ruining everything.
---
 pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 4d929918227d..802b5e64f101 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -1678,6 +1678,7 @@ won't take effect until you reboot the system.
                 std::process::Command::new(&myself)
                     .uid(uid)
                     .gid(gid)
+                    .env_clear()
                     .env("XDG_RUNTIME_DIR", runtime_path)
                     .env("__NIXOS_SWITCH_TO_CONFIGURATION_PARENT_EXE", &myself)
                     .spawn()
