From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Wed, 06 Aug 2025 03:28:57 +0000
Message-ID: <374753.c3157282211@nixpkgs.nixlore.dev>
In-Reply-To: <374753@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#issuecomment-3157282211
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase again to resolve conflicts, and I realized that I should fix platform support declarations/meta after considering the actual support matrix, which was #427180 and #428878 that had prompted me to do so.

- `xenPvhSystemsBuild` will be used to present `meta.platforms` when building `pkgs.grub2_xen_pvh`. It was previously set to `platforms.gnu` plus `platforms.linux`, which is not accurate. The #428878 fixed that for `pkgs.grub2_xen` (PvGrub package), and now we just align with that.
- And once again, I renamed `xenSystemsBuild` into `targets` in `grub2_pvhgrub_image`, similar to William's original PR. Because now we have `xenSystemsBuild` and `xenPvhSystemsBuild` separately in the GRUB main package, we should either align with that, or move the attrset's name to something else to avoid future confusion.
- And similarly, chain `meta.platforms` to the support `targets` attrset in `grub2_pvhgrub_image`. According to [configure.ac](https://cgit.git.savannah.gnu.org/cgit/grub.git/tree/configure.ac), only the two x86 platforms are supported in PvGrub and PvhGrub, with the latter one sharing the `i386` binary/image for both platforms.

It's mysterious that `arm`, `aarch64`, `riscv32`, `riscv64` were in `efiSystemsBuild` of `pkgs.grub2_pvgrub_image` (and by the way, the "efi" is because of copy-pasted code and has nothing to do with EFI). It turned out to be a fix of evaluation errors in #213612, all because that `meta.platforms` was set incorrectly in the first place. Now we should make it clear, only two x86 platforms are supported, ARM and RISC-V are not, at least for now.
