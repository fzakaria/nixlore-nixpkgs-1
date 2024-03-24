From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Sun, 24 Mar 2024 17:07:32 +0000
Message-ID: <291640.rc1536864663@nixpkgs.nixlore.dev>
In-Reply-To: <291640.patch.b7c782f8a414@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev> <291640.patch.b7c782f8a414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#discussion_r1536864663
X-GitHub-Login: corngood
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

I think instead of adding support for `nugetConfigFile`, it could be a lot simpler to either:

- fix whatever is not finding the config file in src/

or 

- copy/link src/NuGet.Config into the root 

My worry is that any use of dotnet tools that isn't aware of this flag will be broken.
