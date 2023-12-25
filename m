From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Mon, 25 Dec 2023 21:13:25 +0000
Message-ID: <276408.rc1436154162@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1436153208@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1436153208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1436154162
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

i am trying to prevent regressions of the binaries in  gst-plugins-base and gstreamer when using https streams from the nix-shell.

today, if you do:
```console
nix-shell -p gst_all_1.gst-plugins-good gst_all_1.gst-plugins-base gst_all_1.gstreamer gst_all_1.gst-plugins-bad
gst-play-1.0 https://ia803206.us.archive.org/9/items/odnt_20200806/02.%20Marlena%20Shaw%20-%20California%20Soul.mp3
```
that will work as it uses the Curl plugin from the bad plugin set.

but once i fix the loading of libsoup_3 it will fail as the libgstsoup.so plugin will be loaded from good but will fail to find glib-networking to handle the encrypted stream unless the GST_EXTRA_MODULES is set properly.
