From: "pmeinhold" <pmeinhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Fri, 21 Mar 2025 09:47:32 +0000
Message-ID: <374527.rc2007217343@nixpkgs.nixlore.dev>
In-Reply-To: <374527.rc2001470047@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.rc2001470047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r2007217343
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-papilo/package.nix b/pkgs/by-name/sc/scipopt-papilo/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "GMP" true)
> +    (lib.cmakeBool "QUADMATH" true)
> +    (lib.cmakeBool "TBB" true)
> +    (lib.cmakeBool "TBB_DOWNLOAD" false)
> +    (lib.cmakeBool "SOPLEX" false)

Compiling with the `SOPLEX` option is (as I understand) just a convenience option to use SoPlex as a back-end solver, which can also be done by 3 separate command line calls if `scipopt-soplex` is installed.

The option will lead to a compilation failure when SoPlex is found in the build process (due to a bad design choice in SoPlex allegedly).

We could remove line 39 and just keep SoPlex excluded during build, but I think being more explicit is better. I will add a comment explaining this.
