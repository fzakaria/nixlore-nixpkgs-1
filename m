From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Mon, 17 Jun 2024 21:28:49 +0000
Message-ID: <320396.rc1643450491@nixpkgs.nixlore.dev>
In-Reply-To: <320396.rc1643448090@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev> <320396.rc1643448090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1643450491
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29698,6 +29698,10 @@ with pkgs;
>  
>    cutecapture = callPackage ../applications/video/cutecapture { };
>  
> +  cwtch-ui = callPackage ../by-name/cw/cwtch-ui/package.nix {
> +    flutter = flutter313;

I was following the [recommendations in the by-name docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#changing-implicit-attribute-defaults). That argues that the benefit of doing it this way is that it permits someone else to `cwtch-ui.override { flutter = ... }` if they want to.

ETA: I've been looking at upstream's development history a lot the last couple days trying to get everything working, and I'm pretty confident that whenever the next version is released, we'll be able to remove this override.
