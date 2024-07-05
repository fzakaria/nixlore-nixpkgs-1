From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: v2.34.0 -> v3.63.2
Date: Fri, 05 Jul 2024 15:51:58 +0000
Message-ID: <324811.rc1666954847@nixpkgs.nixlore.dev>
In-Reply-To: <324811@nixpkgs.nixlore.dev>
References: <324811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324811#discussion_r1666954847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shopify-cli_3/package.nix b/pkgs/by-name/sh/shopify-cli_3/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      package = shopify-cli_3;
> +      command = "shopify version";
> +    };
> +  };
> +
> +  postInstall = ''
> +    # Disable the installCLIDependencies function.
> +    substituteInPlace $(${ripgrep}/bin/rg 'await installCLIDependencies' $out/lib/node_modules/shopify/node_modules/@shopify/cli/dist --files-with-matches) \

```suggestion
    substituteInPlace $(rg 'await installCLIDependencies' $out/lib/node_modules/shopify/node_modules/@shopify/cli/dist --files-with-matches) \
```
Can we just use grep to avoid triggering more rebuilds than necessary when changing ripgrep?
