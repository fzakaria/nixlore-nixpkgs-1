From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Thu, 13 Jun 2024 10:20:07 +0000
Message-ID: <310617.rc1637967950@nixpkgs.nixlore.dev>
In-Reply-To: <310617.rc1637086268@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.rc1637086268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1637967950
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/babeltrace/common.nix b/pkgs/development/tools/misc/babeltrace/common.nix
> @@ -0,0 +1,43 @@
> [...]
> +, hash
> +}:
> +
> +args: stdenv.mkDerivation (finalAttrs: args // {
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://www.efficios.com/files/babeltrace/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";

I removed `finalAttrs` completely, because it's  not used for anything. I've also removed the second level of function calls so that there is just one attrset of parameters.
