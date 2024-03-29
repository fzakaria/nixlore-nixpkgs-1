From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: fix ANGLE vulkan backend on NixOS
Date: Fri, 29 Mar 2024 22:36:36 +0000
Message-ID: <293063.rc1544925217@nixpkgs.nixlore.dev>
In-Reply-To: <293063.patch.bb145640a099@nixpkgs.nixlore.dev>
References: <293063@nixpkgs.nixlore.dev> <293063.patch.bb145640a099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293063#discussion_r1544925217
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -483,6 +483,12 @@ let
>        for chromiumBinary in "$libExecPath/$packageName" "$libExecPath/libGLESv2.so"; do
>          patchelf --set-rpath "${lib.makeLibraryPath [ libGL vulkan-loader pciutils ]}:$(patchelf --print-rpath "$chromiumBinary")" "$chromiumBinary"
>        done
> +
> +      # replace bundled vulkan-loader
> +      if [ -e $libExecPath/libvulkan.so.1 ]; then

Nit: quote shell variables.
