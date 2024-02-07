From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `image.repart` is not reproducible
Date: Wed, 07 Feb 2024 11:22:44 +0000
Message-ID: <286969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286969
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
When building images with the `image.repart` builder, `systemd-repart` is being [invoked](https://github.com/NixOS/nixpkgs/blob/5ef42fcd84b2baa16f43554f1c1f1d614e23ef9a/nixos/modules/image/repart-image.nix#L90) in it's own namespace (through `unshare`) and while being in a `fakeroot`. While I'm not too familiar with both of the tools, this somehow, presumably by `unshare`, causes `systemd-repart` to not being supplied with the environment variables from the `stdenv` the rest of the package is built in, specifically [`SOURCE_DATE_EPOCH`](https://github.com/NixOS/nixpkgs/blob/30a56f974ccb04305a54358f05731e22e3bc3758/pkgs/stdenv/generic/setup.sh#L393) and [`TZ`](https://github.com/NixOS/nixpkgs/blob/30a56f974ccb04305a54358f05731e22e3bc3758/pkgs/stdenv/generic/setup.sh#L763), which cause the built image to not be reproducible, as timestamps are included.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build the same derivation using `image.repart` on 2 separate machines, ideally with different timezones.
2. Compare them with `vbindiff` or other tooling, and notice that timestamps (e.g. in `squashfs` filesystems) differ.

### Expected behavior
The environment being passed over to `systemd-repart`.

### Additional context
The specific reproducibility issue I ran into is solved by invoking `systemd-repart` as follows, but I think the more correct fix would be passing the whole environment over. If trying to do so by passing the whole outer `env`, this causes errors, presumably caused by the Nix store paths being unable to resolve in the new environment.

My dirty fix:
```diff
--- nixos/modules/image/repart-image.nix        2024-02-07 12:18:38.222260926 +0100
+++ nixos/modules/image/repart-image-fix.nix    2024-02-07 12:18:24.862099182 +0100
@@ -87,7 +87,7 @@
   cd $out
 
   echo "Building image with systemd-repart..."
-  unshare --map-root-user fakeroot systemd-repart \
+  unshare --map-root-user fakeroot env SOURCE_DATE_EPOCH=0 TZ=UTC systemd-repart \
     --dry-run=no \
     --empty=create \
     --size=auto \
```
I would like to create a proper fix for this, but I'm unsure about how we would want to pass the right bits of the environment here exactly.

### Notify maintainers
@nikstur
@jmbaur

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.3, NixOS, 24.05 (Uakari), 24.05.20240205.4b1aab2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286969
