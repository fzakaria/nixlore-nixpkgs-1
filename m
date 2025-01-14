From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: conditionally leave out systemd-hibernate-clear.service
Date: Tue, 14 Jan 2025 21:17:06 +0000
Message-ID: <373851.patch.8a2e54720401@nixpkgs.nixlore.dev>
In-Reply-To: <373851@nixpkgs.nixlore.dev>
References: <373851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373851/commits/8a2e5472040181a782796ac942765672418c3fa6
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On systemd builds that leave out EFI integration (i.e. `systemd.passthru.withEfi == false`), the
systemd-hibernate-clear.service unit file is not installed. See
https://github.com/systemd/systemd/blob/bbe9e03f8066d1001497494ee862cf45f986b854/units/meson.build#L332.
---
 nixos/modules/system/boot/systemd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 66241b6382bc..f32d364b57f0 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -112,7 +112,7 @@ let
       "sleep.target"
       "hybrid-sleep.target"
       "systemd-hibernate.service"
-      "systemd-hibernate-clear.service"
+      ] ++ (optional cfg.package.withEfi "systemd-hibernate-clear.service") ++ [
       "systemd-hybrid-sleep.service"
       "systemd-suspend.service"
       "systemd-suspend-then-hibernate.service"
