From: "jens1101" <jens1101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: flashprint
Date: Tue, 15 Oct 2024 02:53:12 +0000
Message-ID: <348661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348661
X-GitHub-Login: jens1101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `flashprint`:
   ```sh
   NIXPKGS_ALLOW_UNFREE=1 nix-shell -p flashprint
   ```

### Build log

```
these 2 derivations will be built:
  /nix/store/w4b5bg4dw8njmpdp65z82gnrj39ai6h0-flashprint5_5.8.3_amd64.deb.drv
  /nix/store/v9dsqiphdkgv9jf4x54qg2c6237fc5z4-flashprint-5.8.3.drv
these 5 paths will be fetched (1.11 MiB download, 9.15 MiB unpacked):
  /nix/store/g0qmk6mg77432yzibx90v4rzapw0shiz-qtdeclarative-5.15.14-dev
  /nix/store/bqw29n3h0h9vb66w1lhh93a71pmc167c-qtquickcontrols-5.15.14-dev
  /nix/store/rbgqc3s5y9d1md1irs6hqgkik6l59g45-qtsvg-5.15.14-dev
  /nix/store/zfh7rgkb8dyj4ykrnf74j063bnwba80v-qtwayland-5.15.14-dev
  /nix/store/y8im00sgmh3x6dxnmalaqmiif9dgygx8-wrap-qt5-apps-hook
building '/nix/store/w4b5bg4dw8njmpdp65z82gnrj39ai6h0-flashprint5_5.8.3_amd64.deb.drv'...
copying path '/nix/store/rbgqc3s5y9d1md1irs6hqgkik6l59g45-qtsvg-5.15.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g0qmk6mg77432yzibx90v4rzapw0shiz-qtdeclarative-5.15.14-dev' from 'https://cache.nixos.org'...

trying http://www.ishare3d.com/3dapp/public/FlashPrint-5/FlashPrint/flashprint5_5.8.3_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/bqw29n3h0h9vb66w1lhh93a71pmc167c-qtquickcontrols-5.15.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zfh7rgkb8dyj4ykrnf74j063bnwba80v-qtwayland-5.15.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/y8im00sgmh3x6dxnmalaqmiif9dgygx8-wrap-qt5-apps-hook' from 'https://cache.nixos.org'...
  0   278    0     0    0     0      0      0 --:--:--  0:00:06 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download flashprint5_5.8.3_amd64.deb from any mirror
error: builder for '/nix/store/w4b5bg4dw8njmpdp65z82gnrj39ai6h0-flashprint5_5.8.3_amd64.deb.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying http://www.ishare3d.com/3dapp/public/FlashPrint-5/FlashPrint/flashprint5_5.8.3_amd64.deb
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   278    0     0    0     0      0      0 --:--:--  0:00:06 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download flashprint5_5.8.3_amd64.deb from any mirror
       For full logs, run 'nix log /nix/store/w4b5bg4dw8njmpdp65z82gnrj39ai6h0-flashprint5_5.8.3_amd64.deb.drv'.
error: 1 dependencies of derivation '/nix/store/v9dsqiphdkgv9jf4x54qg2c6237fc5z4-flashprint-5.8.3.drv' failed to build

```

### Additional context

N/A

### Notify maintainers

@ianliu 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.05 (Uakari), 24.05.20241009.d51c286`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/m1szqwijms610n6325mwjswslha4nd92-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348661
