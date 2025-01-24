From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: debootstrap: unable to bootstrap, missing libmount and libselinux
Date: Fri, 24 Jan 2025 17:53:58 +0000
Message-ID: <376458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376458
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The installation scripts cannot mount bind directories in the container, as it doesn't find the `mount` binary

Indeed, when looking at the bootstrapped directory after, we can see that the "mount" binary doesn't work:

```
ldd directory/bin/mount
 linux-vdso.so.1 (0x00007ffc255ab000)
 libmount.so.1 => not found
 libselinux.so.1 => not found
 libc.so.6 => /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/libc.so.6 (0x00007fcda7f80000)
 /lib64/ld-linux-x86-64.so.2 => /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib64/ld-linux-x86-64.so.2 (0x00007fcda818a000)
```

And trying to execute it
```
Could not start dynamically linked executable: ./stable/bin/mount
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box.
```

### Steps to reproduce

Using a nix shell with unstable `nix shell nixpkgs/nixos-unstable#debootstrap`

Execute:
```
debootstrap stable directory
```
After extraction of the packages, it stops (silently)

When looking at `directory/debootstrap/debootstrap.log`, we can see:
`/nix/store/399a4mxmr78yxy6jgk7nsww343dhhaax-debootstrap-1.0.140/share/debootstrap/functions: line 1411: mount: command not found`

### Expected behaviour

Should work properly until the end

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 24.11 (Vicuna), 24.11.20250105.cbd8ec4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/g3jyakqb3ipnr6gz5rw10fb17ckr2z00-source`
```

### Notify maintainers

@MarcWeber 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376458
