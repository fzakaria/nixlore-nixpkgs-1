From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 19 Mar 2025 13:00:49 +0000
Message-ID: <362414.rc2003274711@nixpkgs.nixlore.dev>
In-Reply-To: <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev> <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#discussion_r2003274711
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,836 @@
> [...]
> +        # https://github.com/NixOS/nixpkgs/pull/41589
> +        export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -isystem ${lib.getDev libcxx}/include/c++/v1"
> +        # for CLang 16 compatibility in external/upb dependency
> +        export NIX_CFLAGS_COMPILE+=" -Wno-gnu-offsetof-extensions"
> +
> +        # This variable is used by bazel to propagate env vars for homebrew,
> +        # which is exactly what we need too.
> +        export HOMEBREW_RUBY_PATH="foo"

This looks strange. What is this really doing? Why `foo`?
