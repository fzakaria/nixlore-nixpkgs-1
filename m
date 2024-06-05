From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: fix cross compiling
Date: Wed, 05 Jun 2024 18:11:12 +0000
Message-ID: <317477.rc1628210148@nixpkgs.nixlore.dev>
In-Reply-To: <317477.rc1628047369@nixpkgs.nixlore.dev>
References: <317477@nixpkgs.nixlore.dev> <317477.rc1628047369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317477#discussion_r1628210148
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

i think we can either use `--target` and map to libvpx's own (bespoke?) database of target triples, or we can use `--force-target` and use the nixpkgs flavor of triples.

- [here's](https://github.com/webmproject/libvpx/blob/main/configure#L98) their target database
- [here's](https://github.com/webmproject/libvpx/blob/main/build/make/configure.sh#L869) the primary way in which `--force-target` differs from ordinary `--target` (at a glance)
