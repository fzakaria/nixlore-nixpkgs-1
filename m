From: "bonsairobo" <bonsairobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `wemux` package is missing `wemux.conf`
Date: Wed, 10 Jul 2024 08:33:11 +0000
Message-ID: <326056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326056
X-GitHub-Login: bonsairobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After installing `wemux`, I tried to run `wemux start` and nothing happened.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add `wemux` to the `environment.systemPackages` list. Install with `nixos-rebuild switch`.
2. Run `wemux start`
3. Observe that nothing happens.

### Expected behavior

`wemux start` is supposed to create and attach to a new tmux session.

### Additional context

I looked at the derivation and the resulting `/run/current-system/sw/bin/wemux` bash script. I believe the main issue is at this line:

```bash
# Load configuration options from /etc/wemux.conf
 [ -f /etc/wemux.conf ] && . /etc/wemux.conf
```

There is no such `/etc/wemux.conf` after installing the package. The derivation for this package attempts to rename some paths:

https://github.com/NixOS/nixpkgs/blob/655a58a72a6601292512670343087c2d75d859c1/pkgs/tools/misc/wemux/default.nix#L19C5-L21C42

But it apparently did not work for this configuration file.

To confirm my hypothesis, I hacked it into "working" by doing:

Copying the file [from here](https://github.com/zolrath/wemux/blob/master/wemux.conf.example) into `/etc/wemux.conf` and adding my user to the `host_list` seems to fix this.

### Notify maintainers

@bsima 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240701.00d80d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/j4jzjbr302cw5bl0n3pch5j9bh5qwmaj-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326056
