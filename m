From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] SDL1: drop; update SDL_{image,mixer,net,ttf}
Date: Thu, 27 Mar 2025 00:54:38 +0000
Message-ID: <274836.rc2015193470@nixpkgs.nixlore.dev>
In-Reply-To: <274836.rc2009181453@nixpkgs.nixlore.dev>
References: <274836@nixpkgs.nixlore.dev> <274836.rc2009181453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274836#discussion_r2015193470
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powermanga/package.nix b/pkgs/by-name/po/powermanga/package.nix
> @@ -21,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      autoconf
>      automake
> +    # needed as of https://github.com/libsdl-org/SDL-1.2/commit/fa041e14b5f69a820b0250ae7f450111af2fdbba
> +    # which emits a PKG_CHECK_MODULES(SDL, ...) statement which sh cannot parse
> +    pkg-config

I opted to comment since this seems to be a breaking change in SDL1?
