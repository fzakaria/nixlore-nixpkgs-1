From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Mon, 14 Apr 2025 05:30:38 +0000
Message-ID: <394797.rc2041439948@nixpkgs.nixlore.dev>
In-Reply-To: <394797.patch.650eb613e64c@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev> <394797.patch.650eb613e64c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#discussion_r2041439948
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -108,7 +108,10 @@ let
>  
>    hasUnfreeLicense = attrs: hasLicense attrs && isUnfree attrs.meta.license;
>  
> -  hasNoMaintainers = attrs: attrs ? meta.maintainers && (length attrs.meta.maintainers) == 0;
> +  hasNoMaintainers =
> +    attrs:
> +    (attrs ? meta.maintainers && (length attrs.meta.maintainers) == 0)
> +    || (attrs ? meta.teams && (length attrs.meta.teams) == 0);

This should be &&
