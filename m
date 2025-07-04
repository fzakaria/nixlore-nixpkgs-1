From: "jalbstmeijer" <jalbstmeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dqlite: build fail with "conflicting types for 'float_t'; have 'double'"
Date: Fri, 04 Jul 2025 11:13:34 +0000
Message-ID: <422385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422385
X-GitHub-Login: jalbstmeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

As part of 'lxd.enable=true', dqlite gets installed/build resulting in errors like;
```
src/lib/serialize.h:40:16: error: conflicting types for 'float_t'; have 'double'
src/client/../lib/serialize.h:40:16: error: conflicting types for 'float_t'; have 'double'
```

### Steps to reproduce

enable LXD with 'lxd.enable=true' and run nixos-rebuild switch

### Expected behaviour

successful build

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/0kllz7nr9ag2d4vs7lbyqpa4gyrb7v3b-dqlite-1.18.1.drv' failed with exit code 2;
       last 25 log lines:
       > make: *** [Makefile:3215: src/libdqlite_la-command.lo] Error 1
       > In file included from src/gateway.h:11,
       >                  from src/conn.h:12,
       >                  from src/conn.c:1:
       > src/lib/serialize.h:40:16: error: conflicting types for 'float_t'; have 'double'
       >    40 | typedef double float_t;
       >       |                ^~~~~~~
       > In file included from /nix/store/05v1w86iss2qhfsfjldccibhsr3b0pvp-libuv-1.51.0-dev/include/uv.h:61,
       >                  from src/lib/transport.h:8,
       >                  from src/conn.h:10:
       > /nix/store/41pf3md9zgpda9kwh6rzn5kaddf7i0lp-glibc-2.40-66-dev/include/math.h:163:15: note: previous declaration of 'float_t' with type 'float_t' {aka 'float'}
       >   163 | typedef float float_t;
       >       |               ^~~~~~~
       > make: *** [Makefile:3222: src/libdqlite_la-conn.lo] Error 1
       > In file included from src/client/../message.h:4,
       >                  from src/client/protocol.c:10:
       > src/client/../lib/serialize.h:40:16: error: conflicting types for 'float_t'; have 'double'
       >    40 | typedef double float_t;
       >       |                ^~~~~~~
       > In file included from /nix/store/05v1w86iss2qhfsfjldccibhsr3b0pvp-libuv-1.51.0-dev/include/uv.h:61,
       >                  from src/client/../lib/serialize.h:7:
       > /nix/store/41pf3md9zgpda9kwh6rzn5kaddf7i0lp-glibc-2.40-66-dev/include/math.h:163:15: note: previous declaration of 'float_t' with type 'float_t' {aka 'float'}
       >   163 | typedef float float_t;
       >       |               ^~~~~~~
       > make: *** [Makefile:3208: src/client/libdqlite_la-protocol.lo] Error 1
       For full logs, run:
         nix log /nix/store/0kllz7nr9ag2d4vs7lbyqpa4gyrb7v3b-dqlite-1.18.1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/j95fcik6rzsydwips4m89dmlvfj9hg9y-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/422385
