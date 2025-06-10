From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: fix 'hasNoMaintainers'
Date: Tue, 10 Jun 2025 17:18:30 +0000
Message-ID: <412184.rc2138408260@nixpkgs.nixlore.dev>
In-Reply-To: <412184.rc2114841793@nixpkgs.nixlore.dev>
References: <412184@nixpkgs.nixlore.dev> <412184.rc2114841793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412184#discussion_r2138408260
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

I think if we don't want to match FODs, then outputHash is the most reasonable thing to check.
Indeed the underlying issue is basically typing, but currently this makes the meta check for maintainers fully unusable - and proper typing is a big change i won't be making here. With the systems we currently have in place, i think what this PR is doing currently is the best thing we *can* do.
