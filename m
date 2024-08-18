From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gepetto-viewer: init at 5.1.0
Date: Sun, 18 Aug 2024 15:44:34 +0000
Message-ID: <324018.rc1721006075@nixpkgs.nixlore.dev>
In-Reply-To: <324018.patch.e4b87b0a6033@nixpkgs.nixlore.dev>
References: <324018@nixpkgs.nixlore.dev> <324018.patch.e4b87b0a6033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324018#discussion_r1721006075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9379,7 +9379,9 @@ self: super: with self; {
>  
>    omnilogic = callPackage ../development/python-modules/omnilogic { };
>  
> -  omniorbpy = callPackage ../development/python-modules/omniorbpy { };
> +  omniorb = toPythonModule (pkgs.omniorb.override { python3 = self.python; });
> +
> +  omniorbpy = callPackage ../development/python-modules/omniorbpy { python3Packages = self; };

We also don't need this when not using python3*
