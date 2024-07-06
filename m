From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: bootstrap from source
Date: Sat, 06 Jul 2024 19:20:17 +0000
Message-ID: <324982.rc1667415755@nixpkgs.nixlore.dev>
In-Reply-To: <324982@nixpkgs.nixlore.dev>
References: <324982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324982#discussion_r1667415755
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdmd/package.nix b/pkgs/by-name/gd/gdmd/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ gdc perl ];
> +
> +  postPatch = ''
> +    substituteInPlace dmd-script \
> +      --replace-fail gdcStorePath ${gdc}

This is not required, but I think it's best practice:

When creating patches, variables that are supposed to be populated are typically surrounded by `@` symbols (usually not to replace something unrelated accidentally).
So the patch file would have something like `@gcdStorePath@`.

The `substitute*` commands have the `--subst-var` and `--subst-var-by` flags that do this replacement.

```suggestion
      --subst-var-by gdcStorePath ${gdc}
```

or alternatively you could update the patch file to take in some `@gdc_dir@` directly

```suggestion
      --subst-var-by gdc_dir ${gdc}/bin
```
