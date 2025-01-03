From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: StabilityMatrix
Date: Fri, 03 Jan 2025 17:17:14 +0000
Message-ID: <336340.c2569564375@nixpkgs.nixlore.dev>
In-Reply-To: <336340@nixpkgs.nixlore.dev>
References: <336340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336340#issuecomment-2569564375
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also interested in StabilityMatrix and decided to try to package it. I got pretty far, but I'm unfamiliar with dotnet. I got the following, which currently fails with:

```
error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/sbqn3c4sbbmhxdx6ym0npljb8bd48zyq-SkiaSharp.NativeAssets.Linux-3.0.0-preview.4.1/share/nuget/packages/skiasharp.nativeassets.linux/3.0.0-preview.4.1/contentFiles/any/netstandard2.1/libSkiaSharp.so
```

```nix
{
  fetchFromGitHub,
  buildDotnetModule,
  lib,
  git,
  musl,
  libxcrypt-legacy,
  dotnetCorePackages,
}:
buildDotnetModule rec {
  pname = "StabilityMatrix";
  version = "2.13.0";

  src = fetchFromGitHub {
    owner = "LykosAI";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-GYp1Wg7jbF6FGi+MLemLXKx3otAH8E0zQriMp9fFUAI=";
    leaveDotGit = true; # the build needs the git dir for whatever reason
  };

  projectFile = "StabilityMatrix.Avalonia/StabilityMatrix.Avalonia.csproj";

  dotnet-sdk = with dotnetCorePackages;
    combinePackages [
      sdk_8_0
      sdk_9_0
    ];
  dotnet-runtime = dotnetCorePackages.runtime_9_0;

  nativeBuildInputs = [
    git
  ];

  nugetDeps = ./deps.json;
  runtimeDeps = [
    libxcrypt-legacy
  ];

  autoPatchelfIgnoreMissingDeps = [
    "libc.musl-x86_64.so.1" # this does not work
  ];

  meta = with lib; {
    homepage = "https://github.com/LykosAI/StabilityMatrix";
    description = "Multi-Platform Package Manager for Stable Diffusion";
    license = licenses.gpl3;
  };
}
```

Inspired by AUR https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=stabilitymatrix

The only issue similar to this is the following: https://github.com/NixOS/nixpkgs/issues/350147 

@alienjust you helped in the other issue, the @NixOS/dotnet mentioned in the docs that should be tagged for help does not exist. Can you help or do you know who to tag that can help?
