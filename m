From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.12.6 -> 1.13.1
Date: Mon, 01 Jul 2024 09:03:28 +0000
Message-ID: <320941.rc1660715877@nixpkgs.nixlore.dev>
In-Reply-To: <320941.rc1659754759@nixpkgs.nixlore.dev>
References: <320941@nixpkgs.nixlore.dev> <320941.rc1659754759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320941#discussion_r1660715877
X-GitHub-Login: SomeoneSerge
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

This should work fine, and GC is not a concern in the sense that, as @kiike says, nix guarantees referential integrity.

The only potential downsides I see:

- We now _can't_ garbage collect `${docstubs}` (since there's a reference), so if `${docstubs}` was significantly larger than `${docstubs}/stubs` we could actually win by copying. Judging by the name, this shouldn't matter much with `${docstubs}`, but this has been an issue e.g. with cuda static libraries
- If Nix is deployed on a network drive, symlinks can get expensive.
