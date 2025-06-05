From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcCross: Remove!
Date: Thu, 05 Jun 2025 20:15:14 +0000
Message-ID: <414321.rc2130186483@nixpkgs.nixlore.dev>
In-Reply-To: <414321.rc2130110796@nixpkgs.nixlore.dev>
References: <414321@nixpkgs.nixlore.dev> <414321.rc2130110796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414321#discussion_r2130186483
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

Ok, I would prefer we do it in this PR if at all possible. Otherwise, we could do it when we connect all the choosers together.
