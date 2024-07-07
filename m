From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: use `enableUnfree` in name + description
Date: Sun, 07 Jul 2024 20:30:57 +0000
Message-ID: <321405.c2212563036@nixpkgs.nixlore.dev>
In-Reply-To: <321405@nixpkgs.nixlore.dev>
References: <321405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321405#issuecomment-2212563036
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error:
```
$ nix log /nix/store/v8r92xhslchilr1mr8jmhhmq4a6h0y7k-nexusmods-app-0.4.1.drv 
...
Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
[xUnit.net 00:00:00.00] xUnit.net VSTest Adapter v2.5.7+8f2703126a (64-bit .NET 8.0.6)
[xUnit.net 00:00:00.08]   Discovering: NexusMods.Abstractions.DataModel.Entities.Tests
[xUnit.net 00:00:00.10]   Discovered:  NexusMods.Abstractions.DataModel.Entities.Tests
[xUnit.net 00:00:00.11]   Starting:    NexusMods.Abstractions.DataModel.Entities.Tests
[xUnit.net 00:00:00.80]   Finished:    NexusMods.Abstractions.DataModel.Entities.Tests
  Passed NexusMods.Abstractions.DataModel.Entities.Tests.ModelTests.CanCreateModFile [232 ms]

Test Run Successful.
Total tests: 1
     Passed: 1
 Total time: 1.3058 Seconds
Test run for /build/source/tests/Abstractions/NexusMods.Abstractions.Games.Tests/bin/Release/net8.0/NexusMods.Abstractions.Games.Tests.dll (.NETCoreApp,Version=v8.0)
Microsoft (R) Test Execution Command Line Tool Version 17.10.0 (x64)
Copyright (c) Microsoft Corporation.  All rights reserved.

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
[xUnit.net 00:00:00.00] xUnit.net VSTest Adapter v2.5.7+8f2703126a (64-bit .NET 8.0.6)
[xUnit.net 00:00:00.09]   Discovering: NexusMods.Abstractions.Games.Tests
[xUnit.net 00:00:00.15]   Discovered:  NexusMods.Abstractions.Games.Tests
[xUnit.net 00:00:00.16]   Starting:    NexusMods.Abstractions.Games.Tests
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "AppData", relativePath: "", expected: "/foo/qux/AppData/Local/Skyrim") [36 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "Saves", relativePath: "foo/bar", expected: "/foo/baz/documents/My Games/Skyrim/Saves/foo/bar") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "Documents", relativePath: "", expected: "/foo/baz/documents/My Games/Skyrim") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "Game", relativePath: "foo", expected: "/foo/bar/Skyrim/foo") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "Preferences", relativePath: "foo/bar", expected: "/foo/baz/documents/My Games/Skyrim/foo/bar") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "SKSE Plugins", relativePath: "", expected: "/foo/bar/Skyrim/data/skse/plugins") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "Game", relativePath: "", expected: "/foo/bar/Skyrim") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "Saves", relativePath: "", expected: "/foo/baz/documents/My Games/Skyrim/Saves") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "Documents", relativePath: "foo/bar", expected: "/foo/baz/documents/My Games/Skyrim/foo/bar") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "Data", relativePath: "foo/bar", expected: "/foo/bar/Skyrim/data/foo/bar") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "Data", relativePath: "", expected: "/foo/bar/Skyrim/data") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "SKSE Plugins", relativePath: "foo/bar/qux", expected: "/foo/bar/Skyrim/data/skse/plugins/foo/bar/qux") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "AppData", relativePath: "foo/bar", expected: "/foo/qux/AppData/Local/Skyrim/foo/bar") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetResolvedPathTest(id: "Preferences", relativePath: "", expected: "/foo/baz/documents/My Games/Skyrim") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.ToGamePathTest(absolutePath: "/foo/baz/documents/My Games/Skyrim/Saves", expectedId: "Saves", expectedRelativePath: "") [5 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.ToGamePathTest(absolutePath: "/foo/bar/Skyrim/data/foo/bar", expectedId: "Data", expectedRelativePath: "foo/bar") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.ToGamePathTest(absolutePath: "/foo/bar/Skyrim", expectedId: "Game", expectedRelativePath: "") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.ToGamePathTest(absolutePath: "/foo/baz/documents/My Games/Skyrim/foo/bar", expectedId: "Preferences", expectedRelativePath: "foo/bar") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.ToGamePathTest(absolutePath: "/foo/bar/Skyrim/data", expectedId: "Data", expectedRelativePath: "") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.ToGamePathTest(absolutePath: "/foo/qux/AppData/Local/Skyrim", expectedId: "AppData", expectedRelativePath: "") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.ToGamePathTest(absolutePath: "/foo/bar/Skyrim/foo", expectedId: "Game", expectedRelativePath: "foo") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.ToGamePathTest(absolutePath: "/foo/baz/documents/My Games/Skyrim", expectedId: "Preferences", expectedRelativePath: "") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.ToGamePathTest(absolutePath: "/foo/qux/AppData/Local/Skyrim/foo/bar", expectedId: "AppData", expectedRelativePath: "foo/bar") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.ToGamePathTest(absolutePath: "/foo/baz/documents/My Games/Skyrim/Saves/foo/bar", expectedId: "Saves", expectedRelativePath: "foo/bar") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.ToGamePathTest(absolutePath: "/foo/bar/Skyrim/data/skse/plugins", expectedId: "SKSE Plugins", expectedRelativePath: "") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.ToGamePathTest(absolutePath: "/foo/bar/Skyrim/data/skse/plugins/foo/bar/qux", expectedId: "SKSE Plugins", expectedRelativePath: "foo/bar/qux") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IsTopLevelTest(id: "Game", expected: True) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IsTopLevelTest(id: "Saves", expected: False) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IsTopLevelTest(id: "Documents", expected: True) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IsTopLevelTest(id: "Preferences", expected: True) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IsTopLevelTest(id: "AppData", expected: True) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IsTopLevelTest(id: "SKSE Plugins", expected: False) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IsTopLevelTest(id: "Data", expected: False) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IndexTest(id: "Preferences", expected: "/foo/baz/documents/My Games/Skyrim", found: True) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IndexTest(id: "Unknown", expected: "", found: False) [7 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IndexTest(id: "SKSE Plugins", expected: "/foo/bar/Skyrim/data/skse/plugins", found: True) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IndexTest(id: "Saves", expected: "/foo/baz/documents/My Games/Skyrim/Saves", found: True) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IndexTest(id: "Data", expected: "/foo/bar/Skyrim/data", found: True) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IndexTest(id: "Game", expected: "/foo/bar/Skyrim", found: True) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IndexTest(id: "Documents", expected: "/foo/baz/documents/My Games/Skyrim", found: True) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IndexTest(id: "game", expected: "", found: False) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.IndexTest(id: "AppData", expected: "/foo/qux/AppData/Local/Skyrim", found: True) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetNestedLocationsTest(id: "SKSE Plugins", expectedChildren: []) [29 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetNestedLocationsTest(id: "Game", expectedChildren: ["Data", "SKSE Plugins"]) [6 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetNestedLocationsTest(id: "Saves", expectedChildren: []) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetNestedLocationsTest(id: "Documents", expectedChildren: ["Saves"]) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetNestedLocationsTest(id: "Preferences", expectedChildren: ["Saves"]) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetNestedLocationsTest(id: "AppData", expectedChildren: []) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetNestedLocationsTest(id: "Data", expectedChildren: ["SKSE Plugins"]) [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetTopLevelParentTest(id: "Preferences", expected: "Preferences") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetTopLevelParentTest(id: "AppData", expected: "AppData") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetTopLevelParentTest(id: "Documents", expected: "Documents") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetTopLevelParentTest(id: "Data", expected: "Game") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetTopLevelParentTest(id: "SKSE Plugins", expected: "Game") [< 1 ms]
[xUnit.net 00:00:00.49]   Finished:    NexusMods.Abstractions.Games.Tests
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetTopLevelParentTest(id: "Game", expected: "Game") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetTopLevelParentTest(id: "Saves", expected: "Preferences") [< 1 ms]
  Passed NexusMods.Abstractions.Games.Tests.GameLocationsRegisterTests.GetTopLevelLocationsTest [31 ms]

Test Run Successful.
Total tests: 57
     Passed: 57
 Total time: 1.1012 Seconds
Test run for /build/source/tests/NexusMods.App.Generators.Diagnostics.Tests/bin/Release/net8.0/NexusMods.App.Generators.Diagnostics.Tests.dll (.NETCoreApp,Version=v8.0)
Microsoft (R) Test Execution Command Line Tool Version 17.10.0 (x64)
Copyright (c) Microsoft Corporation.  All rights reserved.

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
[xUnit.net 00:00:00.00] xUnit.net VSTest Adapter v2.5.7+8f2703126a (64-bit .NET 8.0.6)
[xUnit.net 00:00:00.07]   Discovering: NexusMods.App.Generators.Diagnostics.Tests
[xUnit.net 00:00:00.11]   Discovered:  NexusMods.App.Generators.Diagnostics.Tests
[xUnit.net 00:00:00.11]   Starting:    NexusMods.App.Generators.Diagnostics.Tests
[xUnit.net 00:00:01.11]   Finished:    NexusMods.App.Generators.Diagnostics.Tests
  Passed NexusMods.App.Generators.Diagnostics.Tests.DiagnosticTemplateIncrementalSourceGeneratorTests.TestGenerator [932 ms]

Test Run Successful.
Total tests: 1
     Passed: 1
 Total time: 1.6317 Seconds
Finished dotnetCheckHook
checkPhase completed in 1 minutes 27 seconds
@nix {"action":"setPhase","phase":"installPhase"}
Running phase: installPhase
Executing dotnetInstallHook
/nix/store/4mmpxd5ifbin8dxi2pd8hrsgbycr097a-dotnet-sdk-8.0.301/sdk/8.0.301/Current/SolutionFile/ImportAfter/Microsoft.NET.Sdk.Solution.targets(36,5): warning NETSDK1194: The "--output" option isn't supported when building a solution. Specifying a solution-level output path results in all projects copying outputs to the same directory, which can lead to inconsistent builds. [/build/source/NexusMods.App.sln]
  NexusMods.Abstractions.Cli -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Extensions.DependencyInjection -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.Messaging -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.IO -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.Settings -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.Activities -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Extensions.BCL -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.App.BuildInfo -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.CrossPlatform -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.Triggers -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.GameLocators -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Icons -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.StardewValley.SMAPI -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.App.Generators.Diagnostics -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Settings -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.Serialization -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
/nix/store/4mmpxd5ifbin8dxi2pd8hrsgbycr097a-dotnet-sdk-8.0.301/sdk/8.0.301/Microsoft.Common.CurrentVersion.targets(2165,5): warning : The referenced project '../Abstractions/NexusMods.Abstractions.App.Settings/NexusMods.Abstractions.App.Settings.csproj' does not exist. [/build/source/src/NexusMods.DataModel/NexusMods.DataModel.csproj]
  NexusMods.Extensions.DynamicData -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.HttpDownloader -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/Microsoft.CodeCoverage.targets(23,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/InstrumentationEngine/x86/MicrosoftInstrumentationEngine_x86.dll" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/InstrumentationEngine/x86/MicrosoftInstrumentationEngine_x86.dll". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/InstrumentationEngine/x86/MicrosoftInstrumentationEngine_x86.dll' because it is being used by another process.  [/build/source/tests/Abstractions/NexusMods.Abstractions.GuidedInstallers.Tests/NexusMods.Abstractions.GuidedInstallers.Tests.csproj]
  NexusMods.Abstractions.GuidedInstallers -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.FileExtractor -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Extensions.Hashing -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.DiskState -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.NexusWebApi -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.Installers -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Networking.HttpDownloader -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Activities -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
/build/tmp.dKYu2Rpy6p/.nuget/packages/coverlet.collector/6.0.0/build/netstandard1.0/coverlet.collector.targets(17,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/coverlet.collector/6.0.0/build/netstandard1.0/Mono.Cecil.dll" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/Mono.Cecil.dll". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/Mono.Cecil.dll' because it is being used by another process.  [/build/source/tests/Abstractions/NexusMods.Abstractions.Installers.Tests/NexusMods.Abstractions.Installers.Tests.csproj]
  NexusMods.Abstractions.FileStore -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.FileExtractor -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.Loadouts -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.BCL.Extensions.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.AdvancedInstaller -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.FOMOD -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.Serialization.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.Loadouts.Synchronizers -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/Microsoft.CodeCoverage.targets(23,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/InstrumentationEngine/x64/MicrosoftInstrumentationEngine_x64.dll" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/InstrumentationEngine/x64/MicrosoftInstrumentationEngine_x64.dll". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/InstrumentationEngine/x64/MicrosoftInstrumentationEngine_x64.dll' because it is being used by another process.  [/build/source/tests/NexusMods.CrossPlatform.Tests/NexusMods.CrossPlatform.Tests.csproj]
/nix/store/4mmpxd5ifbin8dxi2pd8hrsgbycr097a-dotnet-sdk-8.0.301/sdk/8.0.301/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Publish.targets(351,5): warning MSB3026: Could not copy "/build/source/src/Abstractions/NexusMods.Abstractions.Games/bin/Release/net8.0/NexusMods.Abstractions.Games.pdb" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/NexusMods.Abstractions.Games.pdb". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/NexusMods.Abstractions.Games.pdb' because it is being used by another process.  [/build/source/src/Abstractions/NexusMods.Abstractions.Games.Diagnostics/NexusMods.Abstractions.Games.Diagnostics.csproj]
/nix/store/4mmpxd5ifbin8dxi2pd8hrsgbycr097a-dotnet-sdk-8.0.301/sdk/8.0.301/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Publish.targets(351,5): warning MSB3026: Could not copy "/build/source/src/Abstractions/NexusMods.Abstractions.Games/bin/Release/net8.0/NexusMods.Abstractions.Games.xml" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/NexusMods.Abstractions.Games.xml". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/NexusMods.Abstractions.Games.xml' because it is being used by another process.  [/build/source/src/Networking/NexusMods.Networking.Downloaders/NexusMods.Networking.Downloaders.csproj]
  NexusMods.Abstractions.Games -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
/nix/store/4mmpxd5ifbin8dxi2pd8hrsgbycr097a-dotnet-sdk-8.0.301/sdk/8.0.301/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Publish.targets(351,5): warning MSB3026: Could not copy "/build/source/src/Abstractions/NexusMods.Abstractions.Games/bin/Release/net8.0/NexusMods.Abstractions.Games.pdb" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/NexusMods.Abstractions.Games.pdb". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/NexusMods.Abstractions.Games.pdb' because it is being used by another process.  [/build/source/src/Games/NexusMods.Games.DarkestDungeon/NexusMods.Games.DarkestDungeon.csproj]
  NexusMods.Games.BladeAndSorcery -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.App.Cli -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.Generic -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Networking.HttpDownloader.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Networking.NexusWebApi -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.Reshade -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.TestHarness -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.RedEngine -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.Sifu -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.MountAndBlade2Bannerlord -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.BethesdaGameStudios -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.StandardGameLocators -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.App.Generators.Diagnostics.Sample -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.StardewValley -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.Games.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
/nix/store/4mmpxd5ifbin8dxi2pd8hrsgbycr097a-dotnet-sdk-8.0.301/sdk/8.0.301/Microsoft.Common.CurrentVersion.targets(2165,5): warning : The referenced project '../Abstractions/NexusMods.Abstractions.App.Settings/NexusMods.Abstractions.App.Settings.csproj' does not exist. [/build/source/src/NexusMods.App.UI/NexusMods.App.UI.csproj]
  NexusMods.App.Generators.Diagnostics.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.StandardGameLocators.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
/build/tmp.dKYu2Rpy6p/.nuget/packages/coverlet.collector/6.0.0/build/netstandard1.0/coverlet.collector.targets(17,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/coverlet.collector/6.0.0/build/netstandard1.0/Mono.Cecil.Pdb.dll" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/Mono.Cecil.Pdb.dll". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/Mono.Cecil.Pdb.dll' because it is being used by another process.  [/build/source/tests/Games/NexusMods.Games.TestFramework/NexusMods.Games.TestFramework.csproj]
/build/tmp.dKYu2Rpy6p/.nuget/packages/coverlet.collector/6.0.0/build/netstandard1.0/coverlet.collector.targets(17,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/coverlet.collector/6.0.0/build/netstandard1.0/Mono.Cecil.dll" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/Mono.Cecil.dll". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/Mono.Cecil.dll' because it is being used by another process.  [/build/source/tests/Games/NexusMods.Games.TestFramework/NexusMods.Games.TestFramework.csproj]
  NexusMods.Benchmarks -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.FileExtractor.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/Microsoft.CodeCoverage.targets(23,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/CodeCoverage/arm64/covrunarm64.dll" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/arm64/covrunarm64.dll". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/arm64/covrunarm64.dll' because it is being used by another process.  [/build/source/tests/Games/NexusMods.Games.RedEngine.Tests/NexusMods.Games.RedEngine.Tests.csproj]
/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/Microsoft.CodeCoverage.targets(23,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/CodeCoverage/arm64/VanguardInstrumentationProfiler_arm64.config" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/arm64/VanguardInstrumentationProfiler_arm64.config". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/arm64/VanguardInstrumentationProfiler_arm64.config' because it is being used by another process.  [/build/source/tests/Games/NexusMods.Games.StardewValley.Tests/NexusMods.Games.StardewValley.Tests.csproj]
/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/Microsoft.CodeCoverage.targets(23,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/CodeCoverage/arm64/msdia140.dll" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/arm64/msdia140.dll". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/arm64/msdia140.dll' because it is being used by another process.  [/build/source/tests/Games/NexusMods.Games.StardewValley.Tests/NexusMods.Games.StardewValley.Tests.csproj]
/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/Microsoft.CodeCoverage.targets(23,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/CodeCoverage/amd64/CodeCoverage.exe" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/amd64/CodeCoverage.exe". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/amd64/CodeCoverage.exe' because it is being used by another process.  [/build/source/tests/Games/NexusMods.Games.AdvancedInstaller.Tests/NexusMods.Games.AdvancedInstaller.Tests.csproj]
  NexusMods.Abstractions.DataModel.Entities.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/Microsoft.CodeCoverage.targets(23,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/CodeCoverage/msdia140.dll" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/msdia140.dll". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/msdia140.dll' because it is being used by another process.  [/build/source/tests/Games/NexusMods.Games.MountAndBlade2Bannerlord.Tests/NexusMods.Games.MountAndBlade2Bannerlord.Tests.csproj]
/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/Microsoft.CodeCoverage.targets(23,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/CodeCoverage/VanguardInstrumentationProfiler_x86.config" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/VanguardInstrumentationProfiler_x86.config". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/VanguardInstrumentationProfiler_x86.config' because it is being used by another process.  [/build/source/tests/Games/NexusMods.Games.MountAndBlade2Bannerlord.Tests/NexusMods.Games.MountAndBlade2Bannerlord.Tests.csproj]
/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/Microsoft.CodeCoverage.targets(23,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/CodeCoverage/CodeCoverage.exe" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/CodeCoverage.exe". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/CodeCoverage.exe' because it is being used by another process.  [/build/source/tests/Games/NexusMods.Games.MountAndBlade2Bannerlord.Tests/NexusMods.Games.MountAndBlade2Bannerlord.Tests.csproj]
/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/Microsoft.CodeCoverage.targets(23,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/CodeCoverage/codecoveragemessages.dll" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/codecoveragemessages.dll". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/codecoveragemessages.dll' because it is being used by another process.  [/build/source/tests/Games/NexusMods.Games.MountAndBlade2Bannerlord.Tests/NexusMods.Games.MountAndBlade2Bannerlord.Tests.csproj]
/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/Microsoft.CodeCoverage.targets(23,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/CodeCoverage/covrun32.dll" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/covrun32.dll". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/covrun32.dll' because it is being used by another process.  [/build/source/tests/Games/NexusMods.Games.MountAndBlade2Bannerlord.Tests/NexusMods.Games.MountAndBlade2Bannerlord.Tests.csproj]
/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/Microsoft.CodeCoverage.targets(23,5): warning MSB3026: Could not copy "/build/tmp.dKYu2Rpy6p/.nuget/packages/microsoft.codecoverage/17.9.0/build/netstandard2.0/CodeCoverage/CodeCoverage.config" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/CodeCoverage.config". Beginning retry 1 in 1000ms. The process cannot access the file '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/CodeCoverage/CodeCoverage.config' because it is being used by another process.  [/build/source/tests/Games/NexusMods.Games.MountAndBlade2Bannerlord.Tests/NexusMods.Games.MountAndBlade2Bannerlord.Tests.csproj]
  NexusMods.Games.DarkestDungeon.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
/nix/store/4mmpxd5ifbin8dxi2pd8hrsgbycr097a-dotnet-sdk-8.0.301/sdk/8.0.301/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Publish.targets(351,5): error MSB3021: Unable to copy file "/build/source/src/ArchiveManagement/NexusMods.FileExtractor/runtimes/linux-x64/native/7zz" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/runtimes/linux-x64/native//7zz". Access to the path '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/runtimes/linux-x64/native/7zz' is denied. [/build/source/tests/Games/NexusMods.Games.Generic.Tests/NexusMods.Games.Generic.Tests.csproj]
  NexusMods.Games.Sifu.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.FOMOD.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.BladeAndSorcery.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.Installers.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.GuidedInstallers.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.DataModel -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.CrossPlatform.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.DarkestDungeon -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Abstractions.Games.Diagnostics -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Networking.Downloaders -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.StandardGameLocators.TestHelpers -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.DataModel.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
/nix/store/4mmpxd5ifbin8dxi2pd8hrsgbycr097a-dotnet-sdk-8.0.301/sdk/8.0.301/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Publish.targets(351,5): error MSB3021: Unable to copy file "/build/source/src/ArchiveManagement/NexusMods.FileExtractor/runtimes/linux-x64/native/7zz" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/runtimes/linux-x64/native//7zz". Access to the path '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/runtimes/linux-x64/native/7zz' is denied. [/build/source/tests/Networking/NexusMods.Networking.Downloaders.Tests/NexusMods.Networking.Downloaders.Tests.csproj]
  NexusMods.Networking.NexusWebApi.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.CLI.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.BethesdaGameStudios.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.TestFramework -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.RedEngine.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
/nix/store/4mmpxd5ifbin8dxi2pd8hrsgbycr097a-dotnet-sdk-8.0.301/sdk/8.0.301/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Publish.targets(351,5): error MSB3021: Unable to copy file "/build/source/src/ArchiveManagement/NexusMods.FileExtractor/runtimes/linux-x64/native/7zz" to "/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/runtimes/linux-x64/native//7zz". Access to the path '/nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/runtimes/linux-x64/native/7zz' is denied. [/build/source/tests/Games/NexusMods.Games.StardewValley.Tests/NexusMods.Games.StardewValley.Tests.csproj]
  NexusMods.Games.AdvancedInstaller.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.MountAndBlade2Bannerlord.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.AdvancedInstaller.UI.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.App.UI -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.AdvancedInstaller.UI -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Games.FOMOD.UI -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.Themes.NexusFluentDark -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.App -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  NexusMods.UI.Tests -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
  Examples -> /nix/store/q60chbfvsha3cf19zasj7aw4n4rd20hq-nexusmods-app-0.4.1/lib/nexusmods-app/
```
