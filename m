From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hub
Date: Tue, 24 Oct 2023 17:24:11 +0000
Message-ID: <263190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263190
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Check out the latest `release-23.05` branch. Tested on 04f431fe64a5ba8ff129cbbbfec489cfe903982c.
2. Build the `hub` attribute: `nix build .#hub`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/k6xc0dna7nbzblc3pc1vhrfpicijf0s3-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/wrjvv6h7cddcwhlwg3w3590964m26m1m-3036.patch
patching file etc/hub.fish_completion
applying patch /nix/store/0a67g12ijyjmmg01sw04mpkw6xdwp7vm-2948.patch
patching file etc/hub.bash_completion.sh
patching script interpreter paths in script/
script/github-release: interpreter directive changed from "#!/bin/bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
script/docker: interpreter directive changed from "#!/bin/bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
script/bootstrap: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
script/test: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
script/changelog: interpreter directive changed from "#!/bin/bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
script/publish-release: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
script/get: interpreter directive changed from "#!/bin/bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
script/cross-compile: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
script/version: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
script/build: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
script/tag-release: interpreter directive changed from "#!/bin/bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
script/ruby-test: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
script/coverage: interpreter directive changed from "#!/bin/bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
script/package: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/q0l990ga8fly926kc4sw5svjf12zfscf-bash-5.2-p15/bin/bash"
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage .
Building subPackage ./cmd
Building subPackage ./commands
Building subPackage ./coverage
Building subPackage ./fixtures
Building subPackage ./git
Building subPackage ./github
Building subPackage ./internal/assert
Building subPackage ./md2roff
Building subPackage ./md2roff-bin
Building subPackage ./ui
Building subPackage ./utils
Building subPackage ./version
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
ok  	github.com/github/hub/v2/cmd	0.073s
ok  	github.com/github/hub/v2/commands	0.876s
ok  	github.com/github/hub/v2/git	0.645s
2023/10/24 17:11:27 Unable to listen on unix-socket: listen unix /tmp/hub-go.sock: bind: address already in use
FAIL	github.com/github/hub/v2/github	0.229s
FAIL
```
### Additional context

This does not happen on the master branch.

I did a bisect between bd1cde45c77891214131cbbea5b1203e485a9d51 (the commit currently on my system) and 04f431fe64a5ba8ff129cbbbfec489cfe903982c the current HEAD of release-23.05. The first bad commit is 52d2d1a2c6564e5a1e937d3f1d40c5a4c69ac6d1. The commit looked odd to be the first bad commit but I did manually verify that the `52d2d1a2c6564e5a1e937d3f1d40c5a4c69ac6d1~` builds but `52d2d1a2c6564e5a1e937d3f1d40c5a4c69ac6d1` does not.
```git
52d2d1a2c6564e5a1e937d3f1d40c5a4c69ac6d1 is the first bad commit
commit 52d2d1a2c6564e5a1e937d3f1d40c5a4c69ac6d1
Author: Yaya <github@uwu.is>
Date:   Wed Sep 13 13:57:10 2023 +0000

    curl: apply patch for CVE-2023-38039

    https://curl.se/docs/CVE-2023-38039.html

    Fixes CVE-2023-38039

 pkgs/tools/networking/curl/CVE-2023-38039.patch | 211 ++++++++++++++++++++++++
 pkgs/tools/networking/curl/default.nix          |   5 +-
 2 files changed, 215 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/networking/curl/CVE-2023-38039.patch
bisect found first bad commit
```
### Notify maintainers

@globin @yayayayaka

### Metadata

I can only reproduce this on my M2 macOS. My x86_64 NixOS machine builds hub just fine.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.0.0, macOS 14.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/id5s3h7l3rasmh6xbjjglias5qvrm0p0-f0chpxi1m43f8l7r9xq7yq45ldjpws46-nixpkgs-patched-bd1cde4`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263190
