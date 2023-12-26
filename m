From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Tue, 26 Dec 2023 01:04:13 +0000
Message-ID: <276408.rc1436178297@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1436153208@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1436153208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1436178297
X-GitHub-Login: jtojnar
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

Right, I was talking about the current state, where most variables are not available in the shell but [some are](https://github.com/NixOS/nixpkgs/blob/d2a5f168590d7c5b3c4aa219a12a269ad7d703a9/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L30-L34). I was bringing it up since it might be worth considering doing the same for the rest of the variables.
