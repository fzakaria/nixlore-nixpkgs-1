From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bio-gappa: init at 0.8.4
Date: Tue, 09 Apr 2024 11:17:48 +0000
Message-ID: <295944.rc1557468221@nixpkgs.nixlore.dev>
In-Reply-To: <295944.patch.8199516be8d5@nixpkgs.nixlore.dev>
References: <295944@nixpkgs.nixlore.dev> <295944.patch.8199516be8d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295944#discussion_r1557468221
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bio-gappa/package.nix b/pkgs/by-name/bi/bio-gappa/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    libz
> +    bzip2
> +    xz
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ../bin/gappa $out/bin

```suggestion
    install -Dm755 ../bin/gappa $out/bin/gappa
```

Then you can remove `mkdir`. `install` is prefered over `mkdir` `mv` or `cp`.
