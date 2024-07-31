From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ncdns
Date: Wed, 31 Jul 2024 02:22:05 +0000
Message-ID: <331188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331188
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Checkout 3d7db28279ec06c25864531b1e1e13c0834d91e3
2. build *ncdns.goModules* with `nix-build --check` or `nix build --rebuild`

### Build log
```
error: builder for '/nix/store/kwnycmxfzfbpr41179imm6slybvwrmjh-ncdns-unstable-2022-10-07-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > go: found gopkg.in/hlandau/svcutils.v1/dupfd in gopkg.in/hlandau/svcutils.v1 v1.0.11
       > go: found gopkg.in/hlandau/svcutils.v1/setuid in gopkg.in/hlandau/svcutils.v1 v1.0.11
       > go: found github.com/erikdubbelboer/gspt in github.com/erikdubbelboer/gspt v0.0.0-20210805194459-ce36a5128377
       > go: found github.com/namecoin/crosssignnameconstraint in github.com/namecoin/crosssignnameconstraint v0.0.3
       > go: github.com/namecoin/x509-compressed/ncdns imports
       > 	gopkg.in/hlandau/easyconfig.v1 imports
       > 	gopkg.in/hlandau/easyconfig.v1/adaptflag imports
       > 	gopkg.in/alecthomas/kingpin.v2: gopkg.in/alecthomas/kingpin.v2@v2.4.0: parsing go.mod:
       > 	module declares its path as: github.com/alecthomas/kingpin/v2
       > 	       but was required as: gopkg.in/alecthomas/kingpin.v2
       For full logs, run 'nix log /nix/store/kwnycmxfzfbpr41179imm6slybvwrmjh-ncdns-unstable-2022-10-07-go-modules.drv'.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@rnhmjoj

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.05 (Uakari), 24.05.20240707.1948467`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/2nnisw4pxbifisbkg58hrnis9ycs5ah1-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331188
