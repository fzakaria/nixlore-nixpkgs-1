From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye: 0.24.0 -> 0.27.0
Date: Tue, 27 Feb 2024 00:30:59 +0000
Message-ID: <290205.rc1503479976@nixpkgs.nixlore.dev>
In-Reply-To: <290205.rc1496696982@nixpkgs.nixlore.dev>
References: <290205@nixpkgs.nixlore.dev> <290205.rc1496696982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290205#discussion_r1503479976
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
> @@ -53,6 +53,11 @@ rustPlatform.buildRustPackage rec {
>  
>    checkFlags = [
>      "--skip=utils::test_is_inside_git_work_tree"
> +
> +    # The following require internet access to fetch a python binary
> +    "--skip=test_lint_and_format"
> +    "--skip=test_add_and_sync"
> +    "--skip=test_empty_sync"

Can we use `Custom Local Toolchains` for tests?
https://rye-up.com/guide/toolchains/#registering-toolchains
