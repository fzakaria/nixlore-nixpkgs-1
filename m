From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Wed, 18 Dec 2024 14:33:06 +0000
Message-ID: <354755.rc1890339746@nixpkgs.nixlore.dev>
In-Reply-To: <354755.patch.f9c27d12ca47@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev> <354755.patch.f9c27d12ca47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#discussion_r1890339746
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -2,26 +2,43 @@
> [...]
> +
> +for arg in "$@"; do
> +  if [[ "${arg}" == \-\-query\-driver* ]]; then
> +    extendcpath=false
> +  fi
> +done
> +
> +if [ "$extendcpath" = true ]; then

[nit] `[ -n "$extendcpath" ]`, with possible values for extendcpath being either the empty string or 1, would be more idiomatic for shell.
