From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add libglvnd to rpath
Date: Mon, 20 Nov 2023 19:41:09 +0000
Message-ID: <268715.rc1399666804@nixpkgs.nixlore.dev>
In-Reply-To: <268715.rc1399641966@nixpkgs.nixlore.dev>
References: <268715@nixpkgs.nixlore.dev> <268715.rc1399641966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268715#discussion_r1399666804
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -479,7 +480,7 @@ let
>        # libpci (from pciutils) is needed by dlopen in angle/src/gpu_info_util/SystemInfo_libpci.cpp
>        chromiumBinary="$libExecPath/$packageName"
>        origRpath="$(patchelf --print-rpath "$chromiumBinary")"
> -      patchelf --set-rpath "${lib.makeLibraryPath [ libGL vulkan-loader pciutils ]}:$origRpath" "$chromiumBinary"
> +      patchelf --set-rpath "${lib.makeLibraryPath [ libGL libglvnd vulkan-loader pciutils ]}:$origRpath" "$chromiumBinary"

Yes, `libGL/lib` actually is just a symlink to `libglvnd/lib`. I really don't know why but this single change fixes electron-apps in Wayland for me.
Without this change, `electron` contains just `libGL` in its runpath and then the Wayland backend fails to find and load `libEGL.so.1`. Adding `libglvnd` (which is the exact same path `libGL` links to) to the runpath somehow fixes the issue and I have no idea why.
I guess some dynamic loader somewhere inside `electron` itself doesn't respect symlinks when searching the runpath for `libEGL.so.1`?
