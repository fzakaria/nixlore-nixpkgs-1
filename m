From: "shollander" <shollander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: palemoon-bin
Date: Mon, 14 Oct 2024 21:05:32 +0000
Message-ID: <348623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348623
X-GitHub-Login: shollander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -p palemoon-bin`

### Build log
```
these 2 derivations will be built:
  /nix/store/wp806xs71ph7yqskii6g0q94ps7vha91-source.drv
  /nix/store/13zmh1w7bk91limva2xpzrrwkdn2x5m0-palemoon-bin-33.1.1.drv
building '/nix/store/wp806xs71ph7yqskii6g0q94ps7vha91-source.drv'...

trying https://rm-eu.palemoon.org/release/palemoon-33.1.1.linux-x86_64-gtk3.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   153    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (56) The requested URL returned error: 404

trying https://rm-us.palemoon.org/release/palemoon-33.1.1.linux-x86_64-gtk3.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   153    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
error: builder for '/nix/store/wp806xs71ph7yqskii6g0q94ps7vha91-source.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/13zmh1w7bk91limva2xpzrrwkdn2x5m0-palemoon-bin-33.1.1.drv' failed to build

```
### Notify maintainers
@OPNA2608

### Metadata
```console
[nix-1:~/runner]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.16, Ubuntu, 20.04.2 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.0pre20230808_c0e6466`
 - channels(runner): `"nixpkgs, nixpkgs-stable-21_11-21.11.tar.gz, nixpkgs-stable-22_05-22.05.tar.gz, nixpkgs-stable-22_11-22.11.tar.gz, nixpkgs-stable-23_05-23.05.tar.gz, nixpkgs-stable-23_11-23.11.tar.gz, nixpkgs-stable-24_05-24.05.tar.gz, nixpkgs-unstable"`
 - nixpkgs: `/home/runner/.nix-defexpr/channels/nixpkgs-stable-24_05`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348623
