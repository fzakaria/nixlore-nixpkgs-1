From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `protobuf.override` doesn't work as expected
Date: Mon, 04 Dec 2023 23:40:51 +0000
Message-ID: <272151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272151
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`protobuf` and the version-specific variants (e.g. `protobuf3_20`, `protobuf3_21`, etc) are implemented internally using `callPackage`. This means I can’t override them myself because they're exposed in the top-level pkg set as `callPackage` that invokes `callPackage`, and so the only arg visible to `override` is `callPackage`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to override `protobuf` with something like `protobuf.override { stdenv = myCustomizedStdenv; }`

### Expected behavior
I should get a modified `protobuf` derivation with my new stdenv.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231029.0cbe9f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272151
