From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: avoid duplicating compiler args
Date: Fri, 12 Jul 2024 17:01:06 +0000
Message-ID: <301634.rc1676206972@nixpkgs.nixlore.dev>
In-Reply-To: <301634.patch.29888723ba52@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev> <301634.patch.29888723ba52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634#discussion_r1676206972
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vala/setup-hook.sh b/pkgs/development/compilers/vala/setup-hook.sh
> @@ -11,7 +11,7 @@ disable_incompabile_pointer_conversion_warning() {
>      # Work around incompatible function pointer conversion errors with clang 16
>      # by setting ``-Wno-incompatible-function-pointer-types` in an env hook.
>      # See https://gitlab.gnome.org/GNOME/vala/-/issues/1413.
> -    NIX_CFLAGS_COMPILE+=" -Wno-incompatible-function-pointer-types"
> +    addFlagTo NIX_CFLAGS_COMPILE "-Wno-incompatible-function-pointer-types"

```suggestion
    addFlagTo NIX_CFLAGS_COMPILE -Wno-incompatible-function-pointer-types
```
