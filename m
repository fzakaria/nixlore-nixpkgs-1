From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Fri, 16 Feb 2024 02:22:03 +0000
Message-ID: <270372.c1947658684@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-1947658684
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siph The latest push applies some things I found in other packages:

- `doCheck` defaults to `false`, but I'd like to run tests if at all possible.
- Supports only Linux, because I don't have hardware to test on any other hardware.
- Adds desktop item, which needs testing (icon, hover text, etc.)
- I'm not certain `startupNotify = true` is correct, but a lot of other applications do seem to assume it.

`nix-build --attr pkgs.nexus-mods-app.passthru.tests` currently fails. Possibly relevant log lines:

```
/build/tmp.EEl8FbbzGH/.nuget/packages/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/build/source/src/Abstractions/NexusMods.Abstractions.GameLocators/NexusMods.Abstractions.GameLocators.csproj]
```

```
/nix/store/1i9r9alwzyfflv6n5kpk9k1zacssm1hj-dotnet-sdk-8.0.101/sdk/8.0.101/Current/SolutionFile/ImportAfter/Microsoft.NET.Sdk.Solution.targets(36,5): warning NETSDK1194: The "--output" option isn't supported when building a solution. Specifying a solution-level output path results in all projects copying outputs to the same directory, which can lead to inconsistent builds. [/build/source/NexusMods.App.sln]
```

```
/nix/store/1i9r9alwzyfflv6n5kpk9k1zacssm1hj-dotnet-sdk-8.0.101/sdk/8.0.101/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.ConflictResolution.targets(112,5): error NETSDK1152: Found multiple publish output files with the same relative path: /build/source/tests/NexusMods.StandardGameLocators.TestHelpers/xunit.runner.json, /build/source/tests/NexusMods.UI.Tests/xunit.runner.json. [/build/source/tests/NexusMods.UI.Tests/NexusMods.UI.Tests.csproj]
```

I'm not sure how to avoid the `--output` warning, which might be the cause of the error.
