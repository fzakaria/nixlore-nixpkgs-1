From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus: Add NixOS module and pass extensions thru wrapper
Date: Thu, 13 Jun 2024 11:33:12 +0000
Message-ID: <319535.rc1638055099@nixpkgs.nixlore.dev>
In-Reply-To: <319535.patch.b896cba908d4@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev> <319535.patch.b896cba908d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535#discussion_r1638055099
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
> @@ -35,105 +37,121 @@
> [...]
> +    inherit
> +      makeWrapper
> +      symlinkJoin
> +      nautilusExtensions
> +      lib
> +      ;
> +    nautilus = unwrapped;
> +  }

Maybe we can put this logic in the service, and expose in `pkgs` both `nautilus-with-extensions` and `nautilus`? This way also the diff will be smaller.
