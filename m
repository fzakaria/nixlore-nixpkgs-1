From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add github action to evaluate nixos options
Date: Mon, 02 Dec 2024 13:40:55 +0000
Message-ID: <360876.rc1865871860@nixpkgs.nixlore.dev>
In-Reply-To: <360876.patch.f87784e12b62@nixpkgs.nixlore.dev>
References: <360876@nixpkgs.nixlore.dev> <360876.patch.f87784e12b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360876#discussion_r1865871860
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/nixos-options.yml b/.github/workflows/nixos-options.yml
> @@ -0,0 +1,30 @@
> [...]
> +          extra_nix_config: sandbox = true
> +      - name: Building NixOS options
> +        run: |
> +           nix-build ./nixos/release.nix \
> +             -I ./. \
> +             --option restrict-eval true \
> +             --option allow-import-from-derivation false \
> +             -A options

Here's what that builds:

https://github.com/NixOS/nixpkgs/blob/df0a5e3f01e2d140c7c1085d5aa791a0a4b67385/nixos/release.nix#L150

I do wish that line were hoisted here, rather than being referred to as "option". It's more clear that we're building the NixOS manual's JSON representation as a proxy for loading all the modules and evaluating them.

Known things it misses: evaluating all the expressions that trigger when the module's enable option is set, for instance.
