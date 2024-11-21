From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: fix `hasNoMaintainers` for missing `maintainers` attr
Date: Thu, 21 Nov 2024 18:01:31 +0000
Message-ID: <357674.rc1852622840@nixpkgs.nixlore.dev>
In-Reply-To: <357674.rc1852575430@nixpkgs.nixlore.dev>
References: <357674@nixpkgs.nixlore.dev> <357674.rc1852575430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357674#discussion_r1852622840
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -97,7 +97,7 @@ let
>    hasUnfreeLicense = attrs: hasLicense attrs && isUnfree attrs.meta.license;
>  
>    hasNoMaintainers = attrs:
> -    attrs ? meta.maintainers && (length attrs.meta.maintainers) == 0;
> +    !(attrs ? meta.maintainers) || length attrs.meta.maintainers == 0;

Or even `(attrs.meta.maintainers or [ ]) == [ ]`. [Nix uses a singleton for empty lists](https://github.com/nixos/nix/blob/45b0158d91499baf0782a828c7ea139445630c07/src/libexpr/eval.cc#L1329-L1331).
