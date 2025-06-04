From: "theinhumaneme" <theinhumaneme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Bruno
Date: Wed, 04 Jun 2025 15:51:49 +0000
Message-ID: <413958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413958
X-GitHub-Login: theinhumaneme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I just ran a nixos-rebuild test --upgrade-all and I get the following error

I had no issues on the first install only on the upgrade I am facing the issue

kalyanm@ThinkPadT16 ~/nixos (main) [1]> sudo nixos-rebuild test --upgrade-all
unpacking 1 channels...
warning: Git tree '/home/kalyanm/nixos' is dirty
unpacking 1 channels...
building the system configuration...
warning: Git tree '/home/kalyanm/nixos' is dirty
error: builder for '/nix/store/1malpy68cdjcw7v3kaf6qwklrx1hif1l-bruno-2.4.0-npm-deps.drv' failed with exit code 127;
       last 6 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/syj5md6f7wmsfw2ri5lj8536787dwbm6-source
       > source root is source
       > Running phase: patchPhase
       > /nix/store/aq801xbgs98nxx3lckrym06qfvl8mfsf-stdenv-linux/setup: line 277: sponge: command not found
       > /nix/store/aq801xbgs98nxx3lckrym06qfvl8mfsf-stdenv-linux/setup: line 277: jq: command not found
       For full logs, run:
         nix log /nix/store/1malpy68cdjcw7v3kaf6qwklrx1hif1l-bruno-2.4.0-npm-deps.drv
error: 1 dependencies of derivation '/nix/store/bvcl73780idrbwcrjdvdivpss5nskxgw-bruno-2.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n8nvd3b9z7hs0rjxl5sl92c9p8qzblcw-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5aq3av88jb3jj7wvib1ba5cbrh31vgh5-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gslbyyl7r8hfz6rla22mr5djlswbjsnc-nixos-system-ThinkPadT16-25.05.20250602.10d7f8d.drv' failed to build
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file:///home/kalyanm/nixos#nixosConfigurations."ThinkPadT16".config.system.build.toplevel']' returned non-zero exit status 1.


### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/syj5md6f7wmsfw2ri5lj8536787dwbm6-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
/nix/store/aq801xbgs98nxx3lckrym06qfvl8mfsf-stdenv-linux/setup: line 277: sponge: command not found
/nix/store/aq801xbgs98nxx3lckrym06qfvl8mfsf-stdenv-linux/setup: line 277: jq: command not found
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.0-cachyos, NixOS, 25.05 (Warbler), 25.05.20250528.7282cb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/01635adignbizr4nyz5lpawkrxn4n4g8-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

@gepbird @kashw2 @lucasew @mattpolzin @redyf @water-sucks


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413958
