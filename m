From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: fix `hasNoMaintainers` for missing `maintainers` attr
Date: Thu, 21 Nov 2024 17:29:23 +0000
Message-ID: <357674.rc1852575430@nixpkgs.nixlore.dev>
In-Reply-To: <357674.patch.e4945ac5bfc5@nixpkgs.nixlore.dev>
References: <357674@nixpkgs.nixlore.dev> <357674.patch.e4945ac5bfc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357674#discussion_r1852575430
X-GitHub-Login: mweinelt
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

Couldn't we simplify that to

```suggestion
    length attrs.meta.maintainers or [ ] == 0;
```
