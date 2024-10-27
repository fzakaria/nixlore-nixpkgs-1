From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 18:22:02 +0000
Message-ID: <347194.rc1818155014@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818077583@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818077583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818155014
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

I understood the `source` directive, but I missed the point that it was only a way to make shellcheck aware of relative / dynamic actual sourcing commands, i.e. it can't stand alone. For our use-case it would be kind of helpful if that shellcheck directive could be written standalone. With that background, `. /dev/null` makes sense.

> I actually quite like this as a dependency declaration and wouldn’t mind just putting it in all the hook files, but perhaps we could reasonably do it in a central place. It would be lovely to get shell hooks to condition their build on ShellCheck results like `writeShellApplication`…

That central place would be `make-derivation.nix`. If `mkDerivation` would just shellcheck the `setupHook` inputs.. that would be great. But that won't work, because this creates bootstrapping problems: Shellcheck can't be available so early in bootstrapping, that the first setup hook could be checked.

So I think we should in fact do the shellchecking via CI and put the "dependency declaration" in each setup hook instead.
