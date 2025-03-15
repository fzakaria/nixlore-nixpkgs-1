From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Sat, 15 Mar 2025 07:51:18 +0000
Message-ID: <303690.rc1996634823@nixpkgs.nixlore.dev>
In-Reply-To: <303690@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r1996634823
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-plus/package.nix b/pkgs/by-name/do/doom64ex-plus/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      exec = "DOOM64EX-Plus";
> +      icon = "doom64ex-plus";
> +      desktopName = "DOOM 64 EX+";
> +      comment = "Improved, modern version of Doom64EX";
> +      categories = [ "Game" ];
> +    })
> +  ];
> +

The Makefile overrides the compiler to be `gcc` which makes it fail when it's not used in stdenv, we can fix that with:
```suggestion

  preBuild = ''
    makeFlagsArray+=("CC=$CC")
  '';

```
