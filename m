From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.duckduckgo-search: 6.3.2 -> 6.3.4; python312Packages.primp: 0.6.4 -> 0.6.5
Date: Wed, 13 Nov 2024 08:42:00 +0000
Message-ID: <355393.rc1839754168@nixpkgs.nixlore.dev>
In-Reply-To: <355393.rc1838783370@nixpkgs.nixlore.dev>
References: <355393@nixpkgs.nixlore.dev> <355393.rc1838783370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355393#discussion_r1839754168
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
> @@ -13,24 +13,24 @@
> [...]
>  
>    build-system = [ setuptools ];
>  
>    dependencies = [
>      click
>      primp
> -  ];
> +  ] ++ optional-dependencies.lxml;

Because this is an optional dependency upstream. https://github.com/deedy5/duckduckgo_search/blob/9b73864c0e7d8145d99f46d4f4b6e93a069573b9/pyproject.toml#L47

I hadn't included this line when I added it and just saw it, because without it, it will not works
