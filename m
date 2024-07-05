From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Bug] Containers/toolbox seems broken
Date: Fri, 05 Jul 2024 12:30:18 +0000
Message-ID: <324804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324804
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Toolbox tools seems to be broken cannot delete or edit images/containers nor start them, the tool seems to be in an non usable state.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use toolbox, download a container
2. Switch from podman to docker for containers in nixos configuration
3. Reboot
4. Switch back to podman
5. See the issue hopefully

### Expected behavior
Toolbox shouldn't break

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Debug output :
```
❯ toolbox rmi 55260e28f0c4 bd0261c7a459 4b5058e5e55f --verbose                                                DEBU Running as real user ID 1000
DEBU Resolved absolute path to the executable as /nix/store/dgardm12vdc14dzsk4h0zjj04vdrc8zx-toolbox-0.0.99.3/bin/toolbox
DEBU Running on a cgroups v2 host
DEBU Checking if /etc/subgid and /etc/subuid have entries for user kenshin
DEBU Validating sub-ID file /etc/subuid
DEBU Validating sub-ID file /etc/subgid
DEBU TOOLBOX_PATH is /nix/store/dgardm12vdc14dzsk4h0zjj04vdrc8zx-toolbox-0.0.99.3/bin/toolbox
DEBU Migrating to newer Podman
DEBU Toolbox config directory is /home/kenshin/.config/toolbox
DEBU Current Podman version is 5.0.3
DEBU Creating runtime directory /run/user/1000/toolbox
DEBU Old Podman version is 5.0.3
DEBU Migration not needed: Podman version 5.0.3 is unchanged
DEBU Setting up configuration
DEBU Setting up configuration: file /etc/containers/toolbox.conf not found
DEBU Setting up configuration: file /home/kenshin/.config/containers/toolbox.conf not found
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
Error: loading primary layer store data: 1 error occurred:
        * deleting layer "21246c9766d5524c1cf78e884443e7740b3c6a0b1eda1489972388985f894138": openfdat /home/kenshin/.local/share/containers/storage/overlay/21246c9766d5524c1cf78e884443e7740b3c6a0b1eda1489972388985f894138: permission denied


Error: failed to inspect image 55260e28f0c4
Error: bd0261c7a459: image not known
Error: failed to inspect image bd0261c7a459
Error: 4b5058e5e55f: image not known
Error: failed to inspect image 4b5058e5e55f
```
Maybe a relevant error :
```
Error: loading primary layer store data: 1 error occurred:
        * deleting layer "21246c9766d5524c1cf78e884443e7740b3c6a0b1eda1489972388985f894138": openfdat /home/kenshin/.local/share/containers/storage/overlay/21246c9766d5524c1cf78e884443e7740b3c6a0b1eda1489972388985f894138: permission denied
```
### Notify maintainers

@urandom2

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.05 (Uakari), 24.05.2411.706eef542dec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"agenix, home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324804
