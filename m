From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Sat, 02 Mar 2024 12:34:54 +0000
Message-ID: <291640.rc1509959455@nixpkgs.nixlore.dev>
In-Reply-To: <291640.rc1507928076@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev> <291640.rc1507928076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#discussion_r1509959455
X-GitHub-Login: tie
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

Done. Though we also create NzbDrone symlink in postFixup hook for compatibility.
