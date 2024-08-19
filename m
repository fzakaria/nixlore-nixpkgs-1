From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Mon, 19 Aug 2024 07:21:17 +0000
Message-ID: <335666.rc1721319974@nixpkgs.nixlore.dev>
In-Reply-To: <335666.rc1721091435@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.rc1721091435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1721319974
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.9/setup-hook.sh b/pkgs/development/compilers/zig/0.9/setup-hook.sh
> @@ -1,5 +1,6 @@
>  # shellcheck shell=bash disable=SC2154,SC2086
>  
> +# shellcheck disable=SC2034

> Why does zigDefaultFlagsArray appear unused to shellcheck? It certainly looks used below...

shellcheck only detects `$zigDefaultFlagsArray` uses. But we only use this for `concatTo`, where we pass only the name of the variable without `$`.
