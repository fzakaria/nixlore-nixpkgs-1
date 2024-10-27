From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 13:30:25 +0000
Message-ID: <347194.rc1818100005@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818077583@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818077583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818100005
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

I think that it (of course) does nothing at runtime, but since ShellCheck can’t reliably know what e.g. `. $dynamicVar/foo.sh` will do, it has a directive to tell it explicitly what to treat you as having sourced, so that it knows about all the things in the `stdenv` setup.

I actually quite like this as a dependency declaration and wouldn’t mind just putting it in all the hook files, but perhaps we could reasonably do it in a central place. It would be lovely to get shell hooks to condition their build on ShellCheck results like `writeShellApplication`…
