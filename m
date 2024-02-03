From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild --specialisation fails when used in conjunction with --build-host and --target-host
Date: Sat, 03 Feb 2024 14:03:05 +0000
Message-ID: <286066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286066
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running `nixos-rebuild --target-host app.example.com --specialisation myspec` works correctly, but running `nixos-rebuild --target-host app.example.com --build-host app.example.com --specialisation myspec` fails with an error:

```
$ ssh -o StrictHostKeyChecking=no -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.ck0pkf/ssh-%n -o ControlPersist=60 root@app.example.com nix-store -r /nix/store/zhr4ia0b782yc13xqbqhp4wnksm9yrl5-nixos-system-app-example-23.11.20240131.53fbe41.drv --verbose
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
$ ssh -o StrictHostKeyChecking=no -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.ck0pkf/ssh-%n -o ControlPersist=60 root@app.example.com nix-env -p /nix/var/nix/profiles/system --set /nix/store/c7yinghibhijziszz6l0h466gj8rnggl-nixos-system-app-example-23.11.20240131.53fbe41
Using systemd-run to switch configuration.
error: specialisation not found: myspec

```

I think that’s because of this check: https://github.com/NixOS/nixpkgs/blob/88e3ac79cb08011d02518df0bd29b0ad8ed5372c/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L794

This checks that the `switch-to-configuration` script exists *locally*, which isn’t the case when building and deploying remotely (ie. using both `--build-host` and `--target-host`). I tried removing the check and `nixos-rebuild` ran without issues.

Maybe we should use a different check (eg. running `test -a` through SSH in case of a remote target) to make sure we always check the existence of the switch-to-configuration script on the target host?

### Expected behavior
The rebuild works correctly on the remote host and switches the target host to the given specialisation.

### Screenshots
N/A

### Notify maintainers

@Profpatsch 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.73-hardened1, NixOS, 23.11 (Tapir), 23.11.20240120.1b64fc1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(sephi): `""`
 - channels(root): `"nixos-23.05, nixos-hardware, nixos-unstable, taxi"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286066
