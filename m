From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mkDerivation rec {} -> mkDerivation (finalAttrs: {})
Date: Mon, 12 May 2025 17:43:11 +0000
Message-ID: <404265.rc2085158535@nixpkgs.nixlore.dev>
In-Reply-To: <404265.rc2073415327@nixpkgs.nixlore.dev>
References: <404265@nixpkgs.nixlore.dev> <404265.rc2073415327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404265#discussion_r2085158535
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xpilot/default.nix b/pkgs/games/xpilot/default.nix
> @@ -14,11 +14,11 @@
> [...]
>  }:
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "xpilot-ng";
>    version = "4.7.3";
>    src = fetchurl {
> -    url = "mirror://sourceforge/xpilot/xpilot_ng/${pname}-${version}/${pname}-${version}.tar.gz";
> +    url = "mirror://sourceforge/xpilot/xpilot_ng/${finalAttrs.pname}-${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

I think this PR should be closed -- this doesn't provide any improvement to `rec` at present, and increases e.g. thunk count.
