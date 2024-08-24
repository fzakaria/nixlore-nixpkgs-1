From: "thomasdziedzic-calmwave" <thomasdziedzic-calmwave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ruby3.1-grpc-1.56.2
Date: Sat, 24 Aug 2024 22:49:00 +0000
Message-ID: <337110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337110
X-GitHub-Login: thomasdziedzic-calmwave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. `mkdir /tmp/vagrant-issue && cd /tmp/vagrant-issue`
2. `devbox init`
3. `devbox shell`
4. `DEVBOX_DEBUG=1 devbox add vagrant --platform aarch64-darwin`
```
time=2024-08-24T17:32:03.397-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/devbox/dir.go:22 msg="finding devbox config" path=""
time=2024-08-24T17:32:03.398-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/devbox/dir.go:66 msg="finding devbox config" dir=/private/tmp/vagrant-issue
time=2024-08-24T17:32:03.398-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/devbox/dir.go:22 msg="finding devbox config" path=""
time=2024-08-24T17:32:03.398-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/devbox/dir.go:66 msg="finding devbox config" dir=/private/tmp/vagrant-issue
time=2024-08-24T17:32:03.444-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/nix/nix.go:337 msg="nix --version --debug output" out="nix (Nix) 2.18.1\nSystem type: aarch64-darwin\nAdditional system types: x86_64-darwin\nFeatures: gc, signed-caches\nSystem configuration file: /etc/nix/nix.conf\nUser configuration files: /Users/thomas/.config/nix/nix.conf:/etc/xdg/nix/nix.conf\nStore directory: /nix/store\nState directory: /nix/var/nix\nData directory: /nix/store/0pbq6wzr2f1jgpn5212knyxpwmkjgjah-nix-2.18.1/share\n"
time=2024-08-24T17:32:03.445-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/nix/command.go:60 msg="nix command starting" cmd.args="nix --extra-experimental-features ca-derivations --option experimental-features 'nix-command flakes fetch-closure' eval --impure --raw --expr builtins.currentSystem" cmd.path=/nix/var/nix/profiles/default/bin/nix
time=2024-08-24T17:32:03.477-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/nix/command.go:67 msg="nix command exited" cmd.args="nix --extra-experimental-features ca-derivations --option experimental-features 'nix-command flakes fetch-closure' eval --impure --raw --expr builtins.currentSystem" cmd.path=/nix/var/nix/profiles/default/bin/nix cmd.pid=78006 cmd.code=0 cmd.dur=32.509334ms
time=2024-08-24T17:32:03.477-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/devbox/dir.go:22 msg="finding devbox config" path=""
time=2024-08-24T17:32:03.477-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/devbox/dir.go:66 msg="finding devbox config" dir=/private/tmp/vagrant-issue
time=2024-08-24T17:32:03.764-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/nix/command.go:60 msg="nix command starting" cmd.args="nix --extra-experimental-features ca-derivations --option experimental-features 'nix-command flakes fetch-closure' store ping --store daemon --json" cmd.path=/nix/var/nix/profiles/default/bin/nix
time=2024-08-24T17:32:03.830-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/nix/command.go:67 msg="nix command exited" cmd.args="nix --extra-experimental-features ca-derivations --option experimental-features 'nix-command flakes fetch-closure' store ping --store daemon --json" cmd.path=/nix/var/nix/profiles/default/bin/nix cmd.pid=78008 cmd.code=0 cmd.dur=65.681791ms
time=2024-08-24T17:32:03.830-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/devbox/providers/nixcache/setup.go:86 msg="nixcache: running setup: first time setup"
Info: Adding package "vagrant@latest" to devbox.json
Info: Added platform aarch64-darwin to package vagrant@latest
time=2024-08-24T17:32:03.947-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/nix/command.go:60 msg="nix command starting" cmd.args="nix --extra-experimental-features ca-derivations --option experimental-features 'nix-command flakes fetch-closure' path-info --offline --json /nix/store/af19s7bgh515jz5kdjdq4ppq4pp953rh-vagrant-2.4.1" cmd.path=/nix/var/nix/profiles/default/bin/nix
time=2024-08-24T17:32:04.005-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/nix/command.go:67 msg="nix command exited" cmd.args="nix --extra-experimental-features ca-derivations --option experimental-features 'nix-command flakes fetch-closure' path-info --offline --json /nix/store/af19s7bgh515jz5kdjdq4ppq4pp953rh-vagrant-2.4.1" cmd.path=/nix/var/nix/profiles/default/bin/nix cmd.pid=78013 cmd.code=0 cmd.dur=57.639666ms
Info: Installing the following packages to the nix store: vagrant@latest
time=2024-08-24T17:32:04.006-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/nix/command.go:73 msg="nix command starting" cmd.args="nix --extra-experimental-features ca-derivations --option experimental-features 'nix-command flakes fetch-closure' build --impure --no-link 'github:NixOS/nixpkgs/0cb2fd7c59fed0cd82ef858cbcbdb552b9a33465#vagrant'" cmd.path=/nix/var/nix/profiles/default/bin/nix
error: builder for '/nix/store/mmd15wgwc6b5zwjkhm27ijx076xxxd2x-ruby3.1-grpc-1.56.2.drv' failed with exit code 1;
       last 10 log lines:
       > void Init_grpc_channel() {
       >                       ^
       >                        void
       > 66 warnings and 1 error generated.
       > make: *** [Makefile:249: rb_channel.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/a8ffdzwayv6czp0p0ga9lq2l022l4n4r-ruby3.1-grpc-1.56.2/lib/ruby/gems/3.1.0/gems/grpc-1.56.2 for inspection.
       > Results logged to /nix/store/a8ffdzwayv6czp0p0ga9lq2l022l4n4r-ruby3.1-grpc-1.56.2/lib/ruby/gems/3.1.0/extensions/arm64-darwin-23/3.1.0/grpc-1.56.2/gem_make.out
       For full logs, run 'nix-store -l /nix/store/mmd15wgwc6b5zwjkhm27ijx076xxxd2x-ruby3.1-grpc-1.56.2.drv'.
error: 1 dependencies of derivation '/nix/store/yl67bgd3rimbkxvivr46na3vi4zvz9qm-vagrant-2.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jswwznjfc23rhqx71bkx8ad2l7rrajfw-vagrant-2.4.1.drv' failed to build
time=2024-08-24T17:33:56.423-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/nix/command.go:80 msg="nix command exited" cmd.args="nix --extra-experimental-features ca-derivations --option experimental-features 'nix-command flakes fetch-closure' build --impure --no-link 'github:NixOS/nixpkgs/0cb2fd7c59fed0cd82ef858cbcbdb552b9a33465#vagrant'" cmd.path=/nix/var/nix/profiles/default/bin/nix cmd.pid=78017 cmd.code=1 cmd.dur=1m52.416679625s

Error: There was an error installing nix packages
source: nix: command error: nix --extra-experimental-features ca-derivations --option experimental-features 'nix-command flakes fetch-closure' build --impure --no-link 'github:NixOS/nixpkgs/0cb2fd7c59fed0cd82ef858cbcbdb552b9a33465#vagrant': exit code 1

time=2024-08-24T17:33:56.423-05:00 level=ERROR source=go.jetpack.io/devbox/internal/boxcli/midcobra/debug.go:68 msg="command error" stderr="" execid=51f86dabecf64e3d88b489178c3868fc stack=<nil>
time=2024-08-24T17:33:56.423-05:00 level=ERROR source=go.jetpack.io/devbox/internal/boxcli/midcobra/debug.go:70 msg="command error" execid=51f86dabecf64e3d88b489178c3868fc stack=<nil>
time=2024-08-24T17:33:56.423-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/devbox/dir.go:22 msg="finding devbox config" path=""
time=2024-08-24T17:33:56.423-05:00 level=DEBUG source=go.jetpack.io/devbox/internal/devbox/dir.go:66 msg="finding devbox config" dir=/private/tmp/vagrant-issue
```
### Build log

https://gist.github.com/thomasdziedzic-calmwave/954f4fd6f82c45d246e8e33bbfeaecab

### Additional context

1. os: macOS 14.6.1 (23G93)
2. cpu: Apple M1 Max

I did find a bug report with the exact same error message upstream at: https://github.com/grpc/grpc/issues/35148

I did try to use previous version of vagrant to see if they would work (they did not):

1. `devbox add vagrant@2.3.7 --platform aarch64-darwin` fails with a different compile time error.
2. `devbox add vagrant@2.2.19 --platform aarch64-darwin` fails with a nix error

### Notify maintainers

@tylerjl : [found in meta.maintainers](https://github.com/NixOS/nixpkgs/blob/cbdb6ac0e6389f89acd02e3dd0cd3090c67c1a0e/pkgs/development/tools/vagrant/default.nix#L119C39-L119C46)
@rvem : [found in git blame related to grpc in gemset.nix](https://github.com/NixOS/nixpkgs/blame/master/pkgs/development/tools/vagrant/gemset.nix#L143)

### Metadata
```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337110
