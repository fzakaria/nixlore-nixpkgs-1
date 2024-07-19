From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Fri, 19 Jul 2024 10:40:15 +0000
Message-ID: <295432.rc1684191734@nixpkgs.nixlore.dev>
In-Reply-To: <295432.r2187920854@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.r2187920854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1684191734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    hash = "sha256-PtscKsQwW1uBu0OfVHi7/d9JujGx12nZT+W3uMPQQWc=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/$name/
> +    cp -r $src/* $out/$name/

We don't want to place things at $name. $out/share/dita-ot is a better place.
