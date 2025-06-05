From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcCross: Remove!
Date: Thu, 05 Jun 2025 19:55:46 +0000
Message-ID: <414321.rc2130110796@nixpkgs.nixlore.dev>
In-Reply-To: <414321.patch.5c1955ff1404@nixpkgs.nixlore.dev>
References: <414321@nixpkgs.nixlore.dev> <414321.patch.5c1955ff1404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414321#discussion_r2130110796
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8183,73 +8183,88 @@ with pkgs;
> [...]
>    libcCross =
>      if stdenv.targetPlatform == stdenv.buildPlatform then
>        null
>      else
> -      libcCrossChooser stdenv.targetPlatform.libc;
> +      libcChooser stdenv.targetPlatform targetPackages
> +        # Someday this expression below will be used to define `libc =`,
> +        # and we will get rid of these `*Cross*` attributes.

What's preventing us from doing this now?
