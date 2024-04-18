From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 18 Apr 2024 01:45:21 +0000
Message-ID: <301416.rc1569783763@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1568909465@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1568909465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1569783763
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda-library-samples/extension.nix b/pkgs/development/cuda-modules/cuda-library-samples/extension.nix
> @@ -1,5 +1,12 @@
> -{ hostPlatform, lib }:
> +{
> +  lib,
> +  # NOTE: We would use backendStdenv to get the hostPlatform, but it's not available in the callPackage context
> +  # we're using to call this file.

Similar to https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1558439590 -- in short, it's not called by `cudaPackages.callPackage`, but rather `pkgs.callPackage` to avoid infinite recursion errors.
