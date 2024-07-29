From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Mon, 29 Jul 2024 19:53:37 +0000
Message-ID: <330917.c2256779508@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2256779508
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are a lot of `fetchurl` calls that grab files from the same repository and revision. That repo is quite small, so it would probably be fine to fetch the entire thing using `fetchFromGitHub`:
> 
> ```nix
>   cachyPatches = fetchFromGitHub {
>     owner = "CachyOS";
>     repo = "kernel-patches";
>     rev = "04fb9178158a7714aeb908c7a5310c4e0d6ea4b6";
>     hash = "sha256-KTvZxYy+UgLNg1DYBMrJrRdxDo3N5ususlrHyRBS7C8=";
>   };
> ```
> 
> and then refer to patches like this:
> 
> ```nix
> …
>     patches = [
>       {
>         name = "cachyos-base-all";
>         patch = "${cachyPatches}/6.10/all/0001-cachyos-base-all.patch";
>       }
> …
>     ];
> ```
> 
> This would make it easier to update the patchset too.

Thanks for this, testing now on a local branch.

~~Also trying to work out what the relevant config options are, the provided default config seems to contradict the script in places.~~ Worked it out.
