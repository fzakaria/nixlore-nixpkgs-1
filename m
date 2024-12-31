From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lvm2: incorrect profile subdir
Date: Tue, 31 Dec 2024 18:05:04 +0000
Message-ID: <369732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369732
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

In the lvm2 package there is an issue with the used profile scripts directory: by default, lvm2 will create profiles in the `/etc/profile` directory but I don't really know why it does this since it is not conform to any shell I know, `/etc/profile` is supposed to be a file and not a directory. As a result, the `lvm2.out` output path has a `etc/profile` directory with the provided scripts.

This causes an issue on my end with `buildFHSEnv` when lvm2 is in the inputs because it fails to write its `/etc/profile` script as it already is a directory created by lvm2 (sorry if I'm not clear). I don't know if this issue causes any other problem for someone else.

My guess would be to use the `--with-default-profile-subdir` configure flag and set that option to `profile.d` so the collision doesn't happen, but again I don't know the implications.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Build the `lvm2.out` derivation
2. A directory `$out/etc/profile` is created and contains files

To actually reproduce my issue:

1. Write a derivation using buildFHSEnv with lvm2 in the inputs
2. Build that derivation

You will get the following error:
```
xxx-fhsenv-rootfs> Error: When symlinking "/nix/store/q3mwqjyrcpnwgrbhczj6nzyg45gxly35-xxx-fhsenv-profile/etc/profile" to "/nix/store/adckqxnflb5qn385yjryyn3zxshywsrm-xxx-fhsenv-rootfs/etc/profile"
xxx-fhsenv-rootfs> Caused by:
xxx-fhsenv-rootfs>     File exists (os error 17)
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.64, NixOS, 24.11 (Vicuna), 24.11.20241213.314e12b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0xbni69flk8380w0apw4h640n37wn1i9-source`

## Notify maintainers

@7c6f434c @ajs124

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369732
