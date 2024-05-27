From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDotnetModule: allow fetching nuget dependencies at compile time
Date: Mon, 27 May 2024 09:11:10 +0000
Message-ID: <314990.rc1615751200@nixpkgs.nixlore.dev>
In-Reply-To: <314990.patch.02e7e1c80cfe@nixpkgs.nixlore.dev>
References: <314990@nixpkgs.nixlore.dev> <314990.patch.02e7e1c80cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314990#discussion_r1615751200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix
> @@ -0,0 +1,73 @@
> [...]
> +    echo "Installed lockfile to: $out"
> +
> +    runHook postInstall
> +  '';
> +
> +  # This is the last phase that runs before we error out about the hash being wrong
> +  postFixup = lib.optionalString (nugetSha256 == null) ''
> +    echo "Please set nugetSha256 to the hash below!"

New things should ideally only support hash
