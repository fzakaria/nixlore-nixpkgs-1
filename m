From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 16 Mar 2025 20:55:43 +0000
Message-ID: <369283.rc1997706463@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1997564506@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1997564506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1997706463
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/typst.section.md b/doc/languages-frameworks/typst.section.md
> @@ -0,0 +1,55 @@
> [...]
> +
> +Since Typst Universe doesn't provide a way to fetch a package with a specific hash, it can be common that Typst packages' hash in nixpkgs are outdated. The example below can fix this issue.
> +
> +```nix
> +typst.withPackages.override (old: {
> +  typstPackages = old.typstPackages // {
> +    polylux = old.typstPackages.polylux.overrideAttrs (oldPolylux: {
> +      src = fetchurl {

I was suggesting that in a previous comment too.
