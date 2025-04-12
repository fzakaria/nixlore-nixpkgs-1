From: "jicksaw" <jicksaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nrfutil: fails to start on NixOS
Date: Sat, 12 Apr 2025 19:13:10 +0000
Message-ID: <398197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398197
X-GitHub-Login: jicksaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Running the nrfutil command gives the output:
```
$ nix-shell -p nrfutil --command nrfutil
Could not start dynamically linked executable: /nix/store/z1za4z9wi71n264vygqgkfh16f9wj82h-nrfutil-7.13.0/bin/nrfutil
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

### Steps to reproduce

1. Run nrfutil

### Expected behaviour

nrfutil doesn't run into NixOS's stub ELF loader

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

nrfutil is a wrapper that executes .nrfutil-wrapped. Doing ldd on the binary itself results in:
```
$ ldd /nix/store/z1za4z9wi71n264vygqgkfh16f9wj82h-nrfutil-7.13.0/bin/.nrfutil-wrapped
	linux-vdso.so.1 (0x000076358586b000)
	libz.so.1 => not found
	libgcc_s.so.1 => /nix/store/m2047a1xwgblgkrnbxz0yilkaqfrbf2b-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 (0x0000763585837000)
	libpthread.so.0 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libpthread.so.0 (0x0000763585832000)
	libm.so.6 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libm.so.6 (0x0000763584317000)
	libdl.so.2 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libdl.so.2 (0x000076358582d000)
	libc.so.6 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6 (0x0000763584000000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x000076358586d000)
```

/lib64/ld-linux-x86-64.so.2 is linked to the stub-ld giving the error message.

My understanding is that the binary uses the stub ELF loader since it's only wrapped, not patched. nrfutil can download extra programs, which would also have to be patched.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.1-zen1, NixOS, 25.05 (Warbler), 25.05pre781462.f675531bc7e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"emacs-overlay, home-manager, nixos"`
 - channels(jck): `""`
 - nixpkgs: `/nix/store/a4mm2z8dvsc98lixg0qnz18358xiryf4-nixos/nixos`

### Notify maintainers

@h7x4 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398197
