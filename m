From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zeronet-conservancy: Missing OpenSSL Dependency Causes CAcert Generation Failure
Date: Sat, 07 Dec 2024 18:34:06 +0000
Message-ID: <362899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362899
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the Bug

The `zeronet-conservancy` package/module fails to generate certificates due to a missing `openssl` dependency, resulting in the following error:
```
ERROR CryptConnectionManager RSA ECC SSL CAcert generation failed, CAcert or CAkey files not exist. (/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh: line 1: openssl: command not found)
```
## Steps to Reproduce

1. Enable the `zeronet` service and set `package = pkgs.zeronet-conservancy`.
2. Visit the WebUI: [http://127.0.0.1:43110](http://127.0.0.1:43110).
3. Check the logs under the "Console:Error" or "Warnings" menu, e.g.,
   [http://127.0.0.1:43110/<YOUR_ID>/#ZeroNet:Console:Error](http://127.0.0.1:43110/<YOUR_ID>/#ZeroNet:Console:Error) or
   [http://127.0.0.1:43110/<YOUR_ID>/#Warnings](http://127.0.0.1:43110/<YOUR_ID>/#Warnings).
4. Alternatively, view the systemd logs using:
   ```bash
   systemctl status zeronet
   ```
## Expected Behavior

The `openssl` binary is available, and the package functions correctly without errors.

## Screenshots

- Error message in WebUI logs:

  ![Error Screenshot](https://github.com/user-attachments/assets/7ed52e85-1ba0-445b-a487-8aa54de9db04)

  ![Error Log](https://github.com/user-attachments/assets/68034280-17cf-4f0b-838e-373d319bde5c)

- Error message in the systemd service log:

  ![Error log 2](https://github.com/user-attachments/assets/c61d4838-71a3-456f-873d-81a19559d7ee)

## Additional Context

The `openssl` dependency is not listed or linked during the setup process, causing this issue when `zeronet-conservancy` attempts certificate operations.

## Metadata
```bash
:: nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.10-xanmod1, NixOS, 25.05 (Warbler), 25.05beta717074.d0797a04b81c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, nixos, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify Maintainers

@fgaz

---

### Notes for Maintainers
Please consider adding `openssl` as a dependency for `zeronet-conservancy`. Tag this issue in your PR.

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362899
