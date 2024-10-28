From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Mon, 28 Oct 2024 13:12:00 +0000
Message-ID: <351734.rc1819034081@nixpkgs.nixlore.dev>
In-Reply-To: <351734.rc1818171380@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.rc1818171380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1819034081
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
> @@ -39,16 +39,20 @@
>  #
>  # Currently unsupported: URL specs (foo @ https://example.com/a.zip).
>  
> +# shellcheck source=pkgs/stdenv/generic/setup.sh
> +. /dev/null
> +

ShellCheck should not print warnings in the source file except for parsing errors. As for the out-of-lint `setup.sh`, I created #351849 to correct it.

> Let's just remove that for now, until we figure out a full solution with CI, which makes sure to have generic/setup.sh be proper as well?

That makes sense.
