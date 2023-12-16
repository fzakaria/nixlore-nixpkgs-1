From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux/jitterentropy_rng: module doesn't load in stage 1(?)
Date: Sat, 16 Dec 2023 12:04:49 +0000
Message-ID: <274709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274709
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`jitterentropy_rng` module doesn't load or at least shows that it doesn't.

Was happening for quite a long time now but once I saw that it persists between multiple 6.1 LTS bumps and also now, after I updated to 6.6 - I'm reporting this.

What's weird is that after booting I can without problems modprobe/insmod it.

### Steps To Reproduce

```
# jitterentropy
boot.initrd.kernelModules = [ "jitterentropy_rng" ];
services.jitterentropy-rngd.enable = true;
```

### Additional context

```
[    2.194802] stage-1-init: [Thu Dec 14 11:37:11 UTC 2023] loading module jitterentropy_rng...
[    2.216668] stage-1-init: [Thu Dec 14 11:37:11 UTC 2023] modprobe: ERROR: could not insert 'jitterentropy_rng': Unknown symbol in module, or unknown parameter (see dmesg)
```

Nothing else related is in dmesg, just this thing from stage-1-init.

### Notify maintainers

idk, @K900?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.7, NixOS, 24.05 (Uakari), 24.05.20231214.bf53c2b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/31mhqv64siz398zxcg4mjnnqh2rw0rf6-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274709
