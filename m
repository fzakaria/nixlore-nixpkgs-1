From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Sat, 30 Nov 2024 13:45:37 +0000
Message-ID: <354755.rc1864258784@nixpkgs.nixlore.dev>
In-Reply-To: <354755.patch.09519744f1ba@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev> <354755.patch.09519744f1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#discussion_r1864258784
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
> @@ -10,50 +13,99 @@
> [...]
> +  clang-tools = stdenv.mkDerivation {
> +    # clang-unwrapped extracts headers outside the main derivation, into
> +    # clang-unwrapped.lib - this is at odds with clangd's header auto-detection
> +    # logic, which assumes it'll have them at <prefix>/lib.
> +    #
> +    # For simplicity, instead of working around this with the `CPATH` and
> +    # `CPLUS_INCLUDE_PATH` envs, let's just reconstruct the directory structure
> +    # expected by clangd - this avoids extra logic within the wrapper script.

Unless I'm misunderstanding, this comment is outright misleading. It suggests the `CPATH` / `CPLUS_INCLUDE_PATH` workaround is a viable solution and the reconstruction of the directory structure is just out of simplicity, while the reality is the `CPATH` / `CPLUS_INCLUDE_PATH` break as many things as they fix and are not a suitable solution at all.
