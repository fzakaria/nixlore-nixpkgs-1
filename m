From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 16 Mar 2025 10:17:01 +0000
Message-ID: <369283.rc1997551138@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1997468794@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1997468794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1997551138
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/typst.section.md b/doc/languages-frameworks/typst.section.md
> @@ -0,0 +1,55 @@
> [...]
> +  cetz_0_3_0
> +])
> +```
> +
> +Since Typst Universe doesn't provide an way to fetch a package with a specific hash, it can be common that Typst packages' hash in nixpkgs are outdated. The example below can fix this issue.
> +
> +```nix
> +typst.withPackages.override (old: {

1. `typst.withPackages` is a function (callable), which can only be overridden with `<function>.override`.
1. Even with `overrideAttrs`, `override` is responsible for package dependency overriding, which is relevant here.
