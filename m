From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Sun, 27 Oct 2024 20:01:51 +0000
Message-ID: <351734.rc1818171380@nixpkgs.nixlore.dev>
In-Reply-To: <351734.patch.29c08adae171@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.patch.29c08adae171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1818171380
X-GitHub-Login: wolfgangwalther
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

So the problem with this in it's current form: `stdenv/generic/setup.sh` doesn't shellcheck itself. So when I run shellcheck on this file right now, then shellcheck will still fail for errors in the generic file.

Let's just remove that for now, until we figure out a full solution with CI, which makes sure to have generic/setup.sh be proper as well?
