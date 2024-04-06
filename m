From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: avoid duplicating compiler args
Date: Sat, 06 Apr 2024 15:24:24 +0000
Message-ID: <301634.rc1554628175@nixpkgs.nixlore.dev>
In-Reply-To: <301634.rc1552540831@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev> <301634.rc1552540831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634#discussion_r1554628175
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vala/setup-hook.sh b/pkgs/development/compilers/vala/setup-hook.sh
> @@ -11,7 +11,9 @@ disable_incompabile_pointer_conversion_warning() {
>      # Work around incompatible function pointer conversion errors with clang 16
>      # by setting ``-Wno-incompatible-function-pointer-types` in an env hook.
>      # See https://gitlab.gnome.org/GNOME/vala/-/issues/1413.
> -    NIX_CFLAGS_COMPILE+=" -Wno-incompatible-function-pointer-types"
> +    if echo "${NIX_CFLAGS_COMPILE}" | grep -q -F -w -v -- "-Wno-incompatible-function-pointer-types"; then
> +        NIX_CFLAGS_COMPILE+=" -Wno-incompatible-function-pointer-types"
> +    fi

We could also save the `grep` with
```suggestion
    if [[ ! "${NIX_CFLAGS_COMPILE}" =~ "-Wno-incompatible-function-pointer-types" ]]; then
        NIX_CFLAGS_COMPILE+=" -Wno-incompatible-function-pointer-types"
    fi
```
or similar.
