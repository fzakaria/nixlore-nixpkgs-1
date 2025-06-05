From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcCross: Remove!
Date: Thu, 05 Jun 2025 20:10:42 +0000
Message-ID: <414321.rc2130169655@nixpkgs.nixlore.dev>
In-Reply-To: <414321.rc2130110796@nixpkgs.nixlore.dev>
References: <414321@nixpkgs.nixlore.dev> <414321.rc2130110796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414321#discussion_r2130169655
X-GitHub-Login: Ericson2314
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

I am trying that next :)
