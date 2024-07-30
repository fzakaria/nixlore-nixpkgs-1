From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Tue, 30 Jul 2024 15:23:40 +0000
Message-ID: <327651.rc1697161129@nixpkgs.nixlore.dev>
In-Reply-To: <327651.patch.da3659ad63e4@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev> <327651.patch.da3659ad63e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#discussion_r1697161129
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -31,7 +31,13 @@ buildDotnetModule rec {
> [...]
>  
> -  projectFile = "NexusMods.App.sln";
> +  # If the whole solution is published, there seems to be a race condition where
> +  # it will sometimes publish the wrong version of a dependent assembly, for
> +  # example: Microsoft.Extensions.Hosting.dll 6.0.0 instead of 8.0.0.
> +  # https://learn.microsoft.com/en-us/dotnet/core/compatibility/sdk/7.0/solution-level-output-no-longer-valid
> +  # TODO: do something about this in buildDotnetModule
> +  projectFile = "src/NexusMods.App/NexusMods.App.csproj";

@l0b0 @MattSturgeon this reduces the output size significantly (~600->100MiB).  The tests still pass, but I'm wondering if there's anything we should be concerned about losing here.
