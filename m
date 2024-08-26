From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumper: init at 0-unstable-2024-08-26
Date: Mon, 26 Aug 2024 21:03:20 +0000
Message-ID: <337490.rc1731825289@nixpkgs.nixlore.dev>
In-Reply-To: <337490.rc1731415902@nixpkgs.nixlore.dev>
References: <337490@nixpkgs.nixlore.dev> <337490.rc1731415902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337490#discussion_r1731825289
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumper/package.nix b/pkgs/by-name/ju/jumper/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    pkgs.fzf # enables fuzzy finding
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp jumper $out/bin

Sorry, looks like outputBin won't work if this isn't a split package.

Just use the following:
```suggestion
    install -Dm755 jumper -T $out/bin/jumper
```
