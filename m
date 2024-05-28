From: "Konstantin Nazarov" <mail@knazarov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsa-udev-rules: enable udev rules for keyboards with old firmware
Date: Tue, 28 May 2024 19:09:59 +0000
Message-ID: <315428.patch.ae77400a3b9b@nixpkgs.nixlore.dev>
In-Reply-To: <315428@nixpkgs.nixlore.dev>
References: <315428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315428/commits/ae77400a3b9b46bd1bbb4861aa09f9cd51dc4ddd
X-GitHub-Login: knazarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some ZSA keyboards come with older firmware, which requires a
different set of udev rules. I've just received mine and tried to
install zsa-udev-rules in hopes that it would work with Chrome-based
firmware flasher. But it didn't work.

I digged a little bit and found out that zsa-udev-rules only installs
a subset of the udev rules that are present in the upstream
repository. This is because for most people as soon as you flash your
keyboard once, it gets updated to firmware version 21+ for which the
new rules work. I guess the original author has already flashed their
keyboard when they were working on the contribution of the udev rules.

But if your keyboard is new, it is likely that it has the older
version of firmware, because the manufacturer doesn't update their
existing inventory.

With this diff I'm adding "50-oryx-legacy.rules" file to fix the
problem. It shouldn't make any difference for other users, as it won't
match anything with new firmware.
---
 pkgs/os-specific/linux/zsa-udev-rules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/zsa-udev-rules/default.nix b/pkgs/os-specific/linux/zsa-udev-rules/default.nix
index 66485ab51dd8..9435b3e980e1 100644
--- a/pkgs/os-specific/linux/zsa-udev-rules/default.nix
+++ b/pkgs/os-specific/linux/zsa-udev-rules/default.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/lib/udev/rules.d
     cp dist/linux64/50-oryx.rules $out/lib/udev/rules.d/
+    cp dist/linux64/50-oryx-legacy.rules $out/lib/udev/rules.d/
     cp dist/linux64/50-wally.rules $out/lib/udev/rules.d/
   '';
 
