From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Mon, 19 Aug 2024 07:31:49 +0000
Message-ID: <335666.rc1721331284@nixpkgs.nixlore.dev>
In-Reply-To: <335666.rc1721089468@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.rc1721089468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1721331284
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/build2/setup-hook.sh b/pkgs/development/tools/build-managers/build2/setup-hook.sh
> @@ -1,3 +1,5 @@
> +# shellcheck shell=bash disable=SC2034,SC2157

re build2

> [SC2034](https://www.shellcheck.net/wiki/SC2034) foo appears unused. Verify it or export it.

Triggered by `setOutputFlags=`.

> [SC2157](https://www.shellcheck.net/wiki/SC2157) Argument to implicit -n is always true due to literal strings.

Triggered by `if [ -n "@isTargetDarwin@" ]; then`. I assume the `@isTargetDarwin@` is actually replaced by some preprocessor, so this doesn't really apply?

Moved the disable to the respective lines in both cases.
