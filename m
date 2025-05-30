From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: fix 'hasNoMaintainers'
Date: Fri, 30 May 2025 10:19:27 +0000
Message-ID: <412184.rc2115602858@nixpkgs.nixlore.dev>
In-Reply-To: <412184.rc2114841793@nixpkgs.nixlore.dev>
References: <412184@nixpkgs.nixlore.dev> <412184.rc2114841793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412184#discussion_r2115602858
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -110,9 +110,7 @@ let
>    hasUnfreeLicense = attrs: hasLicense attrs && isUnfree attrs.meta.license;
>  
>    hasNoMaintainers =
> -    attrs:
> -    (attrs ? meta.maintainers && (length attrs.meta.maintainers) == 0)
> -    && (attrs ? meta.teams && (length attrs.meta.teams) == 0);
> +    attrs: (attrs.meta.maintainers or [ ] == [ ]) && (attrs.meta.teams or [ ] == [ ]);

Almost all of them, I think. Most just have `meta = {};`. See for example `pkgs/build-support/fetchurl/default.nix`, which has that as default
