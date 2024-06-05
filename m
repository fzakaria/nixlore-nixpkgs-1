From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: fix cross compiling
Date: Wed, 05 Jun 2024 18:03:57 +0000
Message-ID: <317477.rc1628200526@nixpkgs.nixlore.dev>
In-Reply-To: <317477.rc1628047369@nixpkgs.nixlore.dev>
References: <317477@nixpkgs.nixlore.dev> <317477.rc1628047369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317477#discussion_r1628200526
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvpx/default.nix b/pkgs/development/libraries/libvpx/default.nix
> @@ -164,7 +168,7 @@ stdenv.mkDerivation rec {
>                      experimentalFpMbStatsSupport ||
>                      experimentalEmulateHardwareSupport) "experimental")
>    ] ++ optionals (stdenv.isBSD || stdenv.hostPlatform != stdenv.buildPlatform) [
> -    "--force-target=${stdenv.hostPlatform.parsed.cpu.name}-${kernel}-gcc"
> +    "--target=${cpu}-${kernel}-gcc"

it's not just aarch64, unfortunately. somehow all these systems work on master (via `pkgsCross.$system.libvpx`), but break with this patch (not exhaustive):
- gnu32
- mips-linux-gnu
- mipsel-linux-gnu
- musl32
- musl64
- ppc64
- raspberryPi (armv6l)
- riscv32
- riscv64
- sheevaplug  (armv5tel)
