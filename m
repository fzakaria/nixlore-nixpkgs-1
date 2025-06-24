From: "onurbbr" <onurbbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atlassian-cli: unable to install package
Date: Tue, 24 Jun 2025 11:49:15 +0000
Message-ID: <419539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419539
X-GitHub-Login: onurbbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I can't download Atlassian CLI version 9.6.0. I add it to the configuration.nix file as indicated on the NixOS Packages page and after the nixos-rebuild switch command I get an error.

### Steps to reproduce

1. Add the Atlassian CLI package to configuration.nix, save and exit.
2. run nixos-rebuild switch
3. See the error.

### Expected behaviour

Successful completion of the installation.

### Screenshots

![Image](https://github.com/user-attachments/assets/57e4369e-8eee-44e0-bfeb-84b30035e0d0)

### Relevant log output
```console
building the system configuration...
these 16 derivations will be built:
  /nix/store/cqqmy52ga6x7x9wyjsj53bd4z7qp68vg-source.drv
  /nix/store/z3yccjq9bq1lgqk0mmjn0gq4mljj50r8-atlassian-cli-9.6.0.drv
  /nix/store/gvnsf25b04psg2dg2ci8dpmbidpd7g9l-system-path.drv
  /nix/store/rigcjjf15rvqdmp143pb113944kjrfyw-dbus-1.drv
  /nix/store/wm1gq6p2087gy2zmmg25sq1q6g4ci7xk-X-Restart-Triggers-dbus.drv
  /nix/store/piyg41kppkzvx53046sqwy90n9xj7ss4-unit-dbus.service.drv
  /nix/store/ks3zpi2kgsyhxpbb7614gl06g3id43gv-system-units.drv
  /nix/store/miq7abmcsci2bni0a62am56jw3bsmhvn-man-paths.drv
  /nix/store/bs0bc06hg8csjli0hplsmw6vap2ky9gx-man-cache.drv
  /nix/store/m1f4xrk7m2aq02bzqbj74fn43rs981fd-etc-man_db.conf.drv
  /nix/store/nbcfha4kkqn9rxybcm690ni9jwwr93d4-unit-dbus.service.drv
  /nix/store/w1sxl7h0js799pdjjxajdcw2qlx4bysh-user-units.drv
  /nix/store/gjp1rykhig9z0w1rb7m85h29p25z125n-atlassian-cli-9.6.0_fish-completions.drv
  /nix/store/xqnxvgy1gfiaakavalb5grydn328wxbp-system_fish-completions.drv
  /nix/store/85qk7jbf90hg2air69hlvxfvkv930arg-etc.drv
  /nix/store/7iiv4ngv8bd2smbaf9xsaiivy3all9la-nixos-system-nixos-25.11pre819493.4206c4cb5675.drv
building '/nix/store/cqqmy52ga6x7x9wyjsj53bd4z7qp68vg-source.drv'...

trying https://bobswift.atlassian.net/wiki/download/attachments/16285777/atlassian-cli-9.6.0-distribution.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   138  100   138    0     0     83      0  0:00:01  0:00:01 --:--:--    83
100   381  100   381    0     0    160      0  0:00:02  0:00:02 --:--:--     0
100  4610  100  4610    0     0   1776      0  0:00:02  0:00:02 --:--:--  1776
unpacking source archive /build/atlassian-cli-9.6.0-distribution.zip
[/build/atlassian-cli-9.6.0-distribution.zip]
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /build/atlassian-cli-9.6.0-distribution.zip or
        /build/atlassian-cli-9.6.0-distribution.zip.zip, and cannot find /build/atlassian-cli-9.6.0-distribution.zip.ZIP, period.
do not know how to unpack source archive /build/atlassian-cli-9.6.0-distribution.zip
error: builder for '/nix/store/cqqmy52ga6x7x9wyjsj53bd4z7qp68vg-source.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/z3yccjq9bq1lgqk0mmjn0gq4mljj50r8-atlassian-cli-9.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gjp1rykhig9z0w1rb7m85h29p25z125n-atlassian-cli-9.6.0_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/miq7abmcsci2bni0a62am56jw3bsmhvn-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gvnsf25b04psg2dg2ci8dpmbidpd7g9l-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7iiv4ngv8bd2smbaf9xsaiivy3all9la-nixos-system-nixos-25.11pre819493.4206c4cb5675.drv' failed to build
Command '['nix-build', '<nixpkgs/nixos>', '--attr', 'config.system.build.toplevel', '--no-out-link']' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11pre819493.4206c4cb5675`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager, nixos, nixos-wsl"`
 - nixpkgs: `/nix/store/z2hvk7vkk5h9s4nlpzvs90z9j9kjkzc9-nixos/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419539
