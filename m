From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Wed, 27 Dec 2023 17:37:28 +0000
Message-ID: <276408.rc1437172566@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1436153208@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1436153208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1437172566
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/setup-hook.sh b/pkgs/development/libraries/glib/setup-hook.sh
> @@ -1,3 +1,10 @@
> +glibAddGioExtraModules() {
> +    if [ -d "$1/lib/gio/modules" ] && [ -n "$(ls -A "$1/lib/gio/modules")" ] ; then
> +        addToSearchPath GIO_EXTRA_MODULES "$1/lib/gio/modules"
> +    fi
> +}
> +addEnvHooks "$hostOffset" glibAddGioExtraModules

anyway, i did not modify [wrap-gapps-hook.sh](https://github.com/NixOS/nixpkgs/blob/d2a5f168590d7c5b3c4aa219a12a269ad7d703a9/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh) to use the `GIO_EXTRA_MODULES` out of the environment when setting up the wrapper args just because I am not sure if exporting `GIO_EXTRA_MODULES` is a good thing to do in the builder.

exporting GIO_EXTRA_MODULES in the builder means that any program that uses glib in the builder after the env var is exported will load the modules, which seems undesirable.

if that seems like a non-issue then yes, i will update wrap-gapps-hook.sh to remove the duplicated code.
