From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Tue, 26 Mar 2024 00:45:48 +0000
Message-ID: <287609.rc1538449264@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1538059285@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1538059285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538449264
X-GitHub-Login: reckenrode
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

I ended up refactoring this to reuse the function since it’s effectively the same.
