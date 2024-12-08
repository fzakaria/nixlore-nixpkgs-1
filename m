From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphidget22: 1.20.20240909 -> 1.21.20241122
Date: Sun, 08 Dec 2024 14:53:37 +0000
Message-ID: <362437.rc1874883619@nixpkgs.nixlore.dev>
In-Reply-To: <362437.rc1873455771@nixpkgs.nixlore.dev>
References: <362437@nixpkgs.nixlore.dev> <362437.rc1873455771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362437#discussion_r1874883619
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libphidget22extra/package.nix b/pkgs/by-name/li/libphidget22extra/package.nix
> @@ -7,15 +7,15 @@
>    libphidget22,
>  }:
>  let
> -  version = "1.20.20240909";
> +  version = libphidget22.version;

In short: these `src` derivations are a special type of derivation called "fixed output derivation" (or FOD), they are only ever get rebuilt if their output hashes change (that is the `hash` part).
