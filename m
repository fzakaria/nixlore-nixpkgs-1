From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Sun, 19 May 2024 18:57:39 +0000
Message-ID: <312811.rc1606085547@nixpkgs.nixlore.dev>
In-Reply-To: <312811.rc1606052969@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev> <312811.rc1606052969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#discussion_r1606085547
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
> @@ -45,13 +45,22 @@ let
>        "OUTPUTDIR=." # src/libXNVCtrl
>      ];
>  
> +    patches = [
> +      # Patch the Makefile to also produce a shared library.
> +      (if (lib.versions.major nvidia_x11.settingsVersion) == "470" then ./libxnvctrl-build-shared-470.patch
> +      else if (lib.versions.major nvidia_x11.settingsVersion) == "390" then ./libxnvctrl-build-shared-390.patch
> +      else if (lib.versions.major nvidia_x11.settingsVersion) == "340" then ./libxnvctrl-build-shared-340.patch

Fixed.
