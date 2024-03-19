From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable a whole bunch of stuff
Date: Tue, 19 Mar 2024 11:34:07 +0000
Message-ID: <296867.rc1530193017@nixpkgs.nixlore.dev>
In-Reply-To: <296867.rc1529008269@nixpkgs.nixlore.dev>
References: <296867@nixpkgs.nixlore.dev> <296867.rc1529008269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296867#discussion_r1530193017
X-GitHub-Login: Ma27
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

Haven't re-read the thread now, but last time I failed to understand whether this will be an actual problem for certain hardware: https://github.com/NixOS/nixpkgs/issues/155533#issuecomment-1848598448.
