From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kde/gear: 24.02.0 -> 24.02.1
Date: Thu, 21 Mar 2024 17:44:27 +0000
Message-ID: <297740.rc1534363590@nixpkgs.nixlore.dev>
In-Reply-To: <297740.patch.efdbcac436c9@nixpkgs.nixlore.dev>
References: <297740@nixpkgs.nixlore.dev> <297740.patch.efdbcac436c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297740#discussion_r1534363590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
> @@ -124,4 +124,4 @@ in
>        position = "${pos.file}:${toString pos.line}";
>      } // (args.meta or { });
>    in
> -    stdenv.mkDerivation (defaultArgs // cleanArgs) // { inherit meta; }
> +    stdenv.mkDerivation (defaultArgs // cleanArgs // { inherit meta; })

I don't think that is correct. To apply meta.pos correctly, it needs to be merged after mkDerivation got evaluated. When I do `nix edit kdePackages.ark` on this branch, this file gets opened, instead of pkgs/kde/gear/ark/default.nix like on nixos-unstable currently.
