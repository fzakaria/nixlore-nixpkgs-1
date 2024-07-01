From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.12.6 -> 1.13.1
Date: Mon, 01 Jul 2024 08:49:42 +0000
Message-ID: <320941.rc1660697319@nixpkgs.nixlore.dev>
In-Reply-To: <320941.rc1659754759@nixpkgs.nixlore.dev>
References: <320941@nixpkgs.nixlore.dev> <320941.rc1659754759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320941#discussion_r1660697319
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
> @@ -53,16 +55,49 @@ let
> [...]
>    sourceRoot = "${src.name}/packages/pyright";
> -  npmDepsHash = "sha256-ZFuCY2gveimFK5Hztj6k6PkeTpbR7XiyQyS5wPaNNts=";
> +  npmDepsHash = "sha256-wjwF1OlR9ohrl8gWW7ctVpeCq2Fu2m1XdHOEkXt7zjA=";
>  
>    postPatch = ''
>      chmod +w ../../
> +    mkdir ../../docstubs
> +    cp -r ${docstubs}/stubs ../../docstubs

Seeing that it's a pattern that i see pretty often in nixpkgs judging by `rg -- 'ln -s \$\{.*\$out' pkgs`, would that be the case? I don't have the sufficient knowledge to confirm whether that should be the case but, as long as that source file is being referenced as a link, why should it be GCed?
