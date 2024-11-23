From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: add update.nix
Date: Sat, 23 Nov 2024 14:39:32 +0000
Message-ID: <358335.rc1855204991@nixpkgs.nixlore.dev>
In-Reply-To: <358335.rc1855160814@nixpkgs.nixlore.dev>
References: <358335@nixpkgs.nixlore.dev> <358335.rc1855160814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358335#discussion_r1855204991
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
> @@ -45,14 +46,12 @@ buildGoModule rec {
> [...]
>    ];
> 
>    preConfigure = ''
> -    # use matched web files
>      rm -rf public/dist
> -    tar -xzf ${web}
> -    mv -f dist public
> +    cp -r ${web} public/dist

```
public/public.go:5:12: pattern all:dist: cannot embed irregular file dist
```
It doesn’t seem to work.
