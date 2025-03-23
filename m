From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: fix build for unstable branch
Date: Sun, 23 Mar 2025 06:32:42 +0000
Message-ID: <383071.rc2009026088@nixpkgs.nixlore.dev>
In-Reply-To: <383071.rc1989655131@nixpkgs.nixlore.dev>
References: <383071@nixpkgs.nixlore.dev> <383071.rc1989655131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383071#discussion_r2009026088
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -18,39 +23,190 @@
> [...]
> +      })
> +    ];
> +
> +    cmakeFlags = oldArgs.cmakeFlags or [ ] ++ [
> +      (lib.cmakeBool "ITK_USE_SYSTEM_EIGEN" true)
> +
> +      # turn off all the itk modules from nixpkgs
> +      (lib.cmakeBool "ITK_USE_SYSTEM_GDCM" false)

Thanks @SomeoneSerge !

As far as I had tested the `eigen` was only required and all other modules from nix ITK packages seems to be not required.
