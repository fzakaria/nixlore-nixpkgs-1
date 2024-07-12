From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: split fetch-deps script to new file
Date: Fri, 12 Jul 2024 02:02:59 +0000
Message-ID: <316362.rc1675006899@nixpkgs.nixlore.dev>
In-Reply-To: <316362.patch.45037a9d735a@nixpkgs.nixlore.dev>
References: <316362@nixpkgs.nixlore.dev> <316362.patch.45037a9d735a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316362#discussion_r1675006899
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -202,131 +204,46 @@ stdenvNoCC.mkDerivation (args // {
> [...]
> +        runtimeShellPackage
> +        dotnet-sdk
> +        (nuget-to-nix.override { inherit dotnet-sdk; })
> +      ];
> +      dotnetSdkPath = toString dotnet-sdk;
> +      excludedSources =
> +        lib.concatStringsSep " " (map lib.escapeShellArg sdkDeps);
> +    in substituteAll {

This seems to be resulting in the script not having the executable bit set, so `$(nix-build -A omnisharp-roslyn.fetch-deps)` fails with

> bash: /nix/store/8l6i3lrgy1ima071gvnqd25r73zsmbd2-fetchDeps.sh: Permission denied
