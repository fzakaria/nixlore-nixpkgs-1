From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Thu, 24 Apr 2025 11:07:57 +0000
Message-ID: <400649.rc2058131811@nixpkgs.nixlore.dev>
In-Reply-To: <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev> <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#discussion_r2058131811
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
> @@ -25,10 +25,12 @@ assertExecutable() {
>  #                          the environment
>  # --unset        VAR     : remove VAR from the environment
>  # --chdir        DIR     : change working directory (use instead of --run "cd DIR")
> -# --add-flags    ARGS    : prepend ARGS to the invocation of the executable
> +# --add-flags    ARGS    : prepend ARGS to the invocation of the executable, *to be split on whitespace*
>  #                          (that is, *before* any arguments passed on the command line)
> -# --append-flags ARGS    : append ARGS to the invocation of the executable
> +# --append-flags ARGS    : append ARGS to the invocation of the executable, *to be split on whitespace*

```suggestion
# --append-flags ARGS    : append the whitespace-separated list of arguments ARGS to the invocation of the executable
```
