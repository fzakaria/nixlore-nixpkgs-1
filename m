From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 19 Mar 2025 13:08:40 +0000
Message-ID: <362414.rc2003291325@nixpkgs.nixlore.dev>
In-Reply-To: <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev> <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#discussion_r2003291325
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,836 @@
> [...]
> +        echo "PATH=\$PATH:${defaultShellPath}" >> runfiles.bash.tmp
> +        cat tools/bash/runfiles/runfiles.bash >> runfiles.bash.tmp
> +        mv runfiles.bash.tmp tools/bash/runfiles/runfiles.bash
> +
> +        # reconstruct the now patched builtins_bzl.zip
> +        pushd src/main/java/com/google/devtools/build/lib/bazel/rules/builtins_bzl_zip &>/dev/null
> +          zip ../builtins_bzl.zip $(find builtins_bzl -type f) >/dev/null
> +          rm -rf builtins_bzl

This made me think that making a separate derivation for `builtins_bzl` would work and clarify this mega derivation.
