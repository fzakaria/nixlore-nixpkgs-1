From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcCross: Remove!
Date: Fri, 06 Jun 2025 04:33:23 +0000
Message-ID: <414321.rc2131477946@nixpkgs.nixlore.dev>
In-Reply-To: <414321.rc2130321814@nixpkgs.nixlore.dev>
References: <414321@nixpkgs.nixlore.dev> <414321.rc2130321814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414321#discussion_r2131477946
X-GitHub-Login: Ericson2314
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

I would get rid of it next. My idea is simply for the bootstrap stages to override `libc` at the top level. Should be easy enough.
