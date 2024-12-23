From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Grayjay Desktop
Date: Mon, 23 Dec 2024 16:12:00 +0000
Message-ID: <366543.c2559966100@nixpkgs.nixlore.dev>
In-Reply-To: <366543@nixpkgs.nixlore.dev>
References: <366543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366543#issuecomment-2559966100
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it seems that you can't remove the Portable file prior to compilation as it errors out:
```
...
> CSC : error CS2001: Source file '/build/source/Grayjay.Desktop.CEF/Portable' could not be found. [/build/source/Grayjay.Desktop.CEF/Grayjay.Desktop.CEF.csproj]
...
```
Removing it after compiling does work, however.

For completeness, I've attached the updated WIP derivation below, as I noticed I could not build all the subprojects using just the solution (previously the CEF project would not build and it kept looking for CEF in my home directory). They are taken from the [`Grayjay.Desktop.sln` file](https://gitlab.futo.org/videostreaming/Grayjay.Desktop/-/blob/7279b53d81ca62820ba030f34540e6e0ef7d9198/Grayjay.Desktop.sln).
```nix
{ buildDotnetModule
, fetchFromGitLab
, dotnetCorePackages
}:

buildDotnetModule (finalAttrs: {
  pname = "grayjay";
  version = "3";

  src = fetchFromGitLab {
    domain = "gitlab.futo.org";
    owner = "videostreaming";
    repo = "Grayjay.Desktop";
    rev = "refs/tags/${finalAttrs.version}";
    hash = "sha256-NC6rwgnw0w/87jWU8WyylK/5XMTanWEUDPp9AHdNhI0=";
    fetchSubmodules = true;
  };

  projectFile = [
    "Grayjay.ClientServer/Grayjay.ClientServer.csproj"
    "Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj"
    "Grayjay.Desktop.CEF/Grayjay.Desktop.CEF.csproj"
    "FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj"
    "JustCef/DotCef.csproj"
  ];

  testProjectFile = [
    "Grayjay.Desktop.Tests/Grayjay.Desktop.Tests.csproj"
    "Grayjay.Engine/Grayjay.Engine.Tests/Grayjay.Engine.Tests.csproj"
  ];

  nugetDeps = ./deps.json;

  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;

  executables = [ "Grayjay" ];

  postInstall = ''
    rm $out/lib/grayjay/Portable
  '';

  # TODO: Add dependencies later once the paths are figured out.
  # runtimeDeps = [];

  meta = {

  };
})
```
