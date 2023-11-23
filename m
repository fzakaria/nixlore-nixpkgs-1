From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brill: init at 4.000.073
Date: Thu, 23 Nov 2023 07:00:51 +0000
Message-ID: <267038.rc1402973347@nixpkgs.nixlore.dev>
In-Reply-To: <267038.patch.5449b274d47b@nixpkgs.nixlore.dev>
References: <267038@nixpkgs.nixlore.dev> <267038.patch.5449b274d47b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267038#discussion_r1402973347
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brill/package.nix b/pkgs/by-name/br/brill/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  installPhase = with finalAttrs; ''
> +    runHook preInstall
> +
> +    install -Dm644 *.ttf          -t $out/share/fonts/truetype
> +    install -Dm644 *agreement.pdf -t $out/share/licenses/${pname}-${version}
> +    install -Dm644 *use.pdf       -t $out/share/doc/${pname}-${version}

```suggestion
    install -Dm644 *agreement.pdf -t $out/share/licenses/${pname}
    install -Dm644 *use.pdf       -t $out/share/doc/${pname}
```
`version` is already part of the store path.
