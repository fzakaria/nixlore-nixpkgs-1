From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.CoreSymbolication: refactor, unstable-2018-04-08 -> unstable-2018-06-17
Date: Sat, 21 Oct 2023 22:05:09 +0000
Message-ID: <262363.rc1367803930@nixpkgs.nixlore.dev>
In-Reply-To: <262363.patch.47a731673c55@nixpkgs.nixlore.dev>
References: <262363@nixpkgs.nixlore.dev> <262363.patch.47a731673c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262363#discussion_r1367803930
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/CoreSymbolication/default.nix b/pkgs/os-specific/darwin/CoreSymbolication/default.nix
> @@ -1,19 +1,23 @@
> [...]
>      sha256 = "0qpw46gwgjxiwqqjxksb8yghp2q8dwad6hzaf4zl82xpvk9n5ahj";
>    };
>  
> -  installPhase = ''
> -    mkdir -p $out/include
> -    cp -r CoreSymbolication $out/include
> -  '';
> +  makeFlags = [ "PREFIX=$(out)" "CC=cc" ];

```suggestion
  makeFlags = [ "PREFIX=$(out)" "CC=${stdenv.cc.targetPrefix}cc" ];
```
