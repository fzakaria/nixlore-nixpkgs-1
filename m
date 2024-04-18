From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 18 Apr 2024 16:20:00 +0000
Message-ID: <301416.rc1571048123@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1571039109@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1571039109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1571048123
X-GitHub-Login: ConnorBaker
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

Sure, I'll change those. And good catch on the typo!

See https://github.com/NixOS/nixpkgs/pull/45717 and https://github.com/NixOS/nixpkgs/issues/27069 for the motivation behind these changes.
