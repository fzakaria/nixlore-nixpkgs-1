From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 3.80.1 -> 4.16.0
Date: Wed, 21 May 2025 18:47:47 +0000
Message-ID: <377334.rc2100950032@nixpkgs.nixlore.dev>
In-Reply-To: <377334.rc2100758733@nixpkgs.nixlore.dev>
References: <377334@nixpkgs.nixlore.dev> <377334.rc2100758733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377334#discussion_r2100950032
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -11,23 +11,34 @@
> [...]
> +      postPatch
> +      ;
> +    hash = "sha256-msIXeN8t8Dm3RUkw4woZIMn7wXxw/0jVl8oFmkPJbrA=";
>    };
>  
> +  postPatch = ''
> +    sed -i 's/9\.12\.0/9.15.9/g' package.json
> +  '';

Ah @gepbird's suggestion from the insulator2 derivation is better than just the comment so that no one will have to lookup the upstream version changes each time there's a package upgrade.

```suggestion
  # pnpm packageManager version in workers-sdk root package.json may not match nixpkgs
  postPatch = ''
    jq 'del(.packageManager)' package.json | sponge package.json
  '';
```

unless the version difference were to actually cause a problem with the build.
Note that if you would like to use this option, you'd also need to add `jq` and `moreutils` to the derivation arguments so that they are available to reference in `nativeBuildInputs` as illustrated in the insulator2 derivation that @gepbird links to above.

Using `pnpm_9.version` to reference the nixpkgs version is certainly better as well, but you'd still have to manually reference the upstream package.json's hard-coded pnpm version which seems like an unnecessary chore.

Not sure if anything still needs to be done to the `.engines.pnpm` and `.volta.pnpm` fields in this case.
