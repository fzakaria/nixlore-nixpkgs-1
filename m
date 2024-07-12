From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: split fetch-deps script to new file
Date: Fri, 12 Jul 2024 08:39:32 +0000
Message-ID: <316362.rc1675518462@nixpkgs.nixlore.dev>
In-Reply-To: <316362.rc1675006899@nixpkgs.nixlore.dev>
References: <316362@nixpkgs.nixlore.dev> <316362.rc1675006899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316362#discussion_r1675518462
X-GitHub-Login: Smaug123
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

Oh no, sorry about that - that's pretty inexcusable for me not to have actually *tried* to execute the script, I've only invoked it with `bash` :/
