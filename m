From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-stage-1: Remove systemd-gpt-auto-generator
Date: Sat, 30 Dec 2023 10:32:53 +0000
Message-ID: <277703.patch.56904e43d6f6@nixpkgs.nixlore.dev>
In-Reply-To: <277703@nixpkgs.nixlore.dev>
References: <277703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277703/commits/56904e43d6f6cdaf93af82d236e2126c764f07db
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't actually work in systemd stage 1 at all right now. It
cannot mount / or /usr. It still works as expected in stage 2.
---
 nixos/modules/system/boot/systemd/initrd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index d7e8a67c4bc9..c9b0586af90f 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -438,7 +438,6 @@ in {
         # generators
         "${cfg.package}/lib/systemd/system-generators/systemd-debug-generator"
         "${cfg.package}/lib/systemd/system-generators/systemd-fstab-generator"
-        "${cfg.package}/lib/systemd/system-generators/systemd-gpt-auto-generator"
         "${cfg.package}/lib/systemd/system-generators/systemd-hibernate-resume-generator"
         "${cfg.package}/lib/systemd/system-generators/systemd-run-generator"
 
