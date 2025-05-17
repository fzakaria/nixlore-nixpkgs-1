From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shh: rev2 enhancements to path handling, manpages, shell-completion
Date: Sat, 17 May 2025 03:07:55 +0000
Message-ID: <402678.rc2093858307@nixpkgs.nixlore.dev>
In-Reply-To: <402678.rc2091225673@nixpkgs.nixlore.dev>
References: <402678@nixpkgs.nixlore.dev> <402678.rc2091225673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402678#discussion_r2093858307
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shh/package.nix b/pkgs/by-name/sh/shh/package.nix
> @@ -42,8 +82,23 @@ rustPlatform.buildRustPackage rec {
>      iproute2
>    ];
>  
> +  # todo elvish
> +  postInstall = ''

> not silently drop the docs

You can use this

https://github.com/NixOS/nixpkgs/blob/863da33c927ad15a242d862e02d057d33c41bfb1/pkgs/by-name/uv/uv/package.nix#L55-L65

> I would honestly prefer if the package cross compiled with an error

Known errors should be thrown at eval time.
