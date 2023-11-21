From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add libglvnd to rpath
Date: Tue, 21 Nov 2023 18:17:31 +0000
Message-ID: <268715.rc1400991233@nixpkgs.nixlore.dev>
In-Reply-To: <268715.rc1399641966@nixpkgs.nixlore.dev>
References: <268715@nixpkgs.nixlore.dev> <268715.rc1399641966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268715#discussion_r1400991233
X-GitHub-Login: lilyinstarlight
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

> I guess some dynamic loader somewhere inside `electron` itself doesn't respect symlinks when searching the runpath for `libEGL.so.1`?

It definitely used to before the last staging cycle and afaik nothing changed on the chromium side for this

I did some stracing at the time when it was in staging, but could not come up with a reason why the relevant `dlopen` wasn't even _trying_ the relevant paths anymore (even though other `dlopen` calls did!), and I'm actually a bit stunned that replacing `libGL` with `libglvnd` in the rpath fixed it (especially given adding `${libGL}/lib` to the `LD_LIBRARY_PATH` also worked around the issue just fine)
