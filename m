From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Thu, 24 Apr 2025 11:06:51 +0000
Message-ID: <400649.rc2058130284@nixpkgs.nixlore.dev>
In-Reply-To: <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev> <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#discussion_r2058130284
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
> @@ -25,10 +25,12 @@ assertExecutable() {
> [...]
> -# --add-flags    ARGS    : prepend ARGS to the invocation of the executable
> +# --add-flags    ARGS    : prepend ARGS to the invocation of the executable, *to be split on whitespace*
>  #                          (that is, *before* any arguments passed on the command line)
> -# --append-flags ARGS    : append ARGS to the invocation of the executable
> +# --append-flags ARGS    : append ARGS to the invocation of the executable, *to be split on whitespace*
>  #                          (that is, *after* any arguments passed on the command line)
> +# --add-flag    ARG      : prepend ARG to the invocation of the executable, escaped as a single argument
> +# --append-flag ARG      : append ARG to the invocation of the executable, escaped as a single argument

"Escaped" is no longer accurate and was an implementation detail anyway.

```suggestion
# --add-flag    ARG      : prepend the single argument ARG to the invocation of the executable
# --append-flag ARG      : append the single argument ARG to the invocation of the executable
```

Also, these flags should be listed first as they are simpler than their plural counterparts.
