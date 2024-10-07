From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Mon, 07 Oct 2024 16:07:20 +0000
Message-ID: <336261.rc1790509213@nixpkgs.nixlore.dev>
In-Reply-To: <336261.patch.369cfa02da5b@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.patch.369cfa02da5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1790509213
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/default.nix b/ci/request-reviews/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  name = "request-reviews";
> +  src = lib.fileset.toSource {
> +    root = ./.;
> +    fileset = lib.fileset.unions [
> +      ./get-reviewers.sh
> +      ./request-reviews.sh
> +      ./verify-base-branch.sh
> +      ./devBranches.txt

Nit: If the other files in this directory use [`kebab-case`](https://en.wikipedia.org/wiki/Letter_case#Kebab_case), this one shouldn't use [`camelCase`](https://en.wikipedia.org/wiki/Camel_case).
