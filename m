From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: manage the "by: package-maintainer" label
Date: Sat, 17 May 2025 03:22:50 +0000
Message-ID: <407465.rc2093865906@nixpkgs.nixlore.dev>
In-Reply-To: <407465.patch.d52066e2b12d@nixpkgs.nixlore.dev>
References: <407465@nixpkgs.nixlore.dev> <407465.patch.d52066e2b12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407465#discussion_r2093865906
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -114,7 +115,13 @@ let
> [...]
> -          );
> +          )
> +          ++ lib.optional (
> +            maintainers ? ${githubAuthorId}
> +            && lib.all (lib.flip lib.elem maintainers.${githubAuthorId}) (
> +              lib.flatten (lib.attrValues maintainers)
> +            )
> +          ) "11.by: package-maintainer";

Maybe it'd be a good idea to link the part of the OfBorg source where this logic is lifted from?
