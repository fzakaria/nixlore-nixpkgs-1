From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 16 Mar 2025 11:25:03 +0000
Message-ID: <369283.rc1997564211@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.6b1d9846e9c2@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.6b1d9846e9c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1997564211
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/typst.section.md b/doc/languages-frameworks/typst.section.md
> @@ -0,0 +1,55 @@
> [...]
> +```
> +
> +Since Typst Universe doesn't provide a way to fetch a package with a specific hash, it can be common that Typst packages' hash in nixpkgs are outdated. The example below can fix this issue.
> +
> +```nix
> +typst.withPackages.override (old: {
> +  typstPackages = old.typstPackages // {
> +    polylux = old.typstPackages.polylux.overrideAttrs (oldPolylux: {

Should not there be a version attribute as well? Otherwise, it will just keep the old URL.
