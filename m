From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/darkhttpd: fails to bind to ipv4 because of --ipv6 argument
Date: Mon, 18 Mar 2024 20:50:36 +0000
Message-ID: <297010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297010
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If `networking.enableIPv6` is set to true and the `services.darkhttpd.address` is set to IPv4 address ("127.0.0.1" for example), the service does not start, darkhttpd fails with message `malformed --addr argument` (i assume it's expecting an IPv6 address)

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `nix-build -A nixosTests.darkhttpd` in https://github.com/3JlOy-PYCCKUi/nixpkgs/commit/a8f22fb053bd1bc9b70e6482cc9f1cdd2cc67a51 (https://github.com/3JlOy-PYCCKUi/nixpkgs/tree/darkhttpd-test)

### Expected behavior
Service starts successfully and darkhttpd listens to the specified IPv4 address

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@peterhoeg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297010
