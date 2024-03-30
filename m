From: "stefanidzedev" <stefanidzedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Authy
Date: Sat, 30 Mar 2024 14:52:50 +0000
Message-ID: <300252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300252
X-GitHub-Login: stefanidzedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *Authy*, stable or unstable channel

### Build log

```console
building '/nix/store/j7v7md0cp58li621jd36qk0f1xnkhzw2-H8ZpNgIoPyvmkgxOWw5MSzsXK1wRZiHn_21.snap.drv'...

trying https://api.snapcraft.io/api/v1/snaps/download/H8ZpNgIoPyvmkgxOWw5MSzsXK1wRZiHn_21.snap
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   205    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download H8ZpNgIoPyvmkgxOWw5MSzsXK1wRZiHn_21.snap from any mirror
error: builder for '/nix/store/j7v7md0cp58li621jd36qk0f1xnkhzw2-H8ZpNgIoPyvmkgxOWw5MSzsXK1wRZiHn_21.snap.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/kvlivs4myj4pwbifpl2qbmsx8l2brlym-authy-2.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lymka0ll326k2ndisknyyh1hp8iagknd-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/24q0x4gr5ikypwjs20h6099ilpc74l6x-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/adwwkvxi38hriz3pnqa6wgknxxkh51f5-nixos-system-nixos-23.11.5742.219951b495fc.drv' failed to build

```

### Additional context

No additional context, seems like the package of one of the dependencies was taken off snap for some reason

### Notify maintainers
Could not run `nix eval` for some reason...

### Metadata
```console
[stefanidze@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5541.56528ee42526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300252
