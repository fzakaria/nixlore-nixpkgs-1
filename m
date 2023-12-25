From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Mon, 25 Dec 2023 20:54:55 +0000
Message-ID: <276408.rc1436152487@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1435858981@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1435858981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1436152487
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/extra-modules.sh b/pkgs/development/libraries/gstreamer/good/extra-modules.sh
> @@ -0,0 +1,8 @@
> +addGIOModulesLibPath () {
> +    if [[ -d "$1/lib/gio/modules" && "$1" == *glib-networking* ]]
> +    then
> +        export GIO_EXTRA_MODULES="${GIO_EXTRA_MODULES-}${GIO_EXTRA_MODULES:+:}$1/lib/gio/modules"

`glib-networking` is just one package providing a gio module so it does not feel right. `glib` is a better fit. But we could make a separate setup hook if we want to make it opt-in for module providers,  and propagate it from `glib-networking`.
