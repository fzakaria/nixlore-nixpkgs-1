From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbsd.{pathDefinesHook,init,mount}: init
Date: Sun, 28 Dec 2025 00:00:40 +0000
Message-ID: <359419.rc2649388878@nixpkgs.nixlore.dev>
In-Reply-To: <359419.patch.adcce80ec764@nixpkgs.nixlore.dev>
References: <359419@nixpkgs.nixlore.dev> <359419.patch.adcce80ec764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359419#discussion_r2649388878
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pathDefinesHook/setup-hook.sh b/pkgs/os-specific/bsd/openbsd/pkgs/pathDefinesHook/setup-hook.sh
> @@ -0,0 +1,30 @@
> +# include this hook to override the filepath #defines in <paths.h>
> +# adding `PATH_DEFINE__PATH_BSHELL = runtimeShell` to your derivation will add
> +# `#define _PATH_BSHELL ${runtimeShell}` to your include/paths.h
> +
> +pathDefinesIncludeFile="$TMP/pathDefinesInclude/paths.h"

should use `mktemp`
