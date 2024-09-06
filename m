From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: skip root user when doing user reloads
Date: Fri, 06 Sep 2024 15:24:43 +0000
Message-ID: <340126.patch.44bf9a129c88@nixpkgs.nixlore.dev>
In-Reply-To: <340126@nixpkgs.nixlore.dev>
References: <340126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340126/commits/44bf9a129c88aff4ceffc7a9e8a9a109fa3b3d1d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root user can show up in the return from logind's `ListUsers` if
there is an active login session (TTY, SSH, etc.). Since the root user
does not contain a user systemd instance (i.e. no `user@0.service`), we
need to skip doing the user reloads for this user.
---
 pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 057604b03178..8d0d18cdcf9b 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -1657,6 +1657,12 @@ won't take effect until you reboot the system.
         }
         Ok(users) => {
             for (uid, name, user_dbus_path) in users {
+                // Root user does not have systemd or dbus instances running, nothing to do in this
+                // case.
+                if uid == 0 {
+                    continue;
+                }
+
                 let gid: u32 = dbus_conn
                     .with_proxy(
                         "org.freedesktop.login1",
