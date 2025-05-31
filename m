From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: fix 'hasNoMaintainers'
Date: Sat, 31 May 2025 16:53:00 +0000
Message-ID: <412184.rc2118057304@nixpkgs.nixlore.dev>
In-Reply-To: <412184.rc2114841793@nixpkgs.nixlore.dev>
References: <412184@nixpkgs.nixlore.dev> <412184.rc2114841793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412184#discussion_r2118057304
X-GitHub-Login: GrimmTheShrimp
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

Okay, this is still too verbose. All the rust crates being fetched don't have `outputHash` themselves, which means those do show up.
