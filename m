From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: handle $sourceRoot that starts with dash
Date: Tue, 02 Jul 2024 21:34:31 +0000
Message-ID: <317106.rc1663195352@nixpkgs.nixlore.dev>
In-Reply-To: <317106.rc1662644727@nixpkgs.nixlore.dev>
References: <317106@nixpkgs.nixlore.dev> <317106.rc1662644727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317106#discussion_r1663195352
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -217,7 +217,11 @@ with pkgs;
> [...]
>        postUnpackHooks+=(_ensureNewerSources)
>        _ensureNewerSources() {
> -        '${findutils}/bin/find' "$sourceRoot" \
> +        local r=$sourceRoot
> +        # Avoid passing option-looking directory to find. The example is diffoscope-269:
> +        #   https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/378
> +        [[ $r == -* ]] && r="./$r"
> +        '${findutils}/bin/find' "$r" \

I did not change the `find` source location in this patch. But looking at https://pubs.opengroup.org/onlinepubs/9699919799/utilities/find.html `POSIX` does not document `-newermt` option. Thus something needs to make sure it's `GNU findutils`.  The hook seems to apply to handle only `.zip` files, thus maybe it's not that important WRT closure size and extra dependencies.

Yes, today `findutils` is currently pulled into `stdenv` via `pkgs/stdenv/generic/common-path.nix`. I'm not sure if `stdenv` is guaranteed to have `GNU find` implementation (or any `find` implementation) in future.
