From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.jedi-language-server
Date: Thu, 26 Oct 2023 02:14:20 +0000
Message-ID: <263493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263493
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```sh
nix build --print-build-logs github:NixOS/nixpkgs/8efd5d1#python311Packages.jedi-language-server
```
### Build log
```
error: builder for '/nix/store/0a99dds4749dmdlac0ga23y7sa66vg6d-python3.11-jedi-language-server-0.41.0.drv' failed with exit code 2;
       last 10 log lines:
       > pydantic/fields.py:552: in pydantic.fields.ModelField.prepare
       >     ???
       > pydantic/fields.py:755: in pydantic.fields.ModelField._type_analysis
       >     ???
       > E   TypeError: Fields of type "<class 're.Pattern'>" are not supported.
       > =========================== short test summary info ============================
       > ERROR tests/test_cli.py - TypeError: Fields of type "<class 're.Pattern'>" are not supported.
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > =============================== 1 error in 0.82s ===============================
       > /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/0a99dds4749dmdlac0ga23y7sa66vg6d-python3.11-jedi-language-server-0.41.0.drv'.
```
### Notify maintainers

@doronbehar

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.56, NixOS, 23.11 (Tapir), 23.11.20231009.f99e5f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(spencer): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263493
