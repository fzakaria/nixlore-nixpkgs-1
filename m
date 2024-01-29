From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 14:40:21 +0000
Message-ID: <283768.rc1469690696@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1469587010@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1469587010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469690696
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33988,8 +33988,7 @@ with pkgs;
>  
>    nerd-font-patcher = callPackage ../applications/misc/nerd-font-patcher { };
>  
> -  netmaker = callPackage ../applications/networking/netmaker {subPackages = ["."];};
> -  netmaker-full = callPackage ../applications/networking/netmaker { };
> +  netmaker-full = callPackage ../by-name/ne/netmaker/package.nix { withServer = true; withCLI = true; };

yeah, that `by-name` validation seems to be a lot happier about override all around
