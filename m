From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warehouse: init at 2.0.2
Date: Wed, 26 Mar 2025 15:29:36 +0000
Message-ID: <393407.rc2014439758@nixpkgs.nixlore.dev>
In-Reply-To: <393407.patch.1d2cd5bfbbbf@nixpkgs.nixlore.dev>
References: <393407@nixpkgs.nixlore.dev> <393407.patch.1d2cd5bfbbbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393407#discussion_r2014439758
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warehouse/package.nix b/pkgs/by-name/wa/warehouse/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +        pygobject3
> +      ]
> +    ))
> +  ];
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix PATH : "${flatpak-xdg-utils}/bin"

```suggestion
      --prefix PATH : ${lib.makeBinPath [ flatpak-xdg-utils ]}
```

You might also want to consider using `--suffix` instead of `--prefix` to make it easier for users to use their own instances of these programs if they already have them in their `PATH`.
