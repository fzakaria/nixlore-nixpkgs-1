From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opcua-commander: fix build on darwin
Date: Mon, 17 Feb 2025 14:15:28 +0000
Message-ID: <382748.rc1958311936@nixpkgs.nixlore.dev>
In-Reply-To: <382748.patch.8dd144f63d1e@nixpkgs.nixlore.dev>
References: <382748@nixpkgs.nixlore.dev> <382748.patch.8dd144f63d1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382748#discussion_r1958311936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opcua-commander/package.nix b/pkgs/by-name/op/opcua-commander/package.nix
> @@ -25,10 +26,23 @@ buildNpmPackage rec {
> [...]
> +          "esbuild"
> +        ]
> +        ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +          # Workaround for 'No loader is configured for ".node" files: node_modules/fsevents/fsevents.node'
> +          # esbuild issue is https://github.com/evanw/esbuild/issues/1051
> +          "--external:fsevents"
> +        ]
> +      );

```suggestion
        esbuildPrefix = "esbuild"
          # Workaround for 'No loader is configured for ".node" files: node_modules/fsevents/fsevents.node'
          # esbuild issue is https://github.com/evanw/esbuild/issues/1051
        ++ lib.optionalString stdenv.hostPlatform.isDarwin "--external:fsevents";
```
