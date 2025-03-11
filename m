From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pflotran: fix parmetis support
Date: Tue, 11 Mar 2025 12:31:12 +0000
Message-ID: <388707.rc1989150754@nixpkgs.nixlore.dev>
In-Reply-To: <388707.rc1988974983@nixpkgs.nixlore.dev>
References: <388707@nixpkgs.nixlore.dev> <388707.rc1988974983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388707#discussion_r1989150754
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
> +    Upstream petsc has lots of fortran api change since 3.22.0
> +    We will keep using older version until pflotran supports the latest petsc.
> +    Pflotran also requires Parmetis support in Petsc to have actual parmetis support.
> +  */
> +  petsc_ =

Execuse me, but may I ask you not to arbitrarily override my changes in a package that I maintain, after I've outlined my reason to avoid adding a prime in a previous comment and chose the compromise solution? I think there is no clear guideline on how a variable _has_ to be named, no?
