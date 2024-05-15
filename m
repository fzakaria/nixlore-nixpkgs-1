From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: replace propagated ps input with abspath patch
Date: Wed, 15 May 2024 12:01:34 +0000
Message-ID: <311763.rc1601508097@nixpkgs.nixlore.dev>
In-Reply-To: <311763.rc1601504616@nixpkgs.nixlore.dev>
References: <311763@nixpkgs.nixlore.dev> <311763.rc1601504616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311763#discussion_r1601508097
X-GitHub-Login: alyssais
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

Propagation is weird and difficult to debug and should be avoided where possible.

What's this used for?  The library or the executable?  If executable, could we wrap instead?
