From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fetch-nupkg SkiaSharp.NativeAssets.Linux 3.0.0-preview.4.1
Date: Sat, 04 Jan 2025 19:32:04 +0000
Message-ID: <370827.c2571391256@nixpkgs.nixlore.dev>
In-Reply-To: <370827@nixpkgs.nixlore.dev>
References: <370827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370827#issuecomment-2571391256
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Long term solution
I was thinking of actually changing how `nugetDeps` works.

Instead of having a hidden layer of `addNugetDeps`, we could instead provide something like `mkNugetDeps` or similar whose arguments could be modified to add new overrides, libraries for `autoPatchelf` and etc.

## Short term solution
In the meanwhile, it should be possible to manually ignore the missing dep:
```nix
{
  fetchFromGitHub,
  buildDotnetModule,
  lib,
  git,
  libxcrypt-legacy,
  dotnetCorePackages,
  callPackage,
  stdenv,
}:

let
  buildDotnetModule' = buildDotnetModule.override {
    addNuGetDeps = dotnetCorePackages.addNuGetDeps.override {
      fetchNupkg =
        let
          baseOverrides = callPackage <nixpkgs/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix> { };
        in
        dotnetCorePackages.fetchNupkg.override {
          overrides = baseOverrides // {
            "SkiaSharp.NativeAssets.Linux" =
              package:
              (baseOverrides."SkiaSharp.NativeAssets.Linux" package).overrideAttrs (
                old:
                lib.optionalAttrs stdenv.hostPlatform.isLinux {
                  autoPatchelfIgnoreMissingDeps = [ "libc.musl-x86_64.so.1" ];
                }
              );
          };
        };
    };
  };
in
buildDotnetModule' rec {
  pname = "StabilityMatrix";
  version = "2.13.0";

  src = fetchFromGitHub {
    owner = "LykosAI";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-VN0jR8n1AJ8giu1p1xXsARYVXyno4k6aeRqpOlS5mKs=";
    leaveDotGit = true; # the build needs the git dir for whatever reason
  };

  projectFile = "StabilityMatrix.Avalonia/StabilityMatrix.Avalonia.csproj";

  dotnet-sdk =
    with dotnetCorePackages;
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

  meta = with lib; {
    homepage = "https://github.com/LykosAI/StabilityMatrix";
    description = "Multi-Platform Package Manager for Stable Diffusion";
    license = licenses.gpl3;
  };
}

```
cc: @NixOS/dotnet
