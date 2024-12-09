From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve EOL evaluation errors
Date: Mon, 09 Dec 2024 20:31:57 +0000
Message-ID: <363439.rc1876716609@nixpkgs.nixlore.dev>
In-Reply-To: <363439.rc1875189834@nixpkgs.nixlore.dev>
References: <363439@nixpkgs.nixlore.dev> <363439.rc1875189834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363439#discussion_r1876716609
X-GitHub-Login: Atemu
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

This isn't any sort of standard or documented best practice, just my opinion.

I hold this opinion precisely because of cases like the linked one where passing through all of meta causes issues. There are further issues such as `meta.position` and who knows what other magic is hidden in meta.

I think other wrappers should also only inherit what is acually necessary.  
Just because it's the predominant pattern, that doesn't mean it's good.
