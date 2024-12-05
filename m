From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: 4.0.5455 -> 4.0.6594
Date: Thu, 05 Dec 2024 21:04:40 +0000
Message-ID: <361077.c2521417809@nixpkgs.nixlore.dev>
In-Reply-To: <361077@nixpkgs.nixlore.dev>
References: <361077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361077#issuecomment-2521417809
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, got it to compile with the latest changes in #361450, but now there's an error on the `buildDotnetModule` usage:
```
@nix { "action": "setPhase", "phase": "installPhase" }
Executing dotnetInstallHook
/nix/store/wlknwwx8f79lq8n07b0xh7ddjrrk191h-dotnet-sdk-8.0.404/share/dotnet/sdk/8.0.404/Current/SolutionFile/ImportAfter/Microsoft.NET.Sdk.Solution.targets(36,5): warning NETSDK1194: The "--output" option isn't supported when building a solution. Specifying a solution-level output path results in all projects copying outputs to the same directory, which can lead to inconsistent builds. [/build/source/Azure.Functions.Cli.sln]
/nix/store/wlknwwx8f79lq8n07b0xh7ddjrrk191h-dotnet-sdk-8.0.404/share/dotnet/sdk/8.0.404/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.CrossTargeting.targets(31,5): error NETSDK1129: The 'Publish' target is not supported without specifying a target framework. The current project targets multiple frameworks, you must specify one of the following frameworks in order to publish: net8.0 [/build/source/test/Azure.Functions.Cli.Tests/Azure.Functions.Cli.Tests.csproj]
/nix/store/wlknwwx8f79lq8n07b0xh7ddjrrk191h-dotnet-sdk-8.0.404/share/dotnet/sdk/8.0.404/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.CrossTargeting.targets(31,5): error NETSDK1129: The 'Publish' target is not supported without specifying a target framework. The current project targets multiple frameworks, you must specify one of the following frameworks in order to publish: net8.0 [/build/source/src/Azure.Functions.Cli/Azure.Functions.Cli.csproj]
``` 

Adding the following line fixed it:
```nix
  dotnetFlags = [ "-p:TargetFramework=net8.0" ];
```
