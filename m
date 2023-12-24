From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Sun, 24 Dec 2023 16:37:10 +0000
Message-ID: <276408.rc1435854463@nixpkgs.nixlore.dev>
In-Reply-To: <276408@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1435854463
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/extra-modules.sh b/pkgs/development/libraries/gstreamer/good/extra-modules.sh
> @@ -0,0 +1,8 @@
> +addGIOModulesLibPath () {
> +    if [[ -d "$1/lib/gio/modules" && "$1" == *glib-networking* ]]

```suggestion
    if [[ -d "$1/lib/gio/modules" && -n "$(ls -A "$1/lib/gio/modules")" ]]
```
should be more like [find_gio_modules](https://github.com/NixOS/nixpkgs/blob/ffa859d8048388564984368f5f88b84e34fe178b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L4) and could also remove duplicates.

this is my first time making a setup hook and is basically a copy of [gstreamer/core/setup-hook.sh](https://github.com/NixOS/nixpkgs/blob/ffa859d8048388564984368f5f88b84e34fe178b/pkgs/development/libraries/gstreamer/core/setup-hook.sh)
