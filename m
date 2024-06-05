From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: fix cross compiling
Date: Wed, 05 Jun 2024 18:14:10 +0000
Message-ID: <317477.rc1628214508@nixpkgs.nixlore.dev>
In-Reply-To: <317477.rc1628047369@nixpkgs.nixlore.dev>
References: <317477@nixpkgs.nixlore.dev> <317477.rc1628047369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317477#discussion_r1628214508
X-GitHub-Login: RossComputerGuy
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

Ideally, we should be using `--target` exclusively. It sounds like `--force-target` is like `--target` except it bypasses the toolchain check.
