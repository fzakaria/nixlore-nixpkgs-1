From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 15:41:20 +0000
Message-ID: <347194.rc1818127029@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818077583@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818077583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818127029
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

ShellCheck's `source` directive specifies the path to the sourced script (absolute or relative to where ShellCheck is executed.). The trick of `. /dev/null` is that it does nothing at run time (`/dev/null behaves like an empty file when reading) but tells ShellScript that `setup.sh` will be sourced. I assume that ShellCheck will always be executed at the root of Nixpkgs.

An alternative is the `source-path` directive. It also specifies the path to the sourced script, but when specified with a relative path, it is considered relative to the `basedir` of the current directory.

Here is the documentation of ShellCheck directives:
https://www.shellcheck.net/wiki/Directive
