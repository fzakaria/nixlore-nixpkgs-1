From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 3.80.1 -> 4.16.0
Date: Wed, 21 May 2025 16:51:33 +0000
Message-ID: <377334.rc2100758733@nixpkgs.nixlore.dev>
In-Reply-To: <377334.patch.2edbc076f072@nixpkgs.nixlore.dev>
References: <377334@nixpkgs.nixlore.dev> <377334.patch.2edbc076f072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377334#discussion_r2100758733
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

If this is intended to replace the pnpm version in the root package.json from upstream
https://github.com/cloudflare/workers-sdk/blob/wrangler%404.16.0/package.json#L53-L61

```json
	"packageManager": "pnpm@9.12.0",
	"engines": {
		"node": ">=18.20.0",
		"pnpm": "^9.12.0"
	},
	"volta": {
		"node": "18.20.2",
		"pnpm": "9.12.0"
	},
```

to match the current nixpkgs `pnpm_9` version
https://github.com/NixOS/nixpkgs/blob/2795c506fe8fb7b03c36ccb51f75b6df0ab2553f/pkgs/development/tools/pnpm/default.nix#L15
it might be helpful to comment on that 

```suggestion
  # replace pnpm packageManager version in workers-sdk root package.json to match nixpkgs
  postPatch = ''
    sed -i 's/9\.12\.0/9.15.9/g' package.json
  '';
```

so that future maintainers will know where to look to update the pnpm version referenced in workers-sdk to match that of nixpkgs at the time of the update or be able to debug if some other current package version happens to collide since the string replacement is not specific to the package manager and its references.
