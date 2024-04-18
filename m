From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 18 Apr 2024 16:12:38 +0000
Message-ID: <301416.rc1571039109@nixpkgs.nixlore.dev>
In-Reply-To: <301416.patch.7a66dcf83f94@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.patch.7a66dcf83f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1571039109
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda-library-samples/extension.nix b/pkgs/development/cuda-modules/cuda-library-samples/extension.nix
> @@ -1,5 +1,12 @@
> -{ hostPlatform, lib }:
> +{
> +  lib,
> +  # NOTE: We would use backendStdenv to get the hostPlatform, but this file is called by pkgs.callPackage.
> +  # This is an exception situation where we can't use backendStdenv to get the hostPlatform.

After a bit more of thinking. I don't see any issue with taking `hostPlatform` from `stdenv` instead of `backendStdenv`. The mere purpose of the latter is to reconfigure the cc-wrapper.

Maybe this comment belongs in `cuda-packages.nix` where we import all the `extension.nix`-s. And then we don't have to repeat it all over the place either.

Also what is the original reason for the change? The reason we have to take `hostPlatform` from a stdenv, rather than from the scope

> an exception situation

A typo, also maybe "temporary" is better after all
