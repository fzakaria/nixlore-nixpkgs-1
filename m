From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curl: 8.11.1 fails to parse password-only netrc entries
Date: Thu, 23 Jan 2025 12:43:56 +0000
Message-ID: <376106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376106
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)
- Stable (24.11)

### Describe the bug

This is another netrc parsing bug. curl 8.11.1 fails to parse password-only entries when they're followed by other entries. Unlike the previous netrc bugs in 8.11.x, there's no visible error to indicate that the entry was not correctly parsed.

Relevant issue: https://github.com/curl/curl/issues/15767
Fixed upstream on master (will not be released [until February 5th](https://github.com/curl/curl/discussions/15977)): https://github.com/curl/curl/commit/9fce2c55d4b0273ac99b59bd8cb982a6d96b88cf

#### Impact

Impacts all packages built against curl 8.11.1, including Nix, since:
  - nixos-unstable: https://github.com/NixOS/nixpkgs/pull/364160
  - nixos-24.11: https://github.com/NixOS/nixpkgs/pull/364355

Impacts users using multiple private caches, particularly if set up using the cachix CLI.

### Steps to reproduce

Add a password-only entry to `.netrc`, followed by any other entry. The first entry will not be used by curl.
```
machine <hostname> password <password>
machine <anotherhostname> password <password>
```
A more concrete repro against a live private cache:

netrc:
```
machine nixpkgs-netrc-repro.cachix.org password eyJhbGciOiJIUzI1NiJ9.eyJqdGkiOiI3M2FiMDE1Mi1mNGU0LTQ1MTAtYjM4NC02NGVmNjAyZmNlNWMiLCJzY29wZXMiOiJjYWNoZSJ9.GPuZHYqV5NmSJW24D2F8ZgLEWimONAoVtzi_Xn4CwMQ
machine anythingelse.example.org login hello password world
```
```console
curl -v https://nixpkgs-netrc-repro.cachix.org/nix-cache-info --netrc-file /path/to/netrc
```
On 8.11.1, you'll get a 401 because the token is not used.
On 8.11.0, you'll get a 200.

### Expected behaviour

Password-less netrc entries should be parsed. See repro.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

system: "x86_64-linux", multi-user?: no, version: nix-env (Nix) 2.24.11, nixpkgs: e24b4c09e963677b1beea49d411cd315a024ad3a

### Notify maintainers

cc @domenkozar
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
GitHub: https://github.com/NixOS/nixpkgs/issues/376106
