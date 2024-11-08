From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-stage-1: Don't activate when emergency mode is triggered
Date: Fri, 08 Nov 2024 07:02:19 +0000
Message-ID: <354417.patch.14ee3086304f@nixpkgs.nixlore.dev>
In-Reply-To: <354417@nixpkgs.nixlore.dev>
References: <354417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354417/commits/14ee3086304ff71b66d4cc535898d51562a2f2e1
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's technically possible for something to trigger emergency mode
without failing any of `initrd-nixos-activation`'s
dependencies. Unusual, but it seems like it should not be attempted in
such cases.
---
 nixos/modules/system/boot/systemd/initrd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 1915fef59cc4..aa896ca23811 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -585,6 +585,7 @@ in {
           "initrd-fs.target"
           config.boot.initrd.systemd.services.initrd-find-nixos-closure.name
         ];
+        conflicts = [ "emergency.service" "emergency.target" ];
         requiredBy = [ "initrd.target" ];
         unitConfig = {
           AssertPathExists = "/etc/initrd-release";
