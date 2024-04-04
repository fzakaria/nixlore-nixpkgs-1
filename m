From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: fix ANGLE vulkan backend on NixOS
Date: Thu, 04 Apr 2024 01:20:19 +0000
Message-ID: <293063.rc1550722790@nixpkgs.nixlore.dev>
In-Reply-To: <293063.patch.bb145640a099@nixpkgs.nixlore.dev>
References: <293063@nixpkgs.nixlore.dev> <293063.patch.bb145640a099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293063#discussion_r1550722790
X-GitHub-Login: emilylange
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

Is there a reason why you check whether this file exists before applying your fix?

If this file ever changes, we won't be able to catch it just from the build.
And if there are e.g. electron-source versions where this file is missing, we should probably use version conditionals instead.

```suggestion
```
