From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Sat, 13 Jul 2024 03:45:55 +0000
Message-ID: <325630.rc1676724049@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1675561286@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1675561286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1676724049
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      "-DOTB_BUILD_SAR=ON"
> +      "-DOTB_BUILD_Segmentation=ON"
> +      "-DOTB_BUILD_StereoProcessing=ON"
> +      "-DBUILD_TESTING=OFF"
> +    ];
> +
> +
> +    propagatedBuildInputs = [

Thanks @SuperSandro2000.

As OTB allows to build (remote) modules (officially not part of) on top of it, so we propagate the inputs to able to build remote modules based on OTB via nix as well. As I wasn't sure if all are needed so I tried to follow similar to ITK [c.f](https://github.com/NixOS/nixpkgs/blob/a046c1202e11b62cbede5385ba64908feb7bfac4/pkgs/development/libraries/itk/generic.nix#L95)

Example of remote modules for OTB: 
- https://github.com/remicres/otbtf
- https://github.com/remicres/otb-prefetch
- https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/tree/develop/Modules/Remote?ref_type=heads
