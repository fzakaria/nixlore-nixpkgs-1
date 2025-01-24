From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 05:25:38 +0000
Message-ID: <365057.rc1928104589@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1927975351@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1927975351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1928104589
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
> @@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
>        {
>          NIX_LDFLAGS = "--undefined-version";
>        }
> -    // lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
> +    // lib.optionalAttrs (stdenv.cc.isClang && !stdenv.hostPlatform.isDarwin) {

#330003, maybe it was fixed after a bump?
