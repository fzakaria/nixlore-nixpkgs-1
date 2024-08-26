From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumper: init at 0-unstable-2024-08-26
Date: Mon, 26 Aug 2024 15:23:15 +0000
Message-ID: <337490.rc1731415902@nixpkgs.nixlore.dev>
In-Reply-To: <337490.patch.199acd6d8c62@nixpkgs.nixlore.dev>
References: <337490@nixpkgs.nixlore.dev> <337490.patch.199acd6d8c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337490#discussion_r1731415902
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

```suggestion
    install -Dm755 jumper -T ''${outputBin}/bin/jumper
```

It's also possible that the installPhase recognises the binary automatically. Try removing it and see if it still works. If it doesn't copy the binary as expected, add the `install` command back.
