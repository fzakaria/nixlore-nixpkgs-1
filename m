From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windowtolayer: init at 0-unstable-2025-01-26
Date: Thu, 13 Feb 2025 01:17:41 +0000
Message-ID: <381601.rc1953631635@nixpkgs.nixlore.dev>
In-Reply-To: <381601.patch.d2c46961d654@nixpkgs.nixlore.dev>
References: <381601@nixpkgs.nixlore.dev> <381601.patch.d2c46961d654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381601#discussion_r1953631635
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windowtolayer/package.nix b/pkgs/by-name/wi/windowtolayer/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  cargoHash = "sha256-XuSlbBLWUkPsA0DYC4qemvAGyynkkuznA5FGBKRmNso=";
> +  useFetchCargoVendor = true;
> +
> +  nativeBuildInputs = with python3Packages; [
> +    python
> +    rustfmt
> +  ];

Why not just `python3`?

```suggestion
  nativeBuildInputs = [
    python3
    rustfmt
  ];
```

 I think at least `with` shouldn't be really used here

```suggestion
  nativeBuildInputs = [
    python3Packages.python
    rustfmt
  ];
```
