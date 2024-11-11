From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 11 Nov 2024 19:55:34 +0000
Message-ID: <355053.rc1837131442@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1836942540@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1836942540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1837131442
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -131,23 +134,68 @@ in
> [...]
> +                "ia32"
> +                "x64"
> +              ];
> +              libc = [
> +                "glibc"
> +                "musl"
> +              ];
> +            };

I'm not in the position to merge PRs, but personally I wouldn't touch any of the old builders and just start out fresh, taking pnpm as inspiration. Yarn Berry is a completely different package manager with a different API so imo it doesn't make sense to mix it with the old one.
