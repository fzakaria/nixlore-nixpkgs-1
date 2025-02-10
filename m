From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/networking: don't add hostname / FQDN entries to `/etc/hosts`
Date: Mon, 10 Feb 2025 20:32:56 +0000
Message-ID: <380987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380987
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #362132 [1] removed multiple `/etc/hosts` entires mapping to the same IPv6 loopback address (`::1`). However, a mapping from a machine's hostname and FQDN still exists for a second IPv4 loopback address (`127.0.0.2`).

This causes issues when using systemd's resolved: when any `/etc/hosts` entry exists for a domain name being queried, systemd-resolved only returns entires from the `/etc/hosts` database, and no other records that can be obtained from DNS. In practice, this means that a host trying to resolve its own FQDN (which is further configured in the system's NixOS configuration through the `networking.hostName` and `networking.domain` settings) will only return its IPv4 loopback IP (`127.0.0.2`), but _no_ IPv6 address, regardless of whether a AAAA-record exists.

    [root@myserver:~]# cat /etc/hosts
    127.0.0.1 localhost
    ::1 localhost
    127.0.0.2 myserver.example.org

    [root@myserver:~]# resolvectl query myserver.example.org
    myserver.example.org: 127.0.0.2

    -- Information acquired via protocol DNS in 6.1ms.
    -- Data is authenticated: yes; Data was acquired via local or encrypted transport: yes
    -- Data from: synthetic

This pull request removes such default hostname or FQDN hosts-entries entirely. This is similar to the default configurations on AlmaLinux or Fedora systems:

    root@myserver:~# cat /etc/hosts
    # Loopback entries; do not change.
    # For historical reasons, localhost precedes localhost.localdomain:
    127.0.0.1   localhost localhost.localdomain localhost4 localhost4.localdomain4
    ::1         localhost localhost.localdomain localhost6 localhost6.localdomain6
    # See hosts(5) for proper format and other examples:
    # 192.168.1.10 foo.example.org foo
    # 192.168.1.13 bar.example.org bar

It does not prevent users from defining any custom such entires for the machine's public IPs, similar to the comment in the file above. We don't have a good idea to determine what the proper public IPv4 and IPv6 addresses are for a machine's FQDN, and as such this decision and responsibility should be on the user.

In a separate commit, this PR adds a test that ensures that hosts can resolve their own v4 and v6 addresses as encoded in A and AAAA records of their upstream DNS server or resolver respectively.

This test fails prior to this PR with a regular NixOS install, which contains an `/etc/hosts` mapping for FQDN to 127.0.0.2, but no such mapping for an IPv6 loopback IP (as there are no multiple loopback v6 IPs, and each address must only be listed once [1]). While, for NixOS test configurations, this test passes, this is only because the test networking module adds additional entries to `networking.extraHosts` which are not present in a regular NixOS configuration.

[1]: https://github.com/NixOS/nixpkgs/pull/362132

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

Ping @alyssais @ElvishJerricco @primeos @blitz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380987
base-commit: c086623a9d504d4b6160398f92e6daa91cc60426
