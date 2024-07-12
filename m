From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: 8.0.6 -> 8.0.7
Date: Fri, 12 Jul 2024 01:05:56 +0000
Message-ID: <326100.c2224238007@nixpkgs.nixlore.dev>
In-Reply-To: <326100@nixpkgs.nixlore.dev>
References: <326100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326100#issuecomment-2224238007
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my other MR `beatsabermodmanager` is broken.  It uses a combined 6+7 sdk, and the reason it's broken is that sdk 7 has a reference to the last known 6.0 runtime:
```
    <!-- .NET 6.0 -->
    <KnownFrameworkReference Include="Microsoft.NETCore.App"
                              TargetFramework="net6.0"
                              RuntimeFrameworkName="Microsoft.NETCore.App"
                              DefaultRuntimeFrameworkVersion="6.0.0"
                              LatestRuntimeFrameworkVersion="6.0.31"
                              TargetingPackName="Microsoft.NETCore.App.Ref"
                              TargetingPackVersion="6.0.31"
                              RuntimePackNamePatterns="Microsoft.NETCore.App.Runtime.**RID**"
                              RuntimePackRuntimeIdentifiers="linux-arm;linux-arm64;linux-musl-arm64;linux-musl-x64;linux-x64;osx-x64;rhel.6-x64;tizen.4.0.0-armel;tizen.5.0.0-armel;win-arm;win-arm64;win-x64;win-x86;linux-musl-arm;osx-arm64;maccatalyst-x64;maccatalyst-arm64;linux-s390x;linux-bionic-arm;linux-bionic-arm64;linux-bionic-x64;linux-bionic-x86;linux-ppc64le"
                              />
```
I wonder if these other failures are similar problems due to 6 and 8 getting out of sync.  I'm just thinking about how to solve this sort of thing in general...
