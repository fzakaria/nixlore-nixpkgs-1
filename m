From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 18:36:33 +0000
Message-ID: <347194.rc1818157215@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818077583@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818077583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818157215
X-GitHub-Login: emilazy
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

I think we could plausibly make `makeSetupHook` run ShellCheck and make the `stdenv` bootstrap override it. OTOH I don’t know if we’d want to pull in that much Haskell closure, so maybe CI is best.
