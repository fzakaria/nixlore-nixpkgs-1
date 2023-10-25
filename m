From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: samba with pkgs.sambaFull
Date: Wed, 25 Oct 2023 23:10:58 +0000
Message-ID: <263461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263461
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

- enable samba with configuration option  `services.samba.package = pkgs.sambaFull;`

- run `nixos-rebuild switch`

### Build log
```
error: builder for '/nix/store/87n50bz3hzyhkgn4qkfm5nn6jdlv3h1z-python3.10-flask-sqlalchemy-3.1.1.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/45kqk9na9lqb7bf8dighylafbx724zwi-python3.10-flask-sqlalchemy-3.1.1/lib/python3.10/site-packages/flask_sqlalchemy/__init__.py", line 5, in <module>
       >     from .extension import SQLAlchemy
       >   File "/nix/store/45kqk9na9lqb7bf8dighylafbx724zwi-python3.10-flask-sqlalchemy-3.1.1/lib/python3.10/site-packages/flask_sqlalchemy/extension.py", line 40, in <module>
       >     t.Type[sa_orm.DeclarativeBase],
       > AttributeError: module 'sqlalchemy.orm' has no attribute 'DeclarativeBase'. Did you mean: 'declarative_base'?
       For full logs, run 'nix log /nix/store/87n50bz3hzyhkgn4qkfm5nn6jdlv3h1z-python3.10-flask-sqlalchemy-3.1.1.drv'.
error: 1 dependencies of derivation '/nix/store/0jsm7x6m4ny8i3h8pg8h0zsf3cdxr72l-python3.10-factory-boy-3.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a62a0lcd34lnicn651kjrmrpiqfca83r-python3.10-pytest-randomly-3.13.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ldiwm8d0jl22cjh45fszsh68s16ridc5-python3.10-httplib2-0.21.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v5w7j1jq2n3g300wlnciidiy2ypahncj-python3.10-oauth2client-4.1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wpkagz3jp9avmwa7nfwlpdvhpxmc5jdg-python3.10-google-auth-2.21.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9qkdp10i79xwlna3c728008vh49m1zhx-python3-3.10.13-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3mimc8673720pz8cp2xvkc9vcz76nvd4-ceph-18.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qaspqpvr9r23fy1i5bc4jfcp96pxabqh-samba-4.19.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cjzkbxnzdms5frd8slwwmz31caymwcf5-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wp4h3jpdm3n42q5ngddlnl1jz4hga6pq-samba-4.19.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ylibh561ri5291r26fq1myncgfvccqpx-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nngk1drzmr0d4kfkrzzv19zlxvps5ykn-unit-samba-nmbd.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7ywpvi9rkk7jcaz9nmn883k3bgwzn18a-unit-samba-smbd.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2czkvhd63022bss58c12acf9r034dy7b-unit-samba-winbindd.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gchz1wh1lr8msbn6xv24rg1k0vp6ybm7-nixos-system-tyan-23.11.20231024.8efd5d1.drv' failed to build
```
### Additional context

nixpkgs rev `8efd5d1e283604f75a808a20e6cde0ef313d07d4`

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.8, NixOS, 23.11 (Tapir), 23.11.20231024.8efd5d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/store/z1nvpjx9vd4151vx2krxzmx2p1a36pf9-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263461
