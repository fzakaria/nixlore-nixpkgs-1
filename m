From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: fix 'hasNoMaintainers'
Date: Mon, 02 Jun 2025 18:08:16 +0000
Message-ID: <412184.rc2121833152@nixpkgs.nixlore.dev>
In-Reply-To: <412184.rc2114841793@nixpkgs.nixlore.dev>
References: <412184@nixpkgs.nixlore.dev> <412184.rc2114841793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412184#discussion_r2121833152
X-GitHub-Login: wolfgangwalther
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

Isn't the underlying problem *typing* here? Aka it would be great if there was a `type = package` or `type = source` or ... whatever. Although that would be a much bigger effort, maybe instead of trying to hack something together here, we should work towards that bigger goal?
