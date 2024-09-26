From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Thu, 26 Sep 2024 03:55:48 +0000
Message-ID: <331011.rc1776319830@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1774769499@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1774769499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1776319830
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/arocc/package.nix b/pkgs/development/compilers/arocc/package.nix
> @@ -21,7 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru = {
>      inherit zig;
>      isArocc = true;
> -    wrapped = wrapCCWith { cc = finalAttrs.finalPackage; };
> +    wrapped = wrapCCWith {
> +      cc = finalAttrs.finalPackage;
> +      inherit (finalAttrs.passthru.zig.passthru.stdenv.cc) bintools;
> +    };

Turns out things are just fine without it, idk what wasn't working without it lol.
