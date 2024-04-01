From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.1.29 -> 0.1.30
Date: Mon, 01 Apr 2024 22:04:09 +0000
Message-ID: <300567.rc1546899963@nixpkgs.nixlore.dev>
In-Reply-To: <300567.rc1546072691@nixpkgs.nixlore.dev>
References: <300567@nixpkgs.nixlore.dev> <300567.rc1546072691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300567#discussion_r1546899963
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -133,31 +133,24 @@ goBuild ((lib.optionalAttrs enableRocm {
> [...]
>    patches = [
> -    # remove uses of `git` in the `go generate` script
> +    # disable uses of `git` in the `go generate` script, since nix removes the git directory
>      # instead use `patch` where necessary
>      ./remove-git.patch
> -    # replace a hardcoded use of `g++` with `$CXX`
> -    ./replace-gcc.patch
> +    ./cmake-include.patch

I've realized that if I changed where `disable-git.patch` inserts the `return`, `cmake-include.patch` can be removed entirely.

`disable-git.patch` will probably be necessary for as long as ollama's build script (`go generate ./...`) is used, as opposed to using a completely custom build process in nix.

Everything using `preparePatch` should just be kept in sync with the contents of `ollama/llm/patches/`, to replicate the behavior disabled by `disable-git.patch`, but without relying on `git`.

Thank you for your thorough feedback, I do appreciate it! I'm not sure if my changes were sufficient, so any further suggestions are also helpful.
