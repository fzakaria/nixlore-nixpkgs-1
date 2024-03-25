From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 18:28:48 +0000
Message-ID: <287609.rc1538059285@nixpkgs.nixlore.dev>
In-Reply-To: <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538059285
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,412 @@
> [...]
> +      }) pkgs;
> +      operator =
> +        { key, deps }:
> +        map (dep: {
> +          key = dep.outPath;
> +          deps = getPropagatedInputs dep;
> +        }) deps;
> +    };

I think it's better to refactor the helper function out. Modulo formatting:

```suggestion
    pkgs:
     let mapToPropagatedInputs = map (pkg: { key = pkg.outPath;
                                             deps = getPropagatedInputs pkg;
                                           }
                                     );
     in lib.genericClosure {
         startSet = mapToPropagatedInputs pkgs;
         operator = { key, deps }: mapToPropagatedInputs deps;
       };
```
