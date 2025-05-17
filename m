From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: manage the "by: package-maintainer" label
Date: Sat, 17 May 2025 10:37:16 +0000
Message-ID: <407465.rc2094088249@nixpkgs.nixlore.dev>
In-Reply-To: <407465.rc2093865906@nixpkgs.nixlore.dev>
References: <407465@nixpkgs.nixlore.dev> <407465.rc2093865906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407465#discussion_r2094088249
X-GitHub-Login: wolfgangwalther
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

Yeah, makes sense to link the source there.
