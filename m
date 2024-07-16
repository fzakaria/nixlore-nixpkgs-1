From: "jonocodes" <jonocodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: container toolbox not running
Date: Tue, 16 Jul 2024 13:25:16 +0000
Message-ID: <327654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327654
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install 'toolbox' package
2. Run 'toolbox' command:

>  toolbox
Error: failed to get the Podman version

4. So I install 'podman' package (which I should not have to since podman should be a toolbox dependency)

5. Run a toolbox command:

>  toolbox create --distro ubuntu --release 22.04
Error: invalid argument for '--release'

> toolbox create --distro ubuntu --verbose
DEBU Running as real user ID 1000
DEBU Resolved absolute path to the executable as /nix/store/dgardm12vdc14dzsk4h0zjj04vdrc8zx-toolbox-0.0.99.3/bin/toolbox
DEBU Running on a cgroups v2 host
DEBU Checking if /etc/subgid and /etc/subuid have entries for user jono
DEBU Validating sub-ID file /etc/subuid
DEBU Validating sub-ID file /etc/subgid
DEBU TOOLBOX_PATH is /nix/store/dgardm12vdc14dzsk4h0zjj04vdrc8zx-toolbox-0.0.99.3/bin/toolbox
DEBU Migrating to newer Podman
DEBU Toolbox config directory is /home/jono/.config/toolbox
DEBU Current Podman version is 5.0.3
DEBU Creating runtime directory /run/user/1000/toolbox
DEBU Old Podman version is 5.0.3
DEBU Migration not needed: Podman version 5.0.3 is unchanged
DEBU Setting up configuration
DEBU Setting up configuration: file /etc/containers/toolbox.conf not found
DEBU Setting up configuration: file /home/jono/.config/containers/toolbox.conf not found
DEBU Resolving image name
DEBU Distribution (CLI): ''
DEBU Image (CLI): ''
DEBU Release (CLI): ''
DEBU Resolved image name
DEBU Image: 'fedora-toolbox:34'
DEBU Release: '34'
DEBU Resolving container name
DEBU Container: ''
DEBU Image: 'fedora-toolbox:34'
DEBU Release: '34'
DEBU Resolved container name
DEBU Container: 'fedora-toolbox-34'
DEBU Resolving image name
DEBU Distribution (CLI): 'ubuntu'
DEBU Image (CLI): ''
DEBU Release (CLI): ''
Error: release not found for non-default distribution ubuntu

jono@dobro ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.39, NixOS, 24.05 (Uakari), 24.05.20240714.53e81e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/hkv63lvykwr520xf8yv2gcw3s78fjfpd-source`

### Expected behavior
I should be able to:
1. have toolbox run on first install without installing additional packages
2. use a different distro

### Notify maintainers

@urandom2

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.39, NixOS, 24.05 (Uakari), 24.05.20240714.53e81e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/hkv63lvykwr520xf8yv2gcw3s78fjfpd-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327654
