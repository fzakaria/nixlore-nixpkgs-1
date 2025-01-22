From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Wed, 22 Jan 2025 13:24:49 +0000
Message-ID: <370750.rc1925317833@nixpkgs.nixlore.dev>
In-Reply-To: <370750.patch.34539b291caa@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev> <370750.patch.34539b291caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#discussion_r1925317833
X-GitHub-Login: philiptaron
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

I don't see this pattern with the other hooks. Is it not a concern for them? Should they have it but don't? Could we omit it under the "[doctor it hurts when I do this](https://www.goodreads.com/quotes/7570350-the-patient-says-doctor-it-hurts-when-i-do-this)" rule?
