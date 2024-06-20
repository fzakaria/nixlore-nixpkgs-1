From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 10:30:09 +0000
Message-ID: <318647.c2180345052@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2180345052
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did spot `selfContainedBuild` though, wondering if that'd make any difference 🤔

That's in https://github.com/Nexus-Mods/NexusMods.App/blob/main/src/NexusMods.App/app.pupnet.conf's `DotnetPublishArgs` as well: `--self-contained true`, so I'll add it.

Update: `selfContainedBuild = true;` caused the build to fail:

```
Executing dotnetBuildHook
/nix/store/588kjk7hlqjg6ixw6nnsz9qd4qkqa7wj-dotnet-sdk-8.0.301/sdk/8.0.301/Current/SolutionFile/ImportAfter/Microsoft.NET.Sdk.Solution.targets(27,5): error NETSDK1134: Building a solution with a specific RuntimeIdentifier is not supported. If you would like to publish for a single RID, specify the RID at the individual project level instead. [/build/source/NexusMods.App.sln]
```

Other options:

- `-p:Version=${APP_VERSION}` probably isn't necessary, I'd guess.
- `-c Release` probably corresponds to `buildType = "Release";`, which is the default.
- `-p:TieredCompilation=true` *no idea*
-  `-p:PublishReadyToRun=true` *no idea*
-  `-p:PublishSingleFile=true` *no idea*
