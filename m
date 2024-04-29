From: "jdev082" <jdev082@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junest: init at 7.4.8
Date: Mon, 29 Apr 2024 21:24:16 +0000
Message-ID: <306644.rc1583797235@nixpkgs.nixlore.dev>
In-Reply-To: <306644.rc1582421264@nixpkgs.nixlore.dev>
References: <306644@nixpkgs.nixlore.dev> <306644.rc1582421264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306644#discussion_r1583797235
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/junest/package.nix b/pkgs/by-name/ju/junest/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib
> +    cp -r $src/bin/ $out/
> +    cp -r $src/lib/ $out/
> +    wrapProgram $out/bin/junest --prefix PATH ${wget}/bin

I built the package locally and can't find any problems. The wrapper generated works, and it seems to be using wget as intended. 

I ran:
```
nix build .#junest
```
