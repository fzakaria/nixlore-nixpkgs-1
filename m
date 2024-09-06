From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amp: fix build due to rust 1.80 update; refactor
Date: Fri, 06 Sep 2024 16:59:20 +0000
Message-ID: <339951.rc1747446185@nixpkgs.nixlore.dev>
In-Reply-To: <339951.patch.2c6694cd8976@nixpkgs.nixlore.dev>
References: <339951@nixpkgs.nixlore.dev> <339951.patch.2c6694cd8976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339951#discussion_r1747446185
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/amp/default.nix b/pkgs/applications/editors/amp/default.nix
> @@ -12,7 +12,14 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "sha256-xNadwz2agPbxvgUqrUf1+KsWTmeNh8hJIWcNwTzzM/M=";
>    };
>  
> -  cargoHash = "sha256-4c72l3R9OyxvslKC4RrIu/Ka3grGxIUCY6iF/NHS5X8=";
> +  cargoPatches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/jmacdonald/amp/commit/4ce866de7a2e1613951002ff61563a80e19a5c0c.patch";

> This commit does not belong to any branch on this repository, and may belong to a fork outside of the repository.

We should include the patch file if it's not upstream, because the URL won't be stable.
