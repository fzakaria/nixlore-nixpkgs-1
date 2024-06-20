From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 22:51:41 +0000
Message-ID: <318647.c2181674574@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2181674574
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks, that's brilliant! Sounds like `src/NexusMods.App/NexusMods.App.csproj` made the difference then, could you explain why that works better than using the sln?
>
> buildDotnetModule is mostly made to work with `.csproj` files from my experience, I tried removing the flags to see if they were the issue but once I realized it still wasn't working, I though that the issue was the `ErrorOnDuplicatePublishOutputFiles` that was being set in `preConfigure` as it looked more like it was hiding an error rather than actually fixing something, and in this case it was, given that multiple projects had the Dependency Injection package, it was probably just skipping it.

Thanks for explaining. Re-reading the manual again and this paragraph now makes a little more sense:

> `projectFile` is used for specifying the dotnet project file, relative to the source root. These have `.sln` (entire solution) or `.csproj` (single project) file extensions. This can be a list of multiple projects as well. When omitted, will attempt to find and build the solution (`.sln`). If running into problems, make sure to set it to a file (or a list of files) with the `.csproj` extension - building applications as entire solutions is not fully supported by the .NET CLI.

With your patch everything builds ok, but I cannot get the app to actually run. This time it exits silently with no output or exit codes.

#### EDIT

I tried again with `nix run .#nexusmods-app -- --help`, which did print help text

I managed to use `nix run .#nexusmods-app -- nexus-login` (oauth seemed successful, but minimal feedback from CLI), however subsequent runs fail with lockfile errors:
```
$ nix run .#nexusmods-app
Unhandled exception. System.AggregateException: One or more errors occurred. (Failed to acquire the lock for the single process.)
 ---> NexusMods.SingleProcess.Exceptions.SingleProcessLockException: Failed to acquire the lock for the single process.
   at NexusMods.SingleProcess.CliServer.StartTcpListenerAsync() in /build/source/src/NexusMods.SingleProcess/CliServer.cs:line 74
   at NexusMods.SingleProcess.CliServer.StartCliServerAsync() in /build/source/src/NexusMods.SingleProcess/CliServer.cs:line 60
   --- End of inner exception stack trace ---
   at System.Threading.Tasks.Task.ThrowIfExceptional(Boolean includeTaskCanceledExceptions)
   at System.Threading.Tasks.Task.Wait(Int32 millisecondsTimeout, CancellationToken cancellationToken)
   at System.Threading.Tasks.Task.Wait(TimeSpan timeout, CancellationToken cancellationToken)
   at System.Threading.Tasks.Task.Wait(TimeSpan timeout)
   at NexusMods.App.Program.Main(String[] args) in /build/source/src/NexusMods.App/Program.cs:line 66
fish: Job 1, 'nix run .#nexusmods-app' terminated by signal SIGABRT (Abort)
```
After rebooting those issues go away, but I still can't get the UI to open, `nix run .#nexusmods-app` immediately exits with no errors or output.

Original comment

The build also seems much faster, and succeeds on my tmpfs laptop (which normally runs out of memory while building).

My hunch is that we need more than just the `src/NexusMods.App/NexusMods.App.csproj` project?
EDIT: Another possibility is that I'm just missing a CLI flag needed to launch the UI\

All project files listed in solution
```nix
  projectFile = [
    "benchmarks/NexusMods.Benchmarks/NexusMods.Benchmarks.csproj"
    "src/Abstractions/NexusMods.Abstractions.Activities/NexusMods.Abstractions.Activities.csproj"
    "src/Abstractions/NexusMods.Abstractions.Cli/NexusMods.Abstractions.Cli.csproj"
    "src/Abstractions/NexusMods.Abstractions.DiskState/NexusMods.Abstractions.DiskState.csproj"
    "src/Abstractions/NexusMods.Abstractions.FileExtractor/NexusMods.Abstractions.FileExtractor.csproj"
    "src/Abstractions/NexusMods.Abstractions.FileStore/NexusMods.Abstractions.FileStore.csproj"
    "src/Abstractions/NexusMods.Abstractions.GameLocators/NexusMods.Abstractions.GameLocators.csproj"
    "src/Abstractions/NexusMods.Abstractions.Games.Diagnostics/NexusMods.Abstractions.Games.Diagnostics.csproj"
    "src/Abstractions/NexusMods.Abstractions.Games/NexusMods.Abstractions.Games.csproj"
    "src/Abstractions/NexusMods.Abstractions.GuidedInstallers/NexusMods.Abstractions.GuidedInstallers.csproj"
    "src/Abstractions/NexusMods.Abstractions.HttpDownloader/NexusMods.Abstractions.HttpDownloader.csproj"
    "src/Abstractions/NexusMods.Abstractions.IO/NexusMods.Abstractions.IO.csproj"
    "src/Abstractions/NexusMods.Abstractions.Installers/NexusMods.Abstractions.Installers.csproj"
    "src/Abstractions/NexusMods.Abstractions.Loadouts.Synchronizers/NexusMods.Abstractions.Loadouts.Synchronizers.csproj"
    "src/Abstractions/NexusMods.Abstractions.Loadouts/NexusMods.Abstractions.Loadouts.csproj"
    "src/Abstractions/NexusMods.Abstractions.Messaging/NexusMods.Abstractions.Messaging.csproj"
    "src/Abstractions/NexusMods.Abstractions.MnemonicDB.Attributes/NexusMods.Abstractions.MnemonicDB.Attributes.csproj"
    "src/Abstractions/NexusMods.Abstractions.NexusWebApi/NexusMods.Abstractions.NexusWebApi.csproj"
    "src/Abstractions/NexusMods.Abstractions.Serialization/NexusMods.Abstractions.Serialization.csproj"
    "src/Abstractions/NexusMods.Abstractions.Settings/NexusMods.Abstractions.Settings.csproj"
    "src/Abstractions/NexusMods.Abstractions.Telemetry/NexusMods.Abstractions.Telemetry.csproj"
    "src/Abstractions/NexusMods.Abstractions.Triggers/NexusMods.Abstractions.Triggers.csproj"
    "src/ArchiveManagement/NexusMods.FileExtractor/NexusMods.FileExtractor.csproj"
    "src/Examples/Examples.csproj"
    "src/Extensions/NexusMods.Extensions.BCL/NexusMods.Extensions.BCL.csproj"
    "src/Extensions/NexusMods.Extensions.DependencyInjection/NexusMods.Extensions.DependencyInjection.csproj"
    "src/Extensions/NexusMods.Extensions.DynamicData/NexusMods.Extensions.DynamicData.csproj"
    "src/Extensions/NexusMods.Extensions.Hashing/NexusMods.Extensions.Hashing.csproj"
    "src/Games/NexusMods.Games.AdvancedInstaller.UI/NexusMods.Games.AdvancedInstaller.UI.csproj"
    "src/Games/NexusMods.Games.AdvancedInstaller/NexusMods.Games.AdvancedInstaller.csproj"
    "src/Games/NexusMods.Games.BethesdaGameStudios/NexusMods.Games.BethesdaGameStudios.csproj"
    "src/Games/NexusMods.Games.BladeAndSorcery/NexusMods.Games.BladeAndSorcery.csproj"
    "src/Games/NexusMods.Games.DarkestDungeon/NexusMods.Games.DarkestDungeon.csproj"
    "src/Games/NexusMods.Games.FOMOD.UI/NexusMods.Games.FOMOD.UI.csproj"
    "src/Games/NexusMods.Games.FOMOD/NexusMods.Games.FOMOD.csproj"
    "src/Games/NexusMods.Games.Generic/NexusMods.Games.Generic.csproj"
    "src/Games/NexusMods.Games.MountAndBlade2Bannerlord/NexusMods.Games.MountAndBlade2Bannerlord.csproj"
    "src/Games/NexusMods.Games.RedEngine/NexusMods.Games.RedEngine.csproj"
    "src/Games/NexusMods.Games.Reshade/NexusMods.Games.Reshade.csproj"
    "src/Games/NexusMods.Games.Sifu/NexusMods.Games.Sifu.csproj"
    "src/Games/NexusMods.Games.StardewValley.SMAPI/NexusMods.Games.StardewValley.SMAPI.csproj"
    "src/Games/NexusMods.Games.StardewValley/NexusMods.Games.StardewValley.csproj"
    "src/Games/NexusMods.Games.TestHarness/NexusMods.Games.TestHarness.csproj"
    "src/Networking/NexusMods.Networking.Downloaders/NexusMods.Networking.Downloaders.csproj"
    "src/Networking/NexusMods.Networking.HttpDownloader/NexusMods.Networking.HttpDownloader.csproj"
    "src/Networking/NexusMods.Networking.NexusWebApi/NexusMods.Networking.NexusWebApi.csproj"
    "src/NexusMods.Activities/NexusMods.Activities.csproj"
    "src/NexusMods.App.BuildInfo/NexusMods.App.BuildInfo.csproj"
    "src/NexusMods.App.Cli/NexusMods.App.Cli.csproj"
    "src/NexusMods.App.Generators.Diagnostics/NexusMods.App.Generators.Diagnostics.Sample/NexusMods.App.Generators.Diagnostics.Sample.csproj"
    "src/NexusMods.App.Generators.Diagnostics/NexusMods.App.Generators.Diagnostics/NexusMods.App.Generators.Diagnostics.csproj"
    "src/NexusMods.App.UI/NexusMods.App.UI.csproj"
    "src/NexusMods.App/NexusMods.App.csproj"
    "src/NexusMods.CrossPlatform/NexusMods.CrossPlatform.csproj"
    "src/NexusMods.DataModel/NexusMods.DataModel.csproj"
    "src/NexusMods.Icons/NexusMods.Icons.csproj"
    "src/NexusMods.ProxyConsole.Abstractions/NexusMods.ProxyConsole.Abstractions.csproj"
    "src/NexusMods.ProxyConsole/NexusMods.ProxyConsole.csproj"
    "src/NexusMods.Settings/NexusMods.Settings.csproj"
    "src/NexusMods.SingleProcess/NexusMods.SingleProcess.csproj"
    "src/NexusMods.StandardGameLocators/NexusMods.StandardGameLocators.csproj"
    "src/NexusMods.Telemetry/NexusMods.Telemetry.csproj"
    "src/Themes/NexusMods.Themes.NexusFluentDark/NexusMods.Themes.NexusFluentDark.csproj"
    "tests/Abstractions/NexusMods.Abstractions.Games.Tests/NexusMods.Abstractions.Games.Tests.csproj"
    "tests/Abstractions/NexusMods.Abstractions.GuidedInstallers.Tests/NexusMods.Abstractions.GuidedInstallers.Tests.csproj"
    "tests/Abstractions/NexusMods.Abstractions.Installers.Tests/NexusMods.Abstractions.Installers.Tests.csproj"
    "tests/Abstractions/NexusMods.Abstractions.Serialization.Tests/NexusMods.Abstractions.Serialization.Tests.csproj"
    "tests/Extensions/NexusMods.BCL.Extensions.Tests/NexusMods.BCL.Extensions.Tests.csproj"
    "tests/Games/NexusMods.Games.AdvancedInstaller.Tests/NexusMods.Games.AdvancedInstaller.Tests.csproj"
    "tests/Games/NexusMods.Games.AdvancedInstaller.UI.Tests/NexusMods.Games.AdvancedInstaller.UI.Tests.csproj"
    "tests/Games/NexusMods.Games.BethesdaGameStudios.Tests/NexusMods.Games.BethesdaGameStudios.Tests.csproj"
    "tests/Games/NexusMods.Games.BladeAndSorcery.Tests/NexusMods.Games.BladeAndSorcery.Tests.csproj"
    "tests/Games/NexusMods.Games.DarkestDungeon.Tests/NexusMods.Games.DarkestDungeon.Tests.csproj"
    "tests/Games/NexusMods.Games.FOMOD.Tests/NexusMods.Games.FOMOD.Tests.csproj"
    "tests/Games/NexusMods.Games.Generic.Tests/NexusMods.Games.Generic.Tests.csproj"
    "tests/Games/NexusMods.Games.MountAndBlade2Bannerlord.Tests/NexusMods.Games.MountAndBlade2Bannerlord.Tests.csproj"
    "tests/Games/NexusMods.Games.RedEngine.Tests/NexusMods.Games.RedEngine.Tests.csproj"
    "tests/Games/NexusMods.Games.Sifu.Tests/NexusMods.Games.Sifu.Tests.csproj"
    "tests/Games/NexusMods.Games.StardewValley.Tests/NexusMods.Games.StardewValley.Tests.csproj"
    "tests/Games/NexusMods.Games.TestFramework/NexusMods.Games.TestFramework.csproj"
    "tests/Networking/NexusMods.Networking.Downloaders.Tests/NexusMods.Networking.Downloaders.Tests.csproj"
    "tests/Networking/NexusMods.Networking.HttpDownloader.Tests/NexusMods.Networking.HttpDownloader.Tests.csproj"
    "tests/Networking/NexusMods.Networking.NexusWebApi.Tests/NexusMods.Networking.NexusWebApi.Tests.csproj"
    "tests/NexusMods.App.Generators.Diagnostics.Tests/NexusMods.App.Generators.Diagnostics.Tests.csproj"
    "tests/NexusMods.CLI.Tests/NexusMods.CLI.Tests.csproj"
    "tests/NexusMods.CrossPlatform.Tests/NexusMods.CrossPlatform.Tests.csproj"
    "tests/NexusMods.DataModel.Tests/NexusMods.DataModel.Tests.csproj"
    "tests/NexusMods.FileExtractor.Tests/NexusMods.FileExtractor.Tests.csproj"
    "tests/NexusMods.ProxyConsole.Tests/NexusMods.ProxyConsole.Tests.csproj"
    "tests/NexusMods.Settings.Tests/NexusMods.Settings.Tests.csproj"
    "tests/NexusMods.StandardGameLocators.TestHelpers/NexusMods.StandardGameLocators.TestHelpers.csproj"
    "tests/NexusMods.StandardGameLocators.Tests/NexusMods.StandardGameLocators.Tests.csproj"
    "tests/NexusMods.UI.Tests/NexusMods.UI.Tests.csproj"
  ];
```
Building with all project files (as above) results in the following compile error:

(Oddly, I got to the check phase once, but re-built with `doCheck = false` because some test was either hung or taking forever, this error only happened on that second build):
```
error: builder for '/nix/store/bkbapbn9s0m2dqyb47l3hl9nn46jjw84-nexusmods-app-0.5.2.drv' failed with exit code 1;
       last 10 log lines:
       > /build/source/tests/NexusMods.UI.Tests/WorkspaceSystem/GridUtilsTests/GetResizersTests.cs(74,22): warning CS0219: The variable 'max' is assigned but its value is never used [/build/source/tests/NexusMods.UI.Tests/NexusMods.UI.Tests.csproj]
       >     125 Warning(s)
       >     0 Error(s)
       >
       > Time Elapsed 00:00:11.84
       > Finished dotnetBuildHook
       > buildPhase completed in 6 minutes 23 seconds
       > Running phase: installPhase
       > Executing dotnetInstallHook
       > /nix/store/588kjk7hlqjg6ixw6nnsz9qd4qkqa7wj-dotnet-sdk-8.0.301/sdk/8.0.301/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.ConflictResolution.targets(112,5): error NETSDK1152: Found multiple publish output files with the same relative path: /build/source/tests/NexusMods.DataModel.Tests/xunit.runner.json, /build/source/tests/NexusMods.StandardGameLocators.TestHelpers/xunit.runner.json. [/build/source/benchmarks/NexusMods.Benchmarks/NexusMods.Benchmarks.csproj]
       For full logs, run 'nix log /nix/store/bkbapbn9s0m2dqyb47l3hl9nn46jjw84-nexusmods-app-0.5.2.drv'.
```
[Full log](https://github.com/user-attachments/files/15920864/bkbapbn9s0m2dqyb47l3hl9nn46jjw84-nexusmods-app-0.5.2.log) (it's big)

I had figured the various `ProjectReference` elements in https://github.com/Nexus-Mods/NexusMods.App/blob/main/src/NexusMods.App/NexusMods.App.csproj would mean other projects were included automatically?
