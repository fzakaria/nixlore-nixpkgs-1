From: "Bohreromir" <Bohreromir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Wed, 09 Jul 2025 19:09:26 +0000
Message-ID: <405028.rc2195790061@nixpkgs.nixlore.dev>
In-Reply-To: <405028.rc2097317265@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.rc2097317265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2195790061
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
> @@ -1,28 +1,145 @@
> [...]
> -    hash = "sha256-GU9DCAIMioPRUC1IDu8SbhD802pWEH7MlALnQH+Y4oU=";
> -  };
> +  inherit (qt6Packages) wrapQtAppsHook;
>  
> -  appimageContents = appimageTools.extract {
> -    inherit pname version src;
> -  };
> +  pythonEnv = python3.withPackages (

the projects pyproject.toml does not suffice for a build
