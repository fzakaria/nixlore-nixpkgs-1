From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pflotran: fix parmetis support
Date: Mon, 10 Mar 2025 17:49:55 +0000
Message-ID: <388707.rc1987764034@nixpkgs.nixlore.dev>
In-Reply-To: <388707.rc1987651162@nixpkgs.nixlore.dev>
References: <388707@nixpkgs.nixlore.dev> <388707.rc1987651162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388707#discussion_r1987764034
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pf/pflotran/package.nix b/pkgs/by-name/pf/pflotran/package.nix
> @@ -14,6 +14,25 @@
> [...]
>  
> +let
> +  /*
> +    Upstream petsc has lots of fortran api change since 3.22.*
> +    We will keep using old petsc-3.21.4 until pflotran support latest petsc.
> +    Pflotran also requires Parmetis support in Petsc to have actual parmetis support.
> +  */
> +  myPetsc =

Haha, fair :rofl: I've chosen `petsc_` though, as I find a prime quickly confusing with quotations.
