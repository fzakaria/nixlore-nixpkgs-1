From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcCross: Remove!
Date: Fri, 06 Jun 2025 16:04:38 +0000
Message-ID: <414321.rc2132466566@nixpkgs.nixlore.dev>
In-Reply-To: <414321.rc2132395821@nixpkgs.nixlore.dev>
References: <414321@nixpkgs.nixlore.dev> <414321.rc2132395821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414321#discussion_r2132466566
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -38,7 +38,7 @@
>    enablePlugin ? (lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform), # Whether to support user-supplied plug-ins
>    name ? "gcc",
>    libcCross ? null,
> -  threadsCross ? null, # for MinGW
> +  threadsCross ? { }, # for MinGW

I didn't change all the old GCC usages, this is only called by `all.nix` and I fixed up the arguments there.
