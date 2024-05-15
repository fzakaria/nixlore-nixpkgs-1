From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Wed, 15 May 2024 15:19:48 +0000
Message-ID: <291640.rc1601841807@nixpkgs.nixlore.dev>
In-Reply-To: <291640.rc1536864663@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev> <291640.rc1536864663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#discussion_r1601841807
X-GitHub-Login: tie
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

We need this for `nuget-to-nix` that uses `dotnet nuget list source` and therefore does not search for NuGet configuration along the project file path. Perhaps we can teach `nuget-to-nix` to do that?
