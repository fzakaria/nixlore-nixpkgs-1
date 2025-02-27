From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sc-controller: 0.4.8.21 -> 0.5.0
Date: Thu, 27 Feb 2025 22:50:59 +0000
Message-ID: <385590.rc1974453967@nixpkgs.nixlore.dev>
In-Reply-To: <385590.patch.e35b8c0b4d0c@nixpkgs.nixlore.dev>
References: <385590@nixpkgs.nixlore.dev> <385590.patch.e35b8c0b4d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385590#discussion_r1974453967
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17823,9 +17823,7 @@ with pkgs;
>  
>    sane-frontends = callPackage ../applications/graphics/sane/frontends.nix { };
>  
> -  sc-controller = python3Packages.callPackage ../misc/drivers/sc-controller {
> -    inherit libusb1; # Shadow python.pkgs.libusb1.
> -  };
> +  sc-controller = callPackage ../misc/drivers/sc-controller {};

While we're at it, can you move it to `pkgs/by-name`?
