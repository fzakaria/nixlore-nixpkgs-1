From: "mglsj" <mglsj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-server_4.91.1_=E2=86=92_4.96.2?=
Date: Tue, 11 Feb 2025 14:29:03 +0000
Message-ID: <361349.c2650987695@nixpkgs.nixlore.dev>
In-Reply-To: <361349@nixpkgs.nixlore.dev>
References: <361349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361349#issuecomment-2650987695
X-GitHub-Login: mglsj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems that the new version does not want to be successfully built from source. How about packaging directly from the binary. like vscodium
> 
> Why I didn't think of this? Try this overlay:
> 
> final: prev: {
>   code-server = prev.stdenvNoCC.mkDerivation (
>     finalAttrs: {
>       pname = "code-server";
>       version = "4.96.4";
> 
>       src = prev.fetchzip {
>         url = "https://github.com/coder/code-server/releases/download/v${finalAttrs.version}/code-server-${finalAttrs.version}-linux-amd64.tar.gz";
>         hash = "sha256-EFCmPnlq1j18xERDFw9mS8iUNP9Pk5Vo7NL05I71jbA=";
>       };
> 
>       buildInputs = [prev.nodejs];
>       dontPatch = true;
>       dontConfigure = true;
>       dontBuild = true;
>       installPhase = ''
>         mkdir -p $out
>         rm lib/node
>         ln -s ${prev.nodejs}/bin/node lib/node
>         cp -R . $out
>       '';
> 
>       passthru = {
>         tests = {
>           inherit (prev.nixosTests) code-server;
>         };
>         executableName = "code-server";
>         longName = "Visual Studio Code Server";
>       };
> 
>       meta = {
>         changelog = "https://github.com/coder/code-server/blob/v${finalAttrs.version}/CHANGELOG.md";
>         description = "Run VS Code on a remote server";
>         longDescription = ''
>           code-server is VS Code running on a remote server, accessible through the
>           browser.
>         '';
>         homepage = "https://github.com/coder/code-server";
>         license = prev.lib.licenses.mit;
>         maintainers = with prev.lib.maintainers; [
>           offline
>           henkery
>           code-asher
>         ];
>         platforms = [
>           "x86_64-linux"
>           "aarch64-linux"
>           "x86_64-darwin"
>         ];
>         mainProgram = "code-server";
>       };
>     }
>   );
> }
> 
> I managed to build this and test run show no problem to me. Though I notice some `patchelf: wrong ELF type` during fixup, its "File Watcher" SIGSEGV-ing ~and I haven't deploy to production with extensions~ so I don't know if it is really problem free.
> 
> EDIT: just deployed to production and it runs fine. File watcher is bad back in 4.91.1 anyway: `[IPC Library: File Watcher] Error: No native build was found for platform=linux arch=x64 runtime=node abi=115 uv=1 libc=glibc node=20.18.2`.

I tried building something using vscode, vscoding and the original code-server scripts. 

```nix
{
  lib,
  stdenv,
  fetchurl,
  makeWrapper,
  nodejs,
  nixosTests,
  Security,
  Cocoa,
  CoreServices,
  AppKit,
}:

let
  inherit (stdenv.hostPlatform) system;
  throwSystem = throw "Unsupported system: ${system}";

  plat =
    {
      x86_64-linux = "linux-amd64";
      aarch64-linux = "linux-arm64";
      aarch64-darwin = "macos-arm64";
      armv7l-linux = "linux-armv7l";
    }
    .${system} or throwSystem;

  hash =
    {
      x86_64-linux = "sha256-s/kCXQDyzfYcr4OUXvciXUo+tXbEwAfkWGj0VxPjnI4=";
      aarch64-linux = "";
      aarch64-darwin = "";
      armv7l-linux = "";
    }
    .${system} or throwSystem;
in
stdenv.mkDerivation (rec {
  pname = "code-server";
  version = "4.96.4";
  executableName = "code-server";

  src = fetchurl {
    url = "https://github.com/coder/code-server/releases/download/v${version}/code-server-${version}-${plat}.tar.gz";
    inherit hash;
  };

  nativeBuildInputs = [
    nodejs
    makeWrapper
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/libexec/code-server $out/bin

    cp -R -T . "$out/libexec/code-server"

    # create wrapper
    makeWrapper "${nodejs}/bin/node" "$out/bin/code-server" \
      --add-flags "$out/libexec/code-server/out/node/entry.js"

    runHook postInstall
  '';

  passthru = {
    tests = {
      inherit (nixosTests) code-server;
    };
    # vscode-with-extensions compatibility
    executableName = "code-server";
    longName = "Visual Studio Code Server";
  };

  meta = {
    changelog = "https://github.com/coder/code-server/blob/v${version}/CHANGELOG.md";
    description = "Run VS Code on a remote server";
    longDescription = ''
      code-server is VS Code running on a remote server, accessible through the
      browser.
    '';
    homepage = "https://github.com/coder/code-server";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      offline
      henkery
      code-asher
    ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "armv7l-linux"
    ];
    mainProgram = "code-server";
  };
})
```
