From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: support structuredAttrs in setup hooks (part 3)
Date: Mon, 09 Sep 2024 06:51:02 +0000
Message-ID: <340592.rc1749661370@nixpkgs.nixlore.dev>
In-Reply-To: <340592.rc1749380100@nixpkgs.nixlore.dev>
References: <340592@nixpkgs.nixlore.dev> <340592.rc1749380100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340592#discussion_r1749661370
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/setup-hook.sh b/pkgs/os-specific/bsd/setup-hook.sh
> @@ -1,3 +1,5 @@
> +# shellcheck shell=bash disable=SC2154,SC2164

Both trigger all over the file. Imho, they should be considered disabled by default for all hooks:
- SC2154: There's a ton of variables set outside the scope of a specific hook. For example all the `makeFlags` just don't trigger because we are not using `$makeFlags` anymore with `prependToVar` and `concatTo`, so shellcheck doesn't know it's a variable.
- SC2164: Is not really a problem with `set -e`, which we have in `stdenv/generic/setup.sh`.
