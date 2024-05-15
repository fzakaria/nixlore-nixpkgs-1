From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: replace propagated ps input with abspath patch
Date: Wed, 15 May 2024 17:36:28 +0000
Message-ID: <311763.rc1602018588@nixpkgs.nixlore.dev>
In-Reply-To: <311763.rc1601504616@nixpkgs.nixlore.dev>
References: <311763@nixpkgs.nixlore.dev> <311763.rc1601504616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311763#discussion_r1602018588
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional stdenv.isDarwin CoreServices
>    ++ lib.optional (stdenv.isDarwin && !isMinimalBuild) SystemConfiguration;
>  
> -  propagatedBuildInputs = lib.optional stdenv.isDarwin ps;
> +  propagatedBuildInputs = lib.optional (stdenv.isDarwin || stdenv.isFreeBSD) ps;

Looks to be both. However, the place it's used is extremely well isolated and unlikely to change (it's a vendored lib), so we can assuredly just patch it to use an absolute path. This can remove the propagation on Darwin as well.

I suspect ps is part of stdenv on linux so it is not needed there, so I will make the patch only apply to Darwin | FreeBSD in order to minimize rebuilds.
