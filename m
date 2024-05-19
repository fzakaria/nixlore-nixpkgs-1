From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Sun, 19 May 2024 15:18:09 +0000
Message-ID: <312811.rc1606052969@nixpkgs.nixlore.dev>
In-Reply-To: <312811.patch.e8c66dc41dd9@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev> <312811.patch.e8c66dc41dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#discussion_r1606052969
X-GitHub-Login: ConnorBaker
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

Function application has a higher precedence than equality so there's no need for parenthesis around the calls to `lib.versions.major`.
