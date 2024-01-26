From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 09:05:28 +0000
Message-ID: <283768.rc1467384836@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1467371316@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1467371316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1467384836
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netclient/package.nix b/pkgs/by-name/ne/netclient/package.nix
> @@ -1,34 +1,62 @@
> [...]
>    vendorHash = "sha256-lRXZ9iSWQEKWmeQV1ei/G4+HvqhW9U8yUv1Qb/d2jvY=";
>  
> -  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa
> -    ++ lib.optional stdenv.isLinux libX11;
> -
> +  subPackages = [
> +    "."
> +    # "gui" # should be packaged separately because it's another binary with many more dependencies

yes, in case somebody wondered why aren't we building GUI part.

I tried to quickly build it, but it didn't work at all so left it out completely.
