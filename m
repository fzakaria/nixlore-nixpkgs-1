From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Wed, 22 Jan 2025 19:19:18 +0000
Message-ID: <370750.rc1925845479@nixpkgs.nixlore.dev>
In-Reply-To: <370750.rc1925317833@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev> <370750.rc1925317833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#discussion_r1925845479
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
> @@ -0,0 +1,93 @@
> +# shellcheck shell=bash
> +
> +# Guard against double inclusion.
> +if (("${noBrokenSymlinksHookInstalled:-0}" > 0)); then
> +  nixInfoLog "skipping because the hook has been propagated more than once"
> +  return 0
> +fi
> +declare -ig noBrokenSymlinksHookInstalled=1

I think all hooks should do this -- it ensures that the hook is added to the hooks array at most once.

Without such a guard, if someone were to include the hook themselves, the hook would run twice because it would add itself to the array of hooks twice.
