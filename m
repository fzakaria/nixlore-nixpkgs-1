From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 13:53:08 +0000
Message-ID: <296581.rc1527517614@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527514558@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527514558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527517614
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/by-name/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/by-name/mkDerivation.nix
> @@ -0,0 +1,60 @@
> [...]
> +} // lib.optionalAttrs stdenv'.isDarwin {
> +  MKRELRO = "no";
> +} // lib.optionalAttrs (stdenv'.cc.isClang or false) {
> +  HAVE_LLVM = lib.versions.major (lib.getVersion stdenv'.cc.cc);
> +} // lib.optionalAttrs (stdenv'.cc.isGNU or false) {
> +  HAVE_GCC = lib.versions.major (lib.getVersion stdenv'.cc.cc);
> +} // lib.optionalAttrs (stdenv'.isx86_32) {
> +  USE_SSP = "no";

This code actually predates me - see https://github.com/NixOS/nixpkgs/blob/a7d38622e750d08f14de9c671caf88976b54ad00/pkgs/os-specific/bsd/freebsd/default.nix#L139-L153

Do you still want it changed?
