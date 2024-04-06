From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Sat, 06 Apr 2024 03:20:58 +0000
Message-ID: <291640.rc1554511571@nixpkgs.nixlore.dev>
In-Reply-To: <291640.rc1536864663@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev> <291640.rc1536864663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#discussion_r1554511571
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +  '';
> +  # Add an alias for compatibility with Sonarr v3 package.
> +  postFixup = ''
> +    ln -s Sonarr $out/bin/NzbDrone
> +  '';
> +
> +  nugetDeps = ./deps.nix;
> +  nugetConfigFile = "src/NuGet.Config";

I agree with this, moving the file to the root would be much better than changing the entire dotnet infra to accommodate a single package.
