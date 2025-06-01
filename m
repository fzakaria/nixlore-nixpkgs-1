From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/limine: switch to UKI from bzImage
Date: Sun, 01 Jun 2025 21:16:40 +0000
Message-ID: <413039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413039
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently Limine packs the kernel into bzImage format, which means they can not be directly invoked by bootloaders like systemd-boot or rEFInd. 

There is a much better way of shipping a kernel image, which is to say, by using UKIs (Unified Kernel Image).[^1] In addition, UKIs can even be individually signed by `sbctl`, so there's no issue launching them independently, in a Secureboot system.[^2]

Note that on Nixpkgs, we already have mechanisms to generate an UKI[^3], ~and boot loaders like systemd-boot default to that~.

Pinging maintainers:

@programmerlexi @lzcunt @phip1611 @surfaceflinger @prince213

[^1]: https://wiki.archlinux.org/title/UKI
[^2]: https://wiki.archlinux.org/title/Limine
[^3]: https://github.com/NixOS/nixpkgs/blob/6a51e9eec9a08bd5e5430cffcfc027a910067bc4/nixos/modules/system/boot/uki.nix#L10

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413039
