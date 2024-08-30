From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doclifter: modernize
Date: Fri, 30 Aug 2024 14:27:01 +0000
Message-ID: <338036.rc1738782724@nixpkgs.nixlore.dev>
In-Reply-To: <338036.rc1738714820@nixpkgs.nixlore.dev>
References: <338036@nixpkgs.nixlore.dev> <338036.rc1738714820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338036#discussion_r1738782724
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/doclifter/default.nix b/pkgs/development/tools/misc/doclifter/default.nix
> @@ -1,14 +1,33 @@
> [...]
> -    sha256 = "sha256-3zb+H/rRmU87LWh0+kQtiRMZ4JwJ3tVrt8vQ/EeKx8Q=";
> +    url = "http://www.catb.org/~esr/doclifter/doclifter-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-3zb+H/rRmU87LWh0+kQtiRMZ4JwJ3tVrt8vQ/EeKx8Q=";
>    };
> +
> +  postPatch = ''
> +    substituteInPlace manlifter \
> +      --replace-fail '/usr/bin/env python2' '/usr/bin/env python3'

It is a shebang and will be further patched during fixup.
