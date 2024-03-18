From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable a whole bunch of stuff
Date: Mon, 18 Mar 2024 18:02:56 +0000
Message-ID: <296867.rc1529022544@nixpkgs.nixlore.dev>
In-Reply-To: <296867.rc1529008269@nixpkgs.nixlore.dev>
References: <296867@nixpkgs.nixlore.dev> <296867.rc1529008269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296867#discussion_r1529022544
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -345,8 +410,12 @@ let
> [...]
>      };
>  
> -    video = {
> +    video = let
> +      whenHasDevicePrivate = mkIf (!stdenv.isx86_32 && versionAtLeast version "5.1");
> +    in {
>        DRM_LEGACY = whenOlder "6.8" no;
> +      DRM_SIMPLEDRM = yes;

AFAIUI in the current upstream setup it will just fail to probe if FB_SIMPLE exists, and we want `CONFIG_SYSFB_SIMPLEFB` to actually make it be used by default. I'm not opposed to changing the default though, it's been long enough and fbdev is getting chopped up upstream anyway. @samueldr opinions?
