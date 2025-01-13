From: "javierhonduco" <javierhonduco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elfutils: Error linking libraries against `elfutils` with `undefined symbol: eu_search_tree_init`
Date: Mon, 13 Jan 2025 18:26:07 +0000
Message-ID: <373516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373516
X-GitHub-Login: javierhonduco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Statically linking an application against `elfutils` fails with `error: undefined symbol: eu_search_tree_init`. 

### Steps to reproduce

This can be easily reproduced in my application. Apologies that it's not, erm, minimal:

- `git clone https://github.com/javierhonduco/lightswitch`
- `cd lightswitch && nix flake update`
- `nix build`

This seems to be this bug reported upstream https://sourceware.org/bugzilla/show_bug.cgi?id=32293. I don't think a new version that has this bugfix as been released.

### Expected behaviour

Linking should succeed

### Screenshots

_No response_

### Relevant log output

```console
>   = note: rust-lld: error: undefined symbol: eu_search_tree_fini
       >           >>> referenced by elf_end.o:(elf_end) in archive /build/nzfk4l14s8c77zjgxyywy81giryzs6mh-source/target/release/deps/liblibbpf_sys-f6e8a042e99e77a3.rlib
       >           
       >           rust-lld: error: undefined symbol: eu_search_tree_init
       >           >>> referenced by elf_begin.o:(file_read_elf) in archive /build/nzfk4l14s8c77zjgxyywy81giryzs6mh-source/target/release/deps/liblibbpf_sys-f6e8a042e99e77a3.rlib
       >           >>> referenced by elf_begin.o:(file_read_elf) in archive /build/nzfk4l14s8c77zjgxyywy81giryzs6mh-source/target/release/deps/liblibbpf_sys-f6e8a042e99e77a3.rlib
       >           collect2: error: ld returned 1 exit status
       >           
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7-200.fc40.x86_64, Fedora Linux, 40 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/qpjsygnxp61armwi0rhk3yw7wygc27ch-source`


### Notify maintainers

@r-burns 

### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373516
