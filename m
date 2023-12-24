From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Sun, 24 Dec 2023 19:00:28 +0000
Message-ID: <276408.rc1435868517@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1435858981@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1435858981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1435868517
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/extra-modules.sh b/pkgs/development/libraries/gstreamer/good/extra-modules.sh
> @@ -0,0 +1,8 @@
> +addGIOModulesLibPath () {
> +    if [[ -d "$1/lib/gio/modules" && "$1" == *glib-networking* ]]
> +    then
> +        export GIO_EXTRA_MODULES="${GIO_EXTRA_MODULES-}${GIO_EXTRA_MODULES:+:}$1/lib/gio/modules"

thanks. `addToSearchPath` is perfect.

[glib/setup-hook.sh](https://github.com/NixOS/nixpkgs/blob/79fee6027b432958825b0bb83a1538314327a8a6/pkgs/development/libraries/glib/setup-hook.sh) does seem like a better fit. getting libsoup to have glib-networking in it's propgatedBuildInputs would be nice too.

even with the GIO_EXTRA_MODULES in the setup-hook there are cases when it and the GST_PLUGIN_SYSTEM_PATH_1_0 are not set and since the gstreamer binaries are not wrapped gst-play-1.0 and friends will not work. for example, when using a `buildEnv` or perhaps when added to a profile. I may have struggled with this a little bit.
