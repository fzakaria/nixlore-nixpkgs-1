From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Not a Btrfs subvolume. It's a Bind Mount. nixos-generate-config.pl gets it wrong.
Date: Fri, 10 Jan 2025 05:34:07 +0000
Message-ID: <372559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372559
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
On a Btrfs filesystem, the perl code below does not understand the difference between a mounted subvolume, and a regular directory that has been bind mounted.

https://github.com/NixOS/nixpkgs/blob/f199d57ad67ebebf001f50db0f6f823ad1cf0835/nixos/modules/installer/tools/nixos-generate-config.pl#L440

## Steps To Reproduce

Having a bind mounted /nix or /boot directory causes rebuild to fail.

## Expected behavior

Recognize that directory is bind mounted, and not a subvolume.

## Related

Possibly related bugs. #53177 #341481

## Notify maintainers

@bjornfor @anthonyroussel @Atemu @Mic92 @lheckemann @roberth @mberndt123 @ajs124 @name-snrl @lukegb @RaitoBezarius @SuperSandro2000 @Luflosi @catap @Ma27 @Artturin @worldofpeace @edolstra @prusnak

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372559
