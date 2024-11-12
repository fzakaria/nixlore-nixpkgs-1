From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Tue, 12 Nov 2024 05:07:35 +0000
Message-ID: <355053.rc1837488598@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1836942540@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1836942540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1837488598
X-GitHub-Login: gador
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

This probably won't be an issue:

1. The tests for `fetchYarndeps` still passed. So, although I added the `yarnVersion` variable, I did not have to change their hashes
2. I changed the hash of an unrelated `fetchYarnDeps` from an unrelated package to `lib.fakeHash`, confirmed its the same as before after redownloading all packages, and changed the `supportedArchitectures`. The hash after that was still the same as it was initially. 

So changing`supportedArchitectures` in the future will have no effect on `yarnVersion = 1` packages
