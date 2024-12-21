From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: EVDI
Date: Sat, 21 Dec 2024 19:42:49 +0000
Message-ID: <365907.c2558218380@nixpkgs.nixlore.dev>
In-Reply-To: <365907@nixpkgs.nixlore.dev>
References: <365907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365907#issuecomment-2558218380
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Update
This is the evdi for linuxPackages_latest.evdi
```
nix build github:nixos/nixpkgs/nixos-24.11#linuxPackages_latest.evdi
```
Results in the build failure

Try using a different kernel. 

# Original Post
Just tried updating displaylink to 6.0.0 and got the same build error.
```
nix-prefetch-url --name displaylink-600.zip https://www.synaptics.com/sites/default/files/exe_files/2024-05/DisplayLink%20USB%20Graphics%20Software%20for%20Ubuntu6.0-EXE.zip

path is '/nix/store/z2mcv6ccq41wmhk4gjyipq9n8czas1qb-displaylink-600.zip'
1ixrklwk67w25cy77n7l0pq6j9i4bp4lkdr30kp1jsmyz8daaypw
```
This results in evdi-1.14.7 to fail to build:
```
error: builder for '/nix/store/pxlvaf9f3bwgca0c4i2cirnv1jw0j6h0-evdi-1.14.7.drv' failed with exit code 2;
       last 10 log lines:
       > make[3]: *** [/nix/store/r2dl1fx9i8rr692506dapywqnng2dvmc-linux-6.12.5-dev/lib/modules/6.12.5/source/Makefile:1937: /build/source/module] Error 2
       > make[2]: *** [/nix/store/r2dl1fx9i8rr692506dapywqnng2dvmc-linux-6.12.5-dev/lib/modules/6.12.5/source/Makefile:224: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/r2dl1fx9i8rr692506dapywqnng2dvmc-linux-6.12.5-dev/lib/modules/6.12.5/build'
       > make[1]: *** [Makefile:87: module] Error 2
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:13: module] Error 2
       > make: *** Waiting for unfinished jobs....
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > make[1]: Leaving directory '/build/source/pyevdi'
       For full logs, run 'nix log /nix/store/pxlvaf9f3bwgca0c4i2cirnv1jw0j6h0-evdi-1.14.7.drv'.
error: 1 dependencies of derivation '/nix/store/767mlff9mlgi5n1ixkw5z1xdk0b1cs28-displaylink-6.0.0-24.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9k5w0vqzyw2paiiyj7h1dqv18i6byws6-linux-6.12.5-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f6a619w13h8055p8c76i0xs74rqsyz2j-nixos-system-sorin-24.11.20241220.1c6e20d.drv' failed to build
```

use this module and download the displaylink zip:
```bash
wget -O displaylink-600.zip https://www.synaptics.com/sites/default/files/exe_files/2024-05/DisplayLink%20USB%20Graphics%20Software%20for%20Ubuntu6.0-EXE.zip
# make sure the shasum is correct:
sha256sum ./displaylink-600.zip
fc7aa51afabe6a19ee0423b749c95d242669f005f4d8733c2b821f33399db9c7
#put in flake:
cp ./displaylink-600.zip $flakepath
```
```nix
{ pkgs, ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      displaylink = prev.displaylink.overrideAttrs {
        src = ./displaylink-600.zip;
      };
    })
  ];

  services.xserver = {
    videoDrivers = [ "displaylink" "modesetting" ];
  };

  environment.systemPackages = [
    pkgs.displaylink
  ];
}
```
