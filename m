From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Mon, 19 Aug 2024 07:42:27 +0000
Message-ID: <335666.rc1721342823@nixpkgs.nixlore.dev>
In-Reply-To: <335666.rc1721091148@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.rc1721091148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1721342823
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -1,5 +1,6 @@
>  # shellcheck shell=bash disable=SC2154,SC2086

re zig

> [SC2154](https://www.shellcheck.net/wiki/SC2154) var is referenced but not assigned.

In this case it's `$targetOffset`, which seems to be used a few more times around other setup hooks. Not sure what it does.

Moved the disable to this specific line.

> [SC2086](https://www.shellcheck.net/wiki/SC2086) Double quote to prevent globbing and word splitting.

Seems to be unused. Removed.
