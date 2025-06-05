From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcCross: Remove!
Date: Thu, 05 Jun 2025 20:50:20 +0000
Message-ID: <414321.rc2130321814@nixpkgs.nixlore.dev>
In-Reply-To: <414321.patch.5c1955ff1404@nixpkgs.nixlore.dev>
References: <414321@nixpkgs.nixlore.dev> <414321.patch.5c1955ff1404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414321#discussion_r2130321814
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8168,96 +8180,85 @@ with pkgs;
> [...]
> -    else if name == "relibc" then
> -      targetPackages.relibc or relibc
> -    else if name == "llvm" then
> -      targetPackages.llvmPackages_20.libc or llvmPackages_20.libc
> +  libc =
> +    if stdenv.hostPlatform == stdenv.buildPlatform then
> +      # TODO get rid of this branch after the native boostrap is reworked
> +      stdenv.cc.libc

I feel like this could cause an infinite recursion in the future. Also, it's probably better to just do what the #409851 PR does.
