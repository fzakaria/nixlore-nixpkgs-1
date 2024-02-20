From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye: 0.24.0 -> 0.27.0
Date: Tue, 20 Feb 2024 23:58:39 +0000
Message-ID: <290205.rc1496696982@nixpkgs.nixlore.dev>
In-Reply-To: <290205.patch.0e84747efdbf@nixpkgs.nixlore.dev>
References: <290205@nixpkgs.nixlore.dev> <290205.patch.0e84747efdbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290205#discussion_r1496696982
X-GitHub-Login: SomeoneSerge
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

I'm not familiar with `rye` so I've no idea if it's OK to disable those. These tests look like integration tests. I presume they only test the network by accident, and their intent must be to test some real/useful functionality.

Looking into this a bit deeper, I think we need to contact upstream and propose that they implement some kind of a dependency injection system that would allow a user to (optionally) disable the downloads and redirect them to use a system path instead. E.g. rye maybe could test for an environment variable like `RYE_USE_SYSTEM_PYTHON` being set and interpret its value as a path to the python binary to return instead of the downloaded artifact.

Then we could go whichever way: we could parse their 400-lines `download-urls.inc` (I forget the name) and extract the URLs of their prebuilt binaries (if we trust whoever indygreg on github is) in a FOD and use them during the tests, or we could even inject our own source-built python.
