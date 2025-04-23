From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Wed, 23 Apr 2025 19:31:43 +0000
Message-ID: <400649.rc2056759605@nixpkgs.nixlore.dev>
In-Reply-To: <400649.rc2056701756@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev> <400649.rc2056701756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#discussion_r2056759605
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
> @@ -86,9 +88,10 @@ makeDocumentedCWrapper() {
>  # makeCWrapper EXECUTABLE ARGS
>  # ARGS: same as makeWrapper
>  makeCWrapper() {
> -    local argv0 inherit_argv0 n params cmd main flagsBefore flagsAfter flags executable length
> +    local argv0 inherit_argv0 n params cmd main flags executable length
>      local uses_prefix uses_suffix uses_assert uses_assert_success uses_stdio uses_asprintf
>      local resolve_path

It's a local variable, so it couldn't possibly matter elsewhere. Get rid of it.
