From: "nathan-gs" <nathan-gs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ebusd: update to 24.1 and add new log facility option ("device")
Date: Mon, 24 Mar 2025 18:24:54 +0000
Message-ID: <391842.c2749047276@nixpkgs.nixlore.dev>
In-Reply-To: <391842@nixpkgs.nixlore.dev>
References: <391842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391842#issuecomment-2749047276
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for me it fails on the patch (copy & pasted the code into my local repo), unfortunately without the patch it fails the build with:
```
warning: Git tree '/etc/nixos/nix-conf' is dirty
building the system configuration...
warning: Git tree '/etc/nixos/nix-conf' is dirty
error: builder for '/nix/store/9s9x9gwdd83jaq6n6kfh4ls2frm304fj-ebusd-24.1.drv' failed with exit code 2;
       last 25 log lines:
       > [ 88%] Building CXX object src/ebusd/CMakeFiles/ebusd.dir/main_args.cpp.o
       > [ 90%] Building CXX object src/ebusd/CMakeFiles/ebusd.dir/mqtthandler.cpp.o
       > [ 93%] Building CXX object src/ebusd/CMakeFiles/ebusd.dir/mqttclient.cpp.o
       > [ 95%] Building CXX object src/ebusd/CMakeFiles/ebusd.dir/mqttclient_mosquitto.cpp.o
       > [ 97%] Building CXX object src/ebusd/CMakeFiles/ebusd.dir/knxhandler.cpp.o
       > [100%] Linking CXX executable ebusd
       > [100%] Built target ebusd
       > buildPhase completed in 31 seconds
       > Running phase: installPhase
       > install flags: -j2 SHELL=/nix/store/8vpg72ik2kgxfj05lc56hkqrdrfl8xi9-bash-5.2p37/bin/bash install
       > [  4%] Built target knx
       > [ 23%] Built target utils
       > [ 30%] Built target ebuscontrib
       > [ 58%] Built target ebus
       > [ 65%] Built target ebuspicloader
       > [ 69%] Built target ebusctl
       > [100%] Built target ebusd
       > Install the project...
       > -- Install configuration: "Release"
       > CMake Error at cmake_install.cmake:54 (file):
       >   file cannot create directory: /etc/ebusd.  Maybe need administrative
       >   privileges.
       >
       >
       > make: *** [Makefile:100: install] Error 1
       For full logs, run 'nix log /nix/store/9s9x9gwdd83jaq6n6kfh4ls2frm304fj-ebusd-24.1.drv'.
error: 1 dependencies of derivation '/nix/store/fmly7fl62f79k7r1qqr2qwc7dk43m8dg-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/92hnv1n64pba1np37wmkawvqag8k01si-unit-ebusd.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xk96ga6cymffm5m6z0vga2f8whpmpyny-nixos-system-nhtpc-24.11.20250320.7105ae3.drv' failed to build
```
