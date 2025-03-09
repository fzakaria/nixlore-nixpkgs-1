From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.pgvecto-rs: fix cross build
Date: Sun, 09 Mar 2025 11:42:39 +0000
Message-ID: <387807.rc1986300588@nixpkgs.nixlore.dev>
In-Reply-To: <387807.patch.7d4f89aae0a8@nixpkgs.nixlore.dev>
References: <387807@nixpkgs.nixlore.dev> <387807.patch.7d4f89aae0a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387807#discussion_r1986300588
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -60,27 +61,62 @@ in
> [...]
> +        substituteInPlace ./vectors.control --subst-var-by CARGO_VERSION ${version}
> +      ''
> +      # https://github.com/jemalloc/jemalloc/pull/2812
> +      + (
> +        let
> +          patch = fetchpatch {
> +            name = "jemalloc-dep-shared-pthread.patch";
> +            url = "https://github.com/jemalloc/jemalloc/commit/86988bb5a8024854a91e27361b35af410019cdc4.patch";

This relies on this URL staying in place. What if you end up rebasing that PR and the old commit getting garbage collected?

Let's put the patch in here as a file instead, as long as it's not merged, yet.
