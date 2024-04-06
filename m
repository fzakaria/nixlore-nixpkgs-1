From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] buildGoModule: vendorHash fixes for proxyVendor and Go 1.22
Date: Sat, 06 Apr 2024 01:38:38 +0000
Message-ID: <301928.rc1554477406@nixpkgs.nixlore.dev>
In-Reply-To: <301928.rc1554432366@nixpkgs.nixlore.dev>
References: <301928@nixpkgs.nixlore.dev> <301928.rc1554432366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301928#discussion_r1554477406
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -142,6 +142,7 @@ Many attributes [controlling the build phase](#variables-controlling-the-build-p
>  - [`patchFlags`](#var-stdenv-patchFlags)
>  - [`postPatch`](#var-stdenv-postPatch)
>  - [`preBuild`](#var-stdenv-preBuild)
> +- `env`

I'm adding it to the list of attributes used in both "main" package and goModule, in this case. The section just above these lines say:

> Many attributes [controlling the build phase](#variables-controlling-the-build-phase) are respected by both `buildGoModule` and `buildGoPackage`. Note that `buildGoModule` reads the following attributes also when building the `vendor/` goModules fixed output derivation as well:

Which is referenced in `pkgs/build-support/go/module.nix` [here](https://github.com/NixOS/nixpkgs/pull/301928/files#diff-2cb526fd81177205f56ed65459e87babbd4799f50f9440f4cff8230ca447641dR76-R79).

I think `env` should be listed here, but correct me if I'm wrong.
