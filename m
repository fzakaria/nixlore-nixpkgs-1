From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 11 Nov 2024 22:26:25 +0000
Message-ID: <355053.rc1837269431@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1836942540@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1836942540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1837269431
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

This a fixed-output derivation so the only way to make it rebuild is to change the hash, or forcefully with --rebuild. If supportedArchitectures changed, nothing would actually happen because the deelrivation with this output has was already in the nix store But it would silently make the derivation non-reproducible.

If this value ever needs to change then we need scan nixpkgs and update the output hashes.

We could predefine all possible supported platforms, or just the one nixpkgs currently supports. Not sure what the best option is here.

Sorry I'm afk this week, writing this on my phone so I can't really have a look at this in any depth until I'm back.

Edit: Does nixpkgs-review double check (rebuild) FODs?
