From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: fix cross-compile
Date: Thu, 02 Jan 2025 10:14:48 +0000
Message-ID: <370171.rc1900722826@nixpkgs.nixlore.dev>
In-Reply-To: <370171.rc1900721781@nixpkgs.nixlore.dev>
References: <370171@nixpkgs.nixlore.dev> <370171.rc1900721781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370171#discussion_r1900722826
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rspamd/fix-undefined-function.patch b/pkgs/by-name/rs/rspamd/fix-undefined-function.patch
> @@ -0,0 +1,26 @@
> [...]
> +-#include "rspamd_simdutf.h"
> + #endif
> +
> ++#include "rspamd_simdutf.h"
> ++
> + /* 2 seconds to fork new process in place of dead one */
> + #define SOFT_FORK_TIME 2
> +

Right, forgot to do this after changing to fetchpatch.
