From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: conditionally leave out systemd-bootctl services
Date: Wed, 15 Jan 2025 02:00:38 +0000
Message-ID: <373915.patch.4c29ca3069c3@nixpkgs.nixlore.dev>
In-Reply-To: <373915@nixpkgs.nixlore.dev>
References: <373915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373915/commits/4c29ca3069c37aa225c2c3ee89261eeca03fbbf8
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On systemd builds that leave out bootloader integration (i.e. `systemd.passthru.withBootloader == false`), the
systemd-bootctl@.service and systemd-bootctl.socket unit files are not installed. See
https://github.com/systemd/systemd/blob/bbe9e03f8066d1001497494ee862cf45f986b854/units/meson.build#L288.
---
 nixos/modules/system/boot/systemd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 66241b6382bc..7b456533e5ae 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -138,8 +138,10 @@ let
       "systemd-ask-password-wall.service"
 
       # Varlink APIs
+    ] ++ lib.optionals cfg.package.withBootloader [
       "systemd-bootctl@.service"
       "systemd-bootctl.socket"
+    ] ++ [
       "systemd-creds@.service"
       "systemd-creds.socket"
     ] ++ lib.optional cfg.package.withTpm2Tss [
