From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: split package in dev, man and out outputs and fix cross compilation
Date: Fri, 04 Jul 2025 16:06:52 +0000
Message-ID: <393247.rc2185704507@nixpkgs.nixlore.dev>
In-Reply-To: <393247.patch.48f2ba3f8d7d@nixpkgs.nixlore.dev>
References: <393247@nixpkgs.nixlore.dev> <393247.patch.48f2ba3f8d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393247#discussion_r2185704507
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtickit/package.nix b/pkgs/by-name/li/libtickit/package.nix
> @@ -49,7 +57,7 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> -  doCheck = true;
> +  doCheck = !stdenv.hostPlatform.isStatic;

This needs an explaining comment, because all [special packaging decisions ](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-updates) do.
