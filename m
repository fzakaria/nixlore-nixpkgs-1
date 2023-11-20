From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add libglvnd to rpath
Date: Mon, 20 Nov 2023 19:20:21 +0000
Message-ID: <268715.rc1399641966@nixpkgs.nixlore.dev>
In-Reply-To: <268715.patch.c475ac324887@nixpkgs.nixlore.dev>
References: <268715@nixpkgs.nixlore.dev> <268715.patch.c475ac324887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268715#discussion_r1399641966
X-GitHub-Login: NickCao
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

Isn't libGL already libglvnd on linux?
