From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-cli: init at v1.8.24285.1
Date: Thu, 30 Jan 2025 10:16:45 +0000
Message-ID: <376403.c2624069186@nixpkgs.nixlore.dev>
In-Reply-To: <376403@nixpkgs.nixlore.dev>
References: <376403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376403#issuecomment-2624069186
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails on `aarch64-darwin` with
> 
> ```
> Running phase: configurePhase
> Executing dotnetConfigureHook
>   Determining projects to restore...
> /nix/store/x5dlj03vbd86yrwm2l1n4xlxm62z8rs5-dotnet-sdk-8.0.405/share/dotnet/sdk/8.0.405/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.EolTargetFrameworks.targets(32,5): warning NETSDK1138: The target framework 'netcoreapp3.1' is out of support and will not receive security updates in the future. Please refer to https://aka.ms/dotnet-core-support for more information about the support policy. [/private/tmp/nix-build-qbittorrent-cli-1.8.24285.1.drv-0/source/src/QBittorrent.CommandLineInterface/QBittorrent.CommandLineInterface.csproj::TargetFramework=netcoreapp3.1]
> /nix/store/x5dlj03vbd86yrwm2l1n4xlxm62z8rs5-dotnet-sdk-8.0.405/share/dotnet/sdk/8.0.405/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(154,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'osx-arm64'. [/private/tmp/nix-build-qbittorrent-cli-1.8.24285.1.drv-0/source/src/QBittorrent.CommandLineInterface/QBittorrent.CommandLineInterface.csproj::TargetFramework=netcoreapp3.1]
> /nix/store/x5dlj03vbd86yrwm2l1n4xlxm62z8rs5-dotnet-sdk-8.0.405/share/dotnet/sdk/8.0.405/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(154,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'osx-arm64'. [/private/tmp/nix-build-qbittorrent-cli-1.8.24285.1.drv-0/source/src/QBittorrent.CommandLineInterface/QBittorrent.CommandLineInterface.csproj::TargetFramework=netcoreapp3.1]
> /nix/store/x5dlj03vbd86yrwm2l1n4xlxm62z8rs5-dotnet-sdk-8.0.405/share/dotnet/sdk/8.0.405/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(154,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'osx-arm64'. [/private/tmp/nix-build-qbittorrent-cli-1.8.24285.1.drv-0/source/src/QBittorrent.CommandLineInterface/QBittorrent.CommandLineInterface.csproj::TargetFramework=netcoreapp3.1]
> /nix/store/x5dlj03vbd86yrwm2l1n4xlxm62z8rs5-dotnet-sdk-8.0.405/share/dotnet/sdk/8.0.405/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(154,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'osx-arm64'. [/private/tmp/nix-build-qbittorrent-cli-1.8.24285.1.drv-0/source/src/QBittorrent.CommandLineInterface/QBittorrent.CommandLineInterface.csproj::TargetFramework=netcoreapp3.1]
> ```

Seems like a fundamental limitation of the .NET version required by this, and does not seem like it could be fixed without upstream support... should it just be unsupported for this package?
