From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 16 Mar 2025 11:27:11 +0000
Message-ID: <369283.rc1997564620@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.6b1d9846e9c2@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.6b1d9846e9c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1997564620
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/typst.section.md b/doc/languages-frameworks/typst.section.md
> @@ -0,0 +1,55 @@
> [...]
> +## Custom Packages {#typst-custom-packages}
> +
> +Nixpkgs provide a helper `buildTypstPackage` to build custom Typst packages understood by the Typst environment. Any dependency of the custom package is required to be manually specified in `buildTypstpackage`. Here is how to do it.
> +
> +```nix
> +{ buildTypstPackage, typstPackages, fetchurl }:
> +
> +buildTypstPackage {

Should not this use `finalAttrs` pattern?
