From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Sat, 30 Nov 2024 21:24:28 +0000
Message-ID: <323382.rc1864558326@nixpkgs.nixlore.dev>
In-Reply-To: <323382.r2471166164@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.r2471166164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1864558326
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -1,39 +1,48 @@
> [...]
> +    owner = "ciromattia";
> +    repo = "kcc";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-GX0WPu1EZx/8H1ajivxgnym4jECmwPBJU25vzcfOQCw=";
>    };
>  
> -  propagatedBuildInputs = with python3Packages ; [
> +  nativeBuildInputs = [ qt6.wrapQtAppsHook ];

I think you can update the call to `libsForQt5.callPackage` to just be `callPAckage` for `kcc` in `all-packages.nix` now that you've added this.

You could just drop that line in `all-packages.nix` and move the package to `pkgs/by-name/kc/kcc/package.nix`, which is something that should probably be done eventually anyways.
