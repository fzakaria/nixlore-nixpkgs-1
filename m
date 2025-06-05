From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcCross: Remove!
Date: Thu, 05 Jun 2025 20:51:36 +0000
Message-ID: <414321.rc2130325690@nixpkgs.nixlore.dev>
In-Reply-To: <414321.patch.5c1955ff1404@nixpkgs.nixlore.dev>
References: <414321@nixpkgs.nixlore.dev> <414321.patch.5c1955ff1404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414321#discussion_r2130325690
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8168,96 +8180,85 @@ with pkgs;
> [...]
> -      null
> -    else
> -      libcCrossChooser stdenv.targetPlatform.libc;
> +      let
> +        inherit (stdenv.hostPlatform) libc;
> +        # libc is hackily often used from the previous stage. This `or`
> +        # hack fixes the hack, *sigh*.
> +      in

Why not `libcChooser` like before? There could be a use case for doing `libcChooser` on a new elaborated platform and build up a special stdenv like what #410056 does.
