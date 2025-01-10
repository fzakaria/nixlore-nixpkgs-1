From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.13.0-3.24577.4 -> 4.13.0-3.25051.1
Date: Fri, 10 Jan 2025 14:41:40 +0000
Message-ID: <372476.c2582863009@nixpkgs.nixlore.dev>
In-Reply-To: <372476@nixpkgs.nixlore.dev>
References: <372476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372476#issuecomment-2582863009
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI in one of the previous updates I was able to override `NetRoslynBuildHostNetCoreVersion` by setting it to `net8`. The dependency on `net6` was removed but unfortunately, the build failed after that so I needed to revert this commit.

This is what I was trying too.  The first problem I ran into was:

src/Workspaces/Core/MSBuild.BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj
```xml
  <ItemGroup Condition="'$(DotNetBuildSourceOnly)' != 'true'">
    <!-- Reference MSBuild directly to avoid redistributing its package closure and including the dependencies in deps.json file. -->
    <PackageDownloadAndReference Include="Microsoft.Build" Version="$(_MsbuildVersion)" Folder="ref/$(TargetFramework)" />
    <PackageDownloadAndReference Include="Microsoft.Build.Framework" Version="$(_MsbuildVersion)" Folder="ref/$(TargetFramework)" />
    <PackageDownloadAndReference Include="Microsoft.Build.Tasks.Core" Version="$(_MsbuildVersion)" Folder="ref/$(TargetFramework)" />
    <PackageDownloadAndReference Include="Microsoft.Build.Utilities.Core" Version="$(_MsbuildVersion)" Folder="ref/$(TargetFramework)" />
  </ItemGroup>
```
These have to be `ref/net6.0`, because that package doesn't have `net8.0` assemblies.

That's not the last of the problems unfortunately.
