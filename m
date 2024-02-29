From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Thu, 29 Feb 2024 17:18:15 +0000
Message-ID: <291640.rc1507928076@nixpkgs.nixlore.dev>
In-Reply-To: <291640.patch.b7c782f8a414@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev> <291640.patch.b7c782f8a414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#discussion_r1507928076
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +  dotnet-runtime = dotnetCorePackages.aspnetcore_6_0;
> +
> +  # Nixpkgs .NET build infrastructure uses globalization-invariant mode that
> +  # breaks a lot of tests when run on Darwin. Instead of trying to disable them,
> +  # just do not run all tests. See https://github.com/NixOS/nixpkgs/pull/217587
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +
> +  executables = [ "Sonarr" ];

In the previous version the executable was (rather unfortunately) called `NzbDrone`, and the systemd unit refers to that name IIRC, so you might need to update that too.
