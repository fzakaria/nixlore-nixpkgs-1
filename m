From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: manage the "by: package-maintainer" label
Date: Fri, 16 May 2025 19:28:37 +0000
Message-ID: <407465.rc2093575762@nixpkgs.nixlore.dev>
In-Reply-To: <407465.rc2092433772@nixpkgs.nixlore.dev>
References: <407465@nixpkgs.nixlore.dev> <407465.rc2092433772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407465#discussion_r2093575762
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -114,7 +115,8 @@ let
>            # Adds "10.rebuild-*-stdenv" label if the "stdenv" attribute was changed
>            ++ lib.mapAttrsToList (kernel: _: "10.rebuild-${kernel}-stdenv") (
>              lib.filterAttrs (_: kernelRebuilds: kernelRebuilds ? "stdenv") rebuildsByKernel
> -          );
> +          )
> +          ++ lib.optional (maintainers ? ${githubAuthorId}) "11.by: package-maintainer";

It wasn't intentional, but let's discuss the benefits/drawbacks. :)
