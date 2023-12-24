From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Sun, 24 Dec 2023 20:58:04 +0000
Message-ID: <276408.rc1435878670@nixpkgs.nixlore.dev>
In-Reply-To: <276408@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1435878670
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

```suggestion
addEnvHooks "$targetOffset" glibAddGioExtraModules
```
does this need to be `$targetOffset` like the one below?
