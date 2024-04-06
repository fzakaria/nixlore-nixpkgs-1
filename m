From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: avoid duplicating compiler args
Date: Sat, 06 Apr 2024 02:10:26 +0000
Message-ID: <301634.rc1554486391@nixpkgs.nixlore.dev>
In-Reply-To: <301634.rc1552540831@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev> <301634.rc1552540831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634#discussion_r1554486391
X-GitHub-Login: r-vdp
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

Hmm, this doesn't work well if the flag itself contains spaces though, like ` -isystem <dir>`.
We can get the flag with spaces correctly as a function argument, but then we cannot simply split the existing assembled string on spaces since that will never match.

Like, how would we detect that `-foo -bar baz -qux` contains `-bar baz`?

We lose this info when we concatenate everything together in a flat string.
A generalisation of the grep invocation is a lot simpler to get right in this case.

Is it worth trying to do this in pure bash then?
