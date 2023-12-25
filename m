From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Mon, 25 Dec 2023 21:58:57 +0000
Message-ID: <276408.rc1436158069@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1436153208@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1436153208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1436158069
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

I misread your question the first time around...
> IIUC, the purpose of this is to make it work in nix-shell?

yes.

> I think we might want to unify this with `wrapGAppsHook` so that we do not need to do the [wrapper hack](https://discourse.nixos.org/t/python-qt-woes/11808/2) for other variables.

I don't understand this. today `nix-shell` and `nix develop` will have the required environment variables GST_PLUGIN_SYSTEM_PATH_1_0 so things like gst-play-1.0 work. however, `nix shell` will not but `gst-play-`1.0` is already broken as it will fail to find any plugins.

i'm experimenting with adding a buildEnv to gstreamer which wraps `gst-play-1.0` and the other binaries using the plugins specified in `paths`.  `nix shell` could work eg:
```
nix shell --impure --expr 'with import ./. {}; gst_all_1.buildEnv { paths = with gst_all_1; [ gst-plugins-good gst-plugins-base gst-libav gstreamer ]; }'
```

maybe that's what you mean by using `wrapGAppsHook`?
