From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Re-enable some tests
Date: Tue, 03 Sep 2024 21:49:11 +0000
Message-ID: <338070.rc1742734416@nixpkgs.nixlore.dev>
In-Reply-To: <338070.rc1741324804@nixpkgs.nixlore.dev>
References: <338070@nixpkgs.nixlore.dev> <338070.rc1741324804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338070#discussion_r1742734416
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -104,6 +104,9 @@ buildPythonApplication rec {
>      # Skip `test_ssh_bootstrap_with_different_launchers` when launcher is `zsh` since it causes:
>      # OSError: master_fd is in error condition
>      ./disable-test_ssh_bootstrap_with_different_launchers.patch
> +
> +    # Fix test failures due to using global zsh config in build env
> +    ./0001-Set-IN_NIX_SHELL-1-for-tests.patch

Side note: https://github.com/LnL7/nix-darwin/pull/1051 already merged, which should fix the build issue for unsandboxed (read: Darwin) environments. If carrying a patch is a hassle, we can as well ask users to pick up the `nix-darwin` fix instead. This will mostly address the immediate problem, with a caveat that a different module that pollutes `zshenv` in a similar fashion may again break the build for folks on Darwin. We may address this when it happens though.

Let me know if you'd like to drop the patch and just assume `nix-darwin` users pull the fix.
