From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sat, 21 Sep 2024 03:36:20 +0000
Message-ID: <343376.rc1769463619@nixpkgs.nixlore.dev>
In-Reply-To: <343376.rc1769461953@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev> <343376.rc1769461953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#discussion_r1769463619
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1054,6 +1054,7 @@ mapAliases ({
>  
>    ### N ###
>  
> +  nbqa = lib.warn "nbqa has been moved to python3Packages.nbqa" python3Packages.nbqa; # Added 2024-09-20

Are you sure? The `X = with python3Packages; toPythonApplication X;` pattern is used 221 times in `pkgs/top-level/all-packages.nix` without any warnings. To me, a warning indicates that this is a "deprecated" alias and the user should change their usage to the new location.

In this case, `pkgs.nbqa` isn't even an alias for `pkgs.python3Packages.nbqa`. One is a standalone application, the other is a python module/package (intended to be installed in a python environment).
