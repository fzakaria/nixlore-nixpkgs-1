From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/frr: staticd does not accept -f anymore in frr-9
Date: Thu, 14 Dec 2023 19:48:37 +0000
Message-ID: <274286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274286
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
using frr-9.0.1 from nixos-23.11 results in failure of staticd.service:

`/nix/store/blgvhysfkq43jsv5p0yzmqn4j0q6aqd5-frr-9.0.1/libexec/frr/staticd: invalid option -- 'f'`

### Steps To Reproduce
services.frr.static.enable = true
systemctl status staticd

### Expected behavior
staticd used to work with `-f configfile` option

### Additional context
see
- https://github.com/FRRouting/frr/issues/14040
- https://docs.frrouting.org/en/latest/mgmtd.html
- https://github.com/FRRouting/frr/blob/master/doc/developer/mgmtd-dev.rst

Quick fix see below.

maybe @mweinelt / @thillux want to insert themselves kindly into maintainers :-)

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 23.11 (Tapir), 23.11.20231212.cf28ee2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(fd): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/dg2g5qwvs36dhfqj9khx4sfv0klwl9f0-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274286
