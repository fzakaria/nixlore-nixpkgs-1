From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Thu, 23 May 2024 17:26:26 +0000
Message-ID: <312811.rc1612069393@nixpkgs.nixlore.dev>
In-Reply-To: <312811.rc1611757337@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev> <312811.rc1611757337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#discussion_r1612069393
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
> @@ -43,6 +43,14 @@ let
>  
>      makeFlags = [
>        "OUTPUTDIR=." # src/libXNVCtrl
> +      "libXNVCtrl.a"
> +      "libXNVCtrl.so"

I tried `makeTargets` first, and it did not work.  I don't see any mention of this attribute in the [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-makeFlags).
