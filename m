From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Sun, 24 Dec 2023 17:19:05 +0000
Message-ID: <276408.rc1435858981@nixpkgs.nixlore.dev>
In-Reply-To: <276408.r1795608992@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.r1795608992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1435858981
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/extra-modules.sh b/pkgs/development/libraries/gstreamer/good/extra-modules.sh
> @@ -0,0 +1,8 @@
> +addGIOModulesLibPath () {
> +    if [[ -d "$1/lib/gio/modules" && "$1" == *glib-networking* ]]
> +    then
> +        export GIO_EXTRA_MODULES="${GIO_EXTRA_MODULES-}${GIO_EXTRA_MODULES:+:}$1/lib/gio/modules"

```suggestion
        addToSearchPath GIO_EXTRA_MODULES "$1/lib/gio/modules"
```

There's a helper function in stdenv to do this

I do almost wonder if this setup hook should be on `glib` or `glib-networking` too 🤔
