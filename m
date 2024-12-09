From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve EOL evaluation errors
Date: Mon, 09 Dec 2024 02:32:10 +0000
Message-ID: <363439.rc1875194358@nixpkgs.nixlore.dev>
In-Reply-To: <363439.rc1875189834@nixpkgs.nixlore.dev>
References: <363439@nixpkgs.nixlore.dev> <363439.rc1875189834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363439#discussion_r1875194358
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
> @@ -22,7 +22,14 @@
> [...]
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "${unwrapped.pname}-wrapped";
> -  inherit (unwrapped) version meta;
> +  inherit (unwrapped) version;
> +
> +  meta = {
> +    description = "${unwrapped.meta.description} (wrapper)";
> +    maintainers = with lib.maintainers; [ corngood ];

I mean, you can be, but the wrapped package is also affecting the end result, so their maintainers should be preserved and then you added on top (even though it won't change much as currently you're the maintainer for both).
