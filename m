From: "Turmaxx" <Turmaxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: quirc-1.2
Date: Thu, 25 Jul 2024 10:40:52 +0000
Message-ID: <329871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329871
X-GitHub-Login: Turmaxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. sudo nixos-rebuild switch --flake .

### Build log


build log can be found in a gist [here](https://gist.github.com/Turmaxx/f2ee7835346688ac4b8aa3122c30c919)


### Additional context

While I was trying to update my flake then rebuild, but I ran into this problem. Error is below:

```
.nix on  main [$?] ❯ make
sudo nixos-rebuild switch --flake .
[sudo] password for brook:
building the system configuration...
error: builder for '/nix/store/2qfkvyq0ccnbw4bb91q83rx9pcd96ad1-quirc-1.2.drv' failed with exit code 1;
       last 10 log lines:
       > install   -m 0644 libquirc.a /nix/store/igc14rpxdci0pjw4yw7x2amx4qxwia6k-quirc-1.2/lib
       > install   -m 0755 libquirc.so.1.2 \
       >         /nix/store/igc14rpxdci0pjw4yw7x2amx4qxwia6k-quirc-1.2/lib
       > cp -d libquirc.so /nix/store/igc14rpxdci0pjw4yw7x2amx4qxwia6k-quirc-1.2/lib
       > install   -m 0755 quirc-demo /nix/store/igc14rpxdci0pjw4yw7x2amx4qxwia6k-quirc-1.2/bin
       > # install   -m 0755 quirc-demo-opencv /nix/store/igc14rpxdci0pjw4yw7x2amx4qxwia6k-quirc-1.2/bin
       > install   -m 0755 quirc-scanner /nix/store/igc14rpxdci0pjw4yw7x2amx4qxwia6k-quirc-1.2/bin
       > evaling implicit 'postInstall' string hook
       > ln: failed to create symbolic link '/nix/store/igc14rpxdci0pjw4yw7x2amx4qxwia6k-quirc-1.2/lib/libquirc.so': File exists
       > /nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 193: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/2qfkvyq0ccnbw4bb91q83rx9pcd96ad1-quirc-1.2.drv'.
error: 1 dependencies of derivation '/nix/store/w174z6bj444balz4n7dyws98sl4sl234-monero-gui-0.18.3.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3asrasija0xiaasl92xhkzxdwb410j8n-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mb90ffqkhq695rniwvlai2bpbfymhggx-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bgxsw637i8k090av1ng5v3grv76803gn-unit-home-manager-brook.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nazlpbab288342ngvi7s04d3iz2qcbxn-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qx6jilas2dv70jmwv3gdv7i4khbacm7b-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cp292vvpivbxwi1r4r64xg7if3gm8l6j-nixos-system-nixos-24.11.20240721.68c9ed8.drv' failed to build
```

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[nix-shell:~/.nix]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11.20240701.00d80d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(brook): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/j4jzjbr302cw5bl0n3pch5j9bh5qwmaj-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329871
