From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable a whole bunch of stuff
Date: Mon, 18 Mar 2024 17:51:17 +0000
Message-ID: <296867.rc1529008269@nixpkgs.nixlore.dev>
In-Reply-To: <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
References: <296867@nixpkgs.nixlore.dev> <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296867#discussion_r1529008269
X-GitHub-Login: alois31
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

There is some discussion in https://github.com/NixOS/nixpkgs/issues/155533, in particular it might conflict with `FB_SIMPLE` somehow?
