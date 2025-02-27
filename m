From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-vackup: init at 0-unstable-2024-11-01
Date: Thu, 27 Feb 2025 23:30:27 +0000
Message-ID: <385023.rc1974490955@nixpkgs.nixlore.dev>
In-Reply-To: <385023.patch.cebb4d9522a0@nixpkgs.nixlore.dev>
References: <385023@nixpkgs.nixlore.dev> <385023.patch.cebb4d9522a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385023#discussion_r1974490955
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-vackup/package.nix b/pkgs/by-name/do/docker-vackup/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 vackup "$out/bin/vackup"
> +
> +    wrapProgram "$out/bin/vackup" \
> +      --prefix PATH : ${lib.makeBinPath [ docker ]}

```suggestion
      --suffix PATH : ${lib.makeBinPath [ docker ]}
```
`--suffix` makes more sense here according to me.
