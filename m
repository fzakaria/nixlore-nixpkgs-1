From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxc: lxc does not look under /etc/lxc for its config
Date: Wed, 19 Jun 2024 19:36:24 +0000
Message-ID: <321099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321099
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Lxc does not look in `/etc/lxc/` for the `lxc.conf` file. Instead (if `lxc.system.conf(5)` is anything to go by), it currently looks under `$out/etc/lxc` instead, which is of course not writable. Among other things, this breaks the `virtualisation.lxc.systemConfig` nixos option; options set there are ignored.

### Expected behavior

Lxc should look for its configuration under `/etc/lxc`, as it did in previous versions (and still does on NixOS 23.11 with lxc version `4.0.12`).

### Additional context

This appears to have been caused by the change of lxc's build system between versions `5.0.3` and `4.0.12` that was introduced to nixpkgs in 46974ccd231890913c840627d2227825b7f9a7c3 (https://github.com/NixOS/nixpkgs/pull/277160).

### Notify maintainers

@aanderse @adamcstephens @jnsgruk @megheaiulian @mkg20001

(via the maintainer teams list)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.2, NixOS, 24.05 (Uakari), 24.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-lix`
 - channels(root): `"nixos-22.11"`
 - channels(stuebinm): `""`
 - nixpkgs: `/nix/store/i1aw9jjgxcvyd642s12kw3iasmarwd42-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321099
