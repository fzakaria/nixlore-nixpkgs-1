From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: epson-escpr2
Date: Wed, 20 Dec 2023 20:46:49 +0000
Message-ID: <275717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275717
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
use the current package epson-espr2 package and try to build

### Build log
The part from the log that seems to be interesting is this part

```
Running phase: configurePhase
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/2ishn1q3c9qk9p5ax4j2y4rk0yqh09gj-busybox-1.36.1/bin/sh"
stat: unrecognized option '--printf'
BusyBox v1.36.1 () multi-call binary.
```

### Additional context
It looks like the issue might be related to a change from 3 days ago. The last time the channel was working for me was on 11th of September. Also the change indicates a switch from busybox to rpm and cpio. Would still consider myself a novice in nix but from the logs I think a correlation might be plausible

### Notify maintainers
@Shawn8901 I hope it's ok to mention you here. Don't know if you are the maintainer but sice the most recent change was from you, you might have a little more insight in the topic.

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.5, NixOS, 24.05 (Uakari), 24.05pre557885.666fc80e7b2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275717
