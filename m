From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: AssetRipper
Date: Thu, 21 Mar 2024 06:15:12 +0000
Message-ID: <297634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297634
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

A tool for extracting Unity serialized files.

**Metadata**

* homepage URL: https://assetripper.github.io/AssetRipper/
* source URL: https://github.com/AssetRipper/AssetRipper
* license: GPL 3.0
* platforms: unix

**My attempt**

```nix
{ fetchFromGitHub
, buildDotnetModule
, lib
, dotnetCorePackages
, gcc
, ncurses
, zlib
} :

let
  vmr = dotnetCorePackages.dotnet_8.vmr;
  sdk = dotnetCorePackages.dotnet_8.sdk;
in buildDotnetModule rec {
  pname = "asset-ripper";
  version = "1.0.9";
  src = fetchFromGitHub {
    owner = "UlyssesZh";
    repo = "AssetRipper";
    # Change to `rev = version;` when AssetRipper/AssetRipper#1244 gets merged and released.
    rev = "936aafe62c66618a6778b370e76c7e527289fcf0";
    hash = "sha256-RFFu93Tlq8kwo4v3WNKoElKHVR7+w802tDy9r+x+gHU=";
  };
  nativeBuildInputs = [ gcc vmr zlib ncurses ];
  dotnet-sdk = sdk;
  projectFile = "Source/AssetRipper.GUI.Free/AssetRipper.GUI.Free.csproj"; # #220985
  selfContainedBuild = true;
  nugetDeps = ./deps.nix;
  meta = with lib; {
    description = "A tool for extracting assets from Unity serialized files and asset bundles and converting them into the native Unity engine format.";
    homepage = "https://assetripper.github.io/AssetRipper/";
    license = licenses.gpl3;
    maintainers = with maintainers; [ ulysseszhan ];
    mainProgram = "AssetRipper";
    platforms = platforms.all;
  };
}
```
Failed with compilation errors:
```text
EXEC : error : Unable to load shared library 'objwriter' or one of its dependencies. In order to help diagnose loading problem
s, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable: [/build/sourc
e/Source/AssetRipper.GUI.Free/AssetRipper.GUI.Free.csproj]
  /build/tmp.hknPKx4wii/.nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/8.0.2/tools/objwriter.so: cannot open sh
ared object file: No such file or directory
  /build/tmp.hknPKx4wii/.nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/8.0.2/tools/libobjwriter.so: cannot open
 shared object file: No such file or directory
  /build/tmp.hknPKx4wii/.nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/8.0.2/tools/objwriter: cannot open shared object file: No such file or directory
  /build/tmp.hknPKx4wii/.nuget/packages/runtime.linux-x64.microsoft.dotnet.ilcompiler/8.0.2/tools/libobjwriter: cannot open shared object file: No such file or directory
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297634
