From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: fix runtime version detection error
Date: Sat, 28 Dec 2024 01:43:32 +0000
Message-ID: <368677.rc1898772896@nixpkgs.nixlore.dev>
In-Reply-To: <368677.rc1898772649@nixpkgs.nixlore.dev>
References: <368677@nixpkgs.nixlore.dev> <368677.rc1898772649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368677#discussion_r1898772896
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
> @@ -39,6 +39,14 @@ vimUtils.buildVimPlugin {
> [...]
> +  patches = [
> +    (builtins.toFile "force-version.patch" (
> +      builtins.replaceStrings [ "@tag@" ] [ "${src.tag}" ] (
> +        builtins.readFile ./force-version.patch.template
> +      )
> +    ))
> +  ];
> +

Neat, didn't knew that function
