From: "i11010520" <i11010520@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: swift (now zig)
Date: Sun, 03 Nov 2024 02:12:13 +0000
Message-ID: <353261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353261
X-GitHub-Login: i11010520
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix registry list: global flake:nixpkgs github:NixOS/nixpkgs/nixpkgs-unstable
2. nix flake update
3. home-manager switch

### Build log
```
[1/34/66 built, 266 copied (4012.8 MiB), 648.1 MiB DL] building swift-5.8 (buildPhase): clang-15: warning: overriding '-mmacos-ver
error: builder for '/nix/store/lwkj9z9rfs2c6zgz20ig0s3wh0h6k6jr-Yams.drv' failed with exit code 1;
       last 25 log lines:
       >
       >     "/nix/store/m4hcy0jmhdn74biq6nzn0p489yc8ix0s-swift-wrapper-5.8/bin/swiftc"
       >
       >   is not able to compile a simple test program.
       >
       >
       >   It fails with the following output:
       >
       >     Change Dir: '/tmp/nix-build-Yams.drv-0/Yams-f47ba48/_build/CMakeFiles/CMakeScratch/TryCompile-vtDYS6'
       >
       >     Run Build Command(s): /nix/store/376q3c4b1y8s6fnyk4q9vl96pqcfs9zh-ninja-1.12.1/bin/ninja -v cmTC_a4a84
       >     [1/2] /nix/store/m4hcy0jmhdn74biq6nzn0p489yc8ix0s-swift-wrapper-5.8/bin/swiftc -j 8 -num-threads 8 -c  -module-name cm
TC_a4a84 -incremental -output-file-map CMakeFiles/cmTC_a4a84.dir//output-file-map.json  /tmp/nix-build-Yams.drv-0/Yams-f47ba48/_bui
ld/CMakeFiles/CMakeScratch/TryCompile-vtDYS6/main.swift
       >     FAILED: CMakeFiles/cmTC_a4a84.dir/main.swift.o
       >     /nix/store/m4hcy0jmhdn74biq6nzn0p489yc8ix0s-swift-wrapper-5.8/bin/swiftc -j 8 -num-threads 8 -c  -module-name cmTC_a4a
84 -incremental -output-file-map CMakeFiles/cmTC_a4a84.dir//output-file-map.json  /tmp/nix-build-Yams.drv-0/Yams-f47ba48/_build/CMa
keFiles/CMakeScratch/TryCompile-vtDYS6/main.swift
       >     ninja: build stopped: subcommand failed.
       >
       >
       >
       >
       >
       >   CMake will not be able to correctly generate this project.
       > Call Stack (most recent call first):
       >   CMakeLists.txt:6 (project)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix-store -l /nix/store/lwkj9z9rfs2c6zgz20ig0s3wh0h6k6jr-Yams.drv'.
error: 1 dependencies of derivation '/nix/store/wawzq23glmxa82cmxdk0fsm42cmn6cca-swift-driver.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cv57wvwlc9qxzv4ybyn4hfc0mfxdjh5i-swiftpm-bootstrap-5.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fpmadmhla08a82608f7sgswkhpcryrry-swiftpm-5.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yfa6hk0pxhi0pvi5hshln1rin5rh8zy7-swift-driver-5.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d73j9hlv1rxlihah9nlj206ms2nqakg7-xcodes-1.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7020lcv7jvg0x2h3jh65pjn5y41g2rxi-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hx47hihip4cs5v2ni9qcjhpylwr4w1ir-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fsd9dwyzn7nsrhwdprgw3vzkkhwq7x7s-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5a929ijqp22vr8yg621n5169zz09kap4-home-manager-generation.drv' failed to build

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@dduan @stephank @trepetti ...
(from search.nixos.org)

### Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
error:
       … while calling the 'import' builtin
         at «string»:1:18:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) 
]; } ""
             |                  ^

       … while realising the context of a path

       … while calling the 'findFile' builtin
         at «string»:1:25:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) 
]; } ""
             |                         ^

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353261
