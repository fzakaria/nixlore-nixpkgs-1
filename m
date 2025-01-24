From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 02:16:03 +0000
Message-ID: <365057.rc1927993025@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927993025
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -233,8 +236,9 @@ let
>        # Bootstrap a cross stdenv using the Aro C compiler.
>        # This is currently not possible when compiling natively,
>        # so we don't need to check hostPlatform != buildPlatform.
> -      crossSystem = stdenv.hostPlatform // {
> -        useArocc = true;
> +      crossSystem = (cleanToolchain stdenv.hostPlatform) // {
> +        toolchain = "llvm";
> +        cc = "arocc";

Should be reverted for now.
