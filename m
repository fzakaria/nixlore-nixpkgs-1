From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: granian: Unsupported system page size on aarch64
Date: Sat, 24 May 2025 16:06:23 +0000
Message-ID: <410572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410572
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After upgrading to 25.05 I've noticed paperless-ngx wouldn't start on my Raspberry pi 5. That was due to granian/page size issue it seems.

Basically paperless would crash with:
```
May 24 17:03:25 ppx systemd[1]: Started Paperless web server.
May 24 17:03:25 ppx paperless-web-start[391]: <jemalloc>: Unsupported system page size
May 24 17:03:25 ppx paperless-web-start[391]: <jemalloc>: Unsupported system page size
May 24 17:03:25 ppx paperless-web-start[391]: memory allocation of 8 bytes failed
```
I tracked this to new PPX using granian as web server which seems to fail on aarch64 systems with 16k page size.

### Steps to reproduce

On a RPi aarch64 system I can reproduce with:
```
$ nix build nixpkgs#granian
$ result/bin/granian 
<jemalloc>: Unsupported system page size
<jemalloc>: Unsupported system page size
memory allocation of 8 bytes failed
Aborted (core dumped)
```
I suspect I might be able to reproduce in a aarch64 VM running on x64 machine. Might try this later

### Expected behaviour

granian works on aarch64 platforms

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.51, NixOS, 25.05 (Warbler), 25.05.20250523.3b4043f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/l2n3xi87rc46f6jmyzjszrww07q22bzi-source`

### Notify maintainers

@pbsds @lucastso10

Also Paperless-ngx maintainers JFYI: @SuperSandro2000 @erikarvstedt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410572
