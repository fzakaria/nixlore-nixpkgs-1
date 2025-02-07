From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discourse: Fails to build in `master` due to `ruby3.2-google-protobuf-4.27.2`
Date: Fri, 07 Feb 2025 23:04:27 +0000
Message-ID: <380220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380220
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

As of 867738f9e61218e552398d2b9e2a4cddb88a5c4f `pkgs.discourse` fails to build with:
```
error: builder for '/nix/store/5miblywc0wqfl4r5s36i8sl98r2sv3h7-ruby3.2-google-protobuf-4.27.2.drv' failed with exit code 1;
       last 25 log lines:
       > ERROR:  Error installing /nix/store/2xhbpnwrdhal90whgqxcmqb7pl5ih43w-google-protobuf-4.27.2.gem:
       >       ERROR: Failed to build gem native extension.
       >
       >     current directory: /nix/store/m4jzhlbk5hyc4dhy9viik3b49fg07jf7-ruby3.2-google-protobuf-4.27.2/lib/ruby/gems/3.2.0/gems/google-protobuf-4.27.2/ext/google/protobuf_c
       > /nix/store/yr5k8zjvsig3avalwax5cz2zk9zxvnij-ruby-3.2.6/bin/ruby extconf.rb
       > creating Makefile
       >
       > current directory: /nix/store/m4jzhlbk5hyc4dhy9viik3b49fg07jf7-ruby3.2-google-protobuf-4.27.2/lib/ruby/gems/3.2.0/gems/google-protobuf-4.27.2/ext/google/protobuf_c
       > make DESTDIR\= sitearchdir\=./.gem.20250207-3587816-kc8etc sitelibdir\=./.gem.20250207-3587816-kc8etc clean
       >
       > current directory: /nix/store/m4jzhlbk5hyc4dhy9viik3b49fg07jf7-ruby3.2-google-protobuf-4.27.2/lib/ruby/gems/3.2.0/gems/google-protobuf-4.27.2/ext/google/protobuf_c
       > make DESTDIR\= sitearchdir\=./.gem.20250207-3587816-kc8etc sitelibdir\=./.gem.20250207-3587816-kc8etc
       > compiling protobuf.c
       > compiling convert.c
       > compiling defs.c
       > defs.c: In function 'MethodDescriptor_initialize':
       > defs.c:1513:19: error: assignment to 'const upb_MethodDef *' from incompatible pointer type 'const upb_ServiceDef *' [-Wincompatible-pointer-types]
       >  1513 |   self->methoddef = (const upb_ServiceDef*)NUM2ULL(ptr);
       >       |                   ^
       > make: *** [Makefile:248: defs.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/m4jzhlbk5hyc4dhy9viik3b49fg07jf7-ruby3.2-google-protobuf-4.27.2/lib/ruby/gems/3.2.0/gems/google-protobuf-4.27.2 for inspection.
       > Results logged to /nix/store/m4jzhlbk5hyc4dhy9viik3b49fg07jf7-ruby3.2-google-protobuf-4.27.2/lib/ruby/gems/3.2.0/extensions/x86_64-linux/3.2.0/google-protobuf-4.27.2/gem_make.out
       For full logs, run 'nix log /nix/store/5miblywc0wqfl4r5s36i8sl98r2sv3h7-ruby3.2-google-protobuf-4.27.2.drv'.
error: 1 dependencies of derivation '/nix/store/wyss54w4zg6qmfszx4pihmsp6sxr73aj-discourse-ruby-env-3.3.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dfk5pvqsf6vimm1b2cm139qj8f0l2rrq-discourse-3.3.2.drv' failed to build
```

### Steps to reproduce

`nix build nixpkgs#discourse`

### Expected behaviour

It builds

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This appears to be fixed in https://github.com/protocolbuffers/protobuf/commit/0aa74497527c6656e073f2635019ebc2a946268c.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.51, NixOS, 24.11 (Vicuna), 24.11.20250204.030ba19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/f30jn7l0bf7a01qj029fq55i466vmnkh-source`


### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/380220
