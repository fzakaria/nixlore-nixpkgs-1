From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-compass: 1.43.0 -> 1.43.2
Date: Thu, 27 Jun 2024 12:05:23 +0000
Message-ID: <322833.rc1657018026@nixpkgs.nixlore.dev>
In-Reply-To: <322833.patch.ce4f42c65d86@nixpkgs.nixlore.dev>
References: <322833@nixpkgs.nixlore.dev> <322833.patch.ce4f42c65d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322833#discussion_r1657018026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mongodb-compass/default.nix b/pkgs/tools/misc/mongodb-compass/default.nix
> @@ -82,20 +82,24 @@ let
> [...]
>        throw "MongoDB compass is not supported on ${stdenv.hostPlatform.system}";
> -      # NOTE While MongoDB Compass is available to darwin, I do not have resources to test it
> -      # Feel free to make a PR adding support if desired
> -
> -in stdenv.mkDerivation {
> +in
> +# NOTE While MongoDB Compass is available to darwin, I do not have resources to test it
> +# Feel free to make a PR adding support if desired

IMO we should move this above the throw or next to the x86_64-linux condition
