From: "labasubagia" <labasubagia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: devpod-desktop
Date: Wed, 19 Jun 2024 12:10:25 +0000
Message-ID: <321009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321009
X-GitHub-Login: labasubagia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -p devpod-desktop`

### Build log
![image](https://github.com/NixOS/nixpkgs/assets/31754766/0ecc9a92-8bd3-4a3d-8e03-75368865ce60)
![image](https://github.com/NixOS/nixpkgs/assets/31754766/667b7b60-5959-4161-a6de-040b1a665d56)
```
these 3 derivations will be built:
  /nix/store/xlvkwgcdaa4g5w9f4ks1s2x3bzxlafd9-devpod-modules-0.5.12.drv
  /nix/store/68xsg64rxzn2jws6jbcasakil252hvpd-devpod-0.5.12.drv
  /nix/store/h7rbs8hw8n022sdj2csmlhln4il5a6yd-devpod-desktop-0.5.12.drv
building '/nix/store/xlvkwgcdaa4g5w9f4ks1s2x3bzxlafd9-devpod-modules-0.5.12.drv'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
yarn.lock changed, you need to update the fetchYarnDeps hash
error: builder for '/nix/store/xlvkwgcdaa4g5w9f4ks1s2x3bzxlafd9-devpod-modules-0.5.12.drv' failed with exit code 1;
       last 4 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > yarn.lock changed, you need to update the fetchYarnDeps hash
       For full logs, run 'nix log /nix/store/xlvkwgcdaa4g5w9f4ks1s2x3bzxlafd9-devpod-modules-0.5.12.drv'.
error: 1 dependencies of derivation '/nix/store/68xsg64rxzn2jws6jbcasakil252hvpd-devpod-0.5.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h7rbs8hw8n022sdj2csmlhln4il5a6yd-devpod-desktop-0.5.12.drv' failed to build
```
### Additional context

Failed build when try to install

### Notify maintainers
@maxbrunet

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.11 (Vicuna), 24.11.20240613.e9ee548`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/qqwr649pc0qprc9lw2fmdsi1km6p7q2h-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321009
