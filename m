From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_9: init at 9.0.0-preview.1
Date: Wed, 06 Mar 2024 16:57:35 +0000
Message-ID: <290636.c1981352821@nixpkgs.nixlore.dev>
In-Reply-To: <290636@nixpkgs.nixlore.dev>
References: <290636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290636#issuecomment-1981352821
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood might've found an issue with ASP.NET Core:

```console
$ dotnet publish -r linux-x64 -c Release
MSBuild version 17.10.0-preview-24101-01+07fd5d51f for .NET
Restore complete (0.5s)
You are using a preview version of .NET. See: https://aka.ms/dotnet-support-policy
  tmpzCCcN succeeded with warnings (0.5s) → bin/Release/net9.0/linux-x64/publish/
    CSC : warning CS9057: The analyzer assembly '/nix/store/wg2spyh6p3yr4sij5rvx9hk2brgk4fa5-dotnet-sdk-9.0.100-preview.1.24101.1/sdk/9.0.100-preview.1.24101.1/Sdks/Microsoft.NET.Sdk.Web/analyzers/cs/Microsoft.AspNetCore.Analyzers.dll' references version '4.10.0.0' of the compiler, which is newer than the currently running version '4.8.0.0'. [/home/ggg/Git/NixOS/nixpkgs/tmpzCCcN/tmpzCCcN.csproj]
    CSC : warning CS9057: The analyzer assembly '/nix/store/wg2spyh6p3yr4sij5rvx9hk2brgk4fa5-dotnet-sdk-9.0.100-preview.1.24101.1/sdk/9.0.100-preview.1.24101.1/Sdks/Microsoft.NET.Sdk.Web/analyzers/cs/Microsoft.AspNetCore.Mvc.Analyzers.dll' references version '4.10.0.0' of the compiler, which is newer than the currently running version '4.8.0.0'. [/home/ggg/Git/NixOS/nixpkgs/tmpzCCcN/tmpzCCcN.csproj]
    CSC : warning CS9057: The analyzer assembly '/nix/store/wg2spyh6p3yr4sij5rvx9hk2brgk4fa5-dotnet-sdk-9.0.100-preview.1.24101.1/packs/Microsoft.NETCore.App.Ref/9.0.0-preview.1.24080.9/analyzers/dotnet/cs/Microsoft.Interop.ComInterfaceGenerator.dll' references version '4.10.0.0' of the compiler, which is newer than the currently running version '4.8.0.0'. [/home/ggg/Git/NixOS/nixpkgs/tmpzCCcN/tmpzCCcN.csproj]
    CSC : warning CS9057: The analyzer assembly '/nix/store/wg2spyh6p3yr4sij5rvx9hk2brgk4fa5-dotnet-sdk-9.0.100-preview.1.24101.1/packs/Microsoft.NETCore.App.Ref/9.0.0-preview.1.24080.9/analyzers/dotnet/cs/Microsoft.Interop.JavaScript.JSImportGenerator.dll' references version '4.10.0.0' of the compiler, which is newer than the currently running version '4.8.0.0'. [/home/ggg/Git/NixOS/nixpkgs/tmpzCCcN/tmpzCCcN.csproj]
    CSC : warning CS9057: The analyzer assembly '/nix/store/wg2spyh6p3yr4sij5rvx9hk2brgk4fa5-dotnet-sdk-9.0.100-preview.1.24101.1/packs/Microsoft.NETCore.App.Ref/9.0.0-preview.1.24080.9/analyzers/dotnet/cs/Microsoft.Interop.LibraryImportGenerator.dll' references version '4.10.0.0' of the compiler, which is newer than the currently running version '4.8.0.0'. [/home/ggg/Git/NixOS/nixpkgs/tmpzCCcN/tmpzCCcN.csproj]
    CSC : warning CS9057: The analyzer assembly '/nix/store/wg2spyh6p3yr4sij5rvx9hk2brgk4fa5-dotnet-sdk-9.0.100-preview.1.24101.1/packs/Microsoft.NETCore.App.Ref/9.0.0-preview.1.24080.9/analyzers/dotnet/cs/System.Text.Json.SourceGeneration.dll' references version '4.10.0.0' of the compiler, which is newer than the currently running version '4.8.0.0'. [/home/ggg/Git/NixOS/nixpkgs/tmpzCCcN/tmpzCCcN.csproj]
    CSC : warning CS9057: The analyzer assembly '/nix/store/wg2spyh6p3yr4sij5rvx9hk2brgk4fa5-dotnet-sdk-9.0.100-preview.1.24101.1/packs/Microsoft.NETCore.App.Ref/9.0.0-preview.1.24080.9/analyzers/dotnet/cs/System.Text.RegularExpressions.Generator.dll' references version '4.10.0.0' of the compiler, which is newer than the currently running version '4.8.0.0'. [/home/ggg/Git/NixOS/nixpkgs/tmpzCCcN/tmpzCCcN.csproj]
    CSC : warning CS9057: The analyzer assembly '/nix/store/wg2spyh6p3yr4sij5rvx9hk2brgk4fa5-dotnet-sdk-9.0.100-preview.1.24101.1/packs/Microsoft.AspNetCore.App.Ref/9.0.0-preview.1.24081.5/analyzers/dotnet/cs/Microsoft.AspNetCore.App.Analyzers.dll' references version '4.10.0.0' of the compiler, which is newer than the currently running version '4.8.0.0'. [/home/ggg/Git/NixOS/nixpkgs/tmpzCCcN/tmpzCCcN.csproj]
    CSC : warning CS9057: The analyzer assembly '/nix/store/wg2spyh6p3yr4sij5rvx9hk2brgk4fa5-dotnet-sdk-9.0.100-preview.1.24101.1/packs/Microsoft.AspNetCore.App.Ref/9.0.0-preview.1.24081.5/analyzers/dotnet/cs/Microsoft.AspNetCore.Components.Analyzers.dll' references version '4.10.0.0' of the compiler, which is newer than the currently running version '4.8.0.0'. [/home/ggg/Git/NixOS/nixpkgs/tmpzCCcN/tmpzCCcN.csproj]
    CSC : warning CS9057: The analyzer assembly '/nix/store/wg2spyh6p3yr4sij5rvx9hk2brgk4fa5-dotnet-sdk-9.0.100-preview.1.24101.1/packs/Microsoft.AspNetCore.App.Ref/9.0.0-preview.1.24081.5/analyzers/dotnet/roslyn4.4/cs/Microsoft.Extensions.Logging.Generators.dll' references version '4.10.0.0' of the compiler, which is newer than the currently running version '4.8.0.0'. [/home/ggg/Git/NixOS/nixpkgs/tmpzCCcN/tmpzCCcN.csproj]
    CSC : warning CS9057: The analyzer assembly '/nix/store/wg2spyh6p3yr4sij5rvx9hk2brgk4fa5-dotnet-sdk-9.0.100-preview.1.24101.1/packs/Microsoft.AspNetCore.App.Ref/9.0.0-preview.1.24081.5/analyzers/dotnet/roslyn4.4/cs/Microsoft.Extensions.Options.SourceGeneration.dll' references version '4.10.0.0' of the compiler, which is newer than the currently running version '4.8.0.0'. [/home/ggg/Git/NixOS/nixpkgs/tmpzCCcN/tmpzCCcN.csproj]
    CSC : warning CS9057: The analyzer assembly '/nix/store/wg2spyh6p3yr4sij5rvx9hk2brgk4fa5-dotnet-sdk-9.0.100-preview.1.24101.1/sdk/9.0.100-preview.1.24101.1/Sdks/Microsoft.NET.Sdk.Razor/source-generators/Microsoft.CodeAnalysis.Razor.Compiler.SourceGenerators.dll' references version '4.10.0.0' of the compiler, which is newer than the currently running version '4.8.0.0'. [/home/ggg/Git/NixOS/nixpkgs/tmpzCCcN/tmpzCCcN.csproj]

Build succeeded with warnings in 1.3s
```

this seems to happen both on the binary and source-build so I'm unsure if it's expected.
