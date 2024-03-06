From: "xdavidel" <xdavidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cutter
Date: Wed, 06 Mar 2024 14:15:12 +0000
Message-ID: <293783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293783
X-GitHub-Login: xdavidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. using nix flakes (nixpkgs rev = 43d259f8d726113fac056e8bb17d5ac2dea3e0a8)
2. include anywhere as a package. for example:
```nix
  environment.systemPackages = with pkgs; [
    cutter
  ];
```3. nix build --flake .#WHATEVER

### Build log
```sh
error: builder for '/nix/store/6sy6cgnmsy4b321xmsvja6xw8k74zyjk-cutter-2.3.2.drv' failed with exit code 2;
       last 10 log lines:
       >   200 |                         for (int j = 0; j < bz.size; j++) {
       >       |                                         ~~^~~~~~~~~
       > [ 97%] Building CXX object src/CMakeFiles/Cutter.dir/Cutter_autogen/2XZV5IYNBF/qrc_native.cpp.o
       > [ 98%] Building CXX object src/CMakeFiles/Cutter.dir/Cutter_autogen/CHD5FKCWUD/qrc_dark.cpp.o
       > [ 98%] Building CXX object src/CMakeFiles/Cutter.dir/Cutter_autogen/4ACJYSGXQP/qrc_midnight.cpp.o
       > [ 99%] Building CXX object src/CMakeFiles/Cutter.dir/Cutter_autogen/NWLCJBWTY4/qrc_light.cpp.o
       > make[2]: *** [src/CMakeFiles/Cutter.dir/build.make:2560: src/CMakeFiles/Cutter.dir/widgets/GraphvizLayout.cpp.o] E
rror 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:103: src/CMakeFiles/Cutter.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/6sy6cgnmsy4b321xmsvja6xw8k74zyjk-cutter-2.3.2.drv'.
```
### Additional context

Happen just after updating nixpkgs - was on rev f3a93440fbfff8a74350f4791332a19282cc6dc8

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293783
