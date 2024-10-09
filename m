From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] granted: 0.34.1 -> 0.35.2
Date: Wed, 09 Oct 2024 13:51:49 +0000
Message-ID: <347364.rc1793570735@nixpkgs.nixlore.dev>
In-Reply-To: <347364.patch.1cf977bad597@nixpkgs.nixlore.dev>
References: <347364@nixpkgs.nixlore.dev> <347364.patch.1cf977bad597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347364#discussion_r1793570735
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
> @@ -38,23 +41,30 @@ buildGoModule rec {
> [...]
> +      install -Dm755 $src/scripts/assume $out/bin/assume
> +      substituteInPlace $out/bin/assume \
> +        --replace /bin/bash ${bash}/bin/bash
>  
> -    wrapProgram $out/bin/assume \
> -      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
> +      wrapProgram $out/bin/assume \
> +        --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}

```suggestion
```
