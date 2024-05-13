From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.80.1 -> 0.81.1
Date: Mon, 13 May 2024 02:01:20 +0000
Message-ID: <310664.rc1597791686@nixpkgs.nixlore.dev>
In-Reply-To: <310664.patch.1a0c12d45e43@nixpkgs.nixlore.dev>
References: <310664@nixpkgs.nixlore.dev> <310664.patch.1a0c12d45e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310664#discussion_r1597791686
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -81,20 +78,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        "Emulator"
> -        "Game"
> -      ];
> -    })
> -  ];
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    cp ${finalAttrs.src}/contrib/linux/dosbox-staging.desktop $out/share/applications/dosbox-staging.desktop

```suggestion
    install -Dm644 $src/contrib/linux/dosbox-staging.desktop $out/share/applications/
```
