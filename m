From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-info: incorrect sandbox detection.
Date: Tue, 19 Dec 2023 09:32:55 +0000
Message-ID: <275368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275368
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `nix-info -m` on the system that does not support sandboxing and has this sandboxing config in nix.conf:
```
sandbox = true
sandbox-fallback = false
```
leads to the false-positive sandboxing report:
```
[user@system:~]$ docker run -it nixos/nix:latest
bash-5.2# echo "sandbox = true" >> /etc/nix/nix.conf
bash-5.2# echo "sandbox-fallback = false" >> /etc/nix/nix.conf
bash-5.2# nix-shell -p nix-info --run "nix-info -m"
these 21 paths will be fetched (56.37 MiB download, 264.18 MiB unpacked):
...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-1057-oem`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
### Steps To Reproduce
1. Run `nixos/nix:latest` docker unprivileged container.
2. Append `sandbox = true` and `sandbox-fallback = false` lines to the `/etc/nix/nix.conf`
3. Run `nix-shell -p nix-info --run "nix-info -m"`

### Expected behavior
`nix-info -m` will report that sandboxing is not working in unprivileged container.

### Additional context
I think that root of the issue is this logic: https://github.com/NixOS/nixpkgs/blob/150f83621c32f597e700e8560f63daf2e0090996/pkgs/tools/nix/info/info.sh#L132-L137
Since both builds fails on system with sandbox fallback disabled:
```
runner@test-8865b585-zzdnd:/$ nix-build --no-out-link -E 'import <nixpkgs/pkgs/tools/nix/info/sandbox.nix>'; echo $?
this derivation will be built:
  /nix/store/sfhvcxfky1cn9x1952wyyj7la3zb3glm-diagnostics-sandbox.drv
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
error: this system does not support the kernel namespaces that are required for sandboxing; use '--no-sandbox' to disable sandboxing
1
runner@test-8865b585-zzdnd:/$ nix-build --no-out-link -E 'import <nixpkgs/pkgs/tools/nix/info/relaxedsandbox.nix>'; echo $?
this derivation will be built:
  /nix/store/z3cgqai8nbrnmwxfzy0cmc042mv4dkfi-diagnostics-sandbox.drv
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
error: derivation '/nix/store/z3cgqai8nbrnmwxfzy0cmc042mv4dkfi-diagnostics-sandbox.drv' has '__noChroot' set, but that's not allowed when 'sandbox' is 'true'
1
```
nix-info consider that sandbox enabled.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-1057-oem`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275368
