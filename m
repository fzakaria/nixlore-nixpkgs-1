From: "ivan770" <ivan770@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UID allocation with `sysusers` differs from the Perl-based users script
Date: Sat, 06 Jul 2024 14:10:18 +0000
Message-ID: <325052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325052
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Normal users usually get UIDs in the range of `>=1000` when the Perl-based users script is activated:
https://github.com/NixOS/nixpkgs/blob/c0d0be00d4ecc4b51d2d6948e37466194c1e6c51/nixos/modules/config/update-users-groups.pl#L85

This is not the case when `systemd.sysusers.enable` is enabled, as new normal users may receive a UID in the range of `<1000`.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Open `systemd-sysusers-mutable.nix` test.
2. Add the following line at the end of the "normalo user is created" subtest:
`print(machine.succeed("id -u normalo"))`
3. Run the test using `nix -L build .#nixosTests.systemd-sysusers-mutable`

### Expected behavior

UID allocation behavior is the same as in the Perl users script.

### Notify maintainers

@nikstur

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7-xanmod1, NixOS, 24.05 (Uakari), 24.05.20240702.706eef5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.2`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325052
