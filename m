From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ccstudio
Date: Thu, 26 Dec 2024 06:36:04 +0000
Message-ID: <363998.c2562213165@nixpkgs.nixlore.dev>
In-Reply-To: <363998@nixpkgs.nixlore.dev>
References: <363998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363998#issuecomment-2562213165
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://discourse.nixos.org/t/running-binary-installers-in-install-phase/41137/8

I try to use buildFshEnv to replace steam-run:

```nix
{
  lib,
  stdenv,
  fetchurl,
  unzip,
  autoPatchelfHook,
  buildFHSEnv,
  fakeroot,
  makeDesktopItem,
  openssl,
  zlib,
  glib,
  jdk,
}:

stdenv.mkDerivation rec {
  pname = "ccstudio";
  version = "20.0.1.00004";
  src = fetchurl {
    url = "https://dr-download.ti.com/software-development/ide-configuration-compiler-or-debugger/MD-J1VdearkvK/20.0.1/CCS_${version}_linux.zip";
    sha256 = "sha256-FqWGdr1IQB8pY+j+OAhXh57U/1bdX4o6AMf2Pa0K1Cg=";
  };
  desktopItem = makeDesktopItem {
    type = "Application";
    terminal = false;
    name = "Code Composer Studio";
    exec = "ccstudio";
    icon = "ccs";
    comment = "Texas Instruments Code Composer Studio";
    desktopName = "Code Composer Studio";
    genericName = "Code Composer Studio";
    categories = [ "Development" ];
  };

  nativeBuildInputs = [
    unzip
    autoPatchelfHook
    fakeroot
  ];
  buildInputs = [
    stdenv.cc.cc.lib
    stdenv.cc.libc
    openssl
    zlib
    glib
    jdk
  ];
  fshEnv = buildFHSEnv {
    name = "fshEnv";
    targetPkgs = pkgs: buildInputs ++ [ fakeroot ];
  };

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ./ccs_setup_${version}.run
    ${fshEnv}/bin/fshEnv -c "fakeroot ./ccs_setup_${version}.run --mode unattended --prefix $out"

    mkdir -p $out/share/icons
    ln -s $out/ccs/doc/ccs.ico $out/share/icons/ccs.ico
    mkdir -p $out/share/applications
    cp ${desktopItem}/share/applications/* $out/share/applications

    runHook postInstall
  '';

  meta = with lib; {
    description = "Code Composer Studio™ integrated development environment (IDE)";
    homepage = "https://www.ti.com/tool/download/CCSTUDIO";
    platforms = [ "x86_64-linux" ];
    maintainers = with maintainers; [
      Freed-Wu
    ];
    license = licenses.unfree;
  };
}
```

However,

```sh
CCS_ERROR: Unable to install executable /tmp/ccs_a188aaf9-448b-49e2-6247-7adff0634387/BLACKHAWK_EMUPACK/bh_emupack_setup64_9.0.0.002.bin: Error running /tmp/ccs_a188aaf9-448b-49e2-6247-7adff0634387/BLACKHAWK_EMUPACK/bh_emupack_setup64_9.0.0.002.bin --prefix "/tmp/zzz/ccs" --eclipseprefix "/tmp/zzz/ccs/eclipse" --mode unattended   --installer-log "/tmp/zzz/ccs/install_logs/20241226143106"  : child process exited abnormally.
Do you want to retry?
Abort
An issue was encountered while installing CCS. Would you like to submit the installation logs to help us diagnose and fix the issue?
No
There has been an error.
cp: cannot create regular file '/etc/udev/rules.d/71-bh-permissions.rules': No such file or directory
```
