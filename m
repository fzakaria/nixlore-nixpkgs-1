From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Wed, 17 Apr 2024 14:06:40 +0000
Message-ID: <301416.rc1568909465@nixpkgs.nixlore.dev>
In-Reply-To: <301416.patch.7a66dcf83f94@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.patch.7a66dcf83f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1568909465
X-GitHub-Login: SomeoneSerge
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

I brought this up before but lost the thread: this comment doesn't sound right; this is called from `cudaPackages.callPackage` and surely `hasAttr "backendStdenv" cudaPackages`
