From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: servo: fails to launch on aarch64-linux
Date: Sat, 03 May 2025 04:16:20 +0000
Message-ID: <403813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403813
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Servo fails to launch on aarch64-linux due to jemalloc.

### Steps to reproduce

Run servo on a aarch64-linux/Asahi Linux system.

### Expected behaviour

Should run fine

### Screenshots

_No response_

### Relevant log output
```console
/etc/nixos> servo
<jemalloc>: Unsupported system page size
<jemalloc>: Unsupported system page size
memory allocation of 144 bytes failed
Redirecting call to abort() to mozalloc_abort

Caught signal 11<jemalloc>: Unsupported system page size
memory allocation of 48 bytes failed
Redirecting call to abort() to mozalloc_abort

Error: nu::shell::core_dumped

  × External command core dumped
   ╭─[entry #1:1:1]
 1 │ servo
   · ──┬──
   ·   ╰── core dumped with SIGSEGV (11)
   ╰────
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.13.5-asahi, NixOS, 25.05 (Warbler), 25.05.20250503.21a0210`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/2ds3hqpvz89zwqqjx3dcxpqmxx4ywq80-source`

### Notify maintainers

@mweinelt
@supinie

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
GitHub: https://github.com/NixOS/nixpkgs/issues/403813
