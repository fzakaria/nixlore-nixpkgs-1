From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: fix ANGLE vulkan backend on NixOS
Date: Thu, 04 Apr 2024 06:09:05 +0000
Message-ID: <293063.rc1550981572@nixpkgs.nixlore.dev>
In-Reply-To: <293063.rc1550722790@nixpkgs.nixlore.dev>
References: <293063@nixpkgs.nixlore.dev> <293063.rc1550722790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293063#discussion_r1550981572
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -479,6 +479,12 @@ let
>        for chromiumBinary in "$libExecPath/$packageName" "$libExecPath/libGLESv2.so"; do
>          patchelf --set-rpath "${lib.makeLibraryPath [ libGL vulkan-loader pciutils ]}:$(patchelf --print-rpath "$chromiumBinary")" "$chromiumBinary"
>        done
> +
> +      # replace bundled vulkan-loader
> +      if [ -e "$libExecPath/libvulkan.so.1" ]; then

I am probably being overly cautious, it is fine to remove the check.
