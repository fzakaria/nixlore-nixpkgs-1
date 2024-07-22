From: "sebastianrasor" <sebastianrasor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FIDO2 LUKS using systemd-cryptenroll is broken
Date: Mon, 22 Jul 2024 11:30:55 +0000
Message-ID: <329135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329135
X-GitHub-Login: sebastianrasor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've enrolled a YubiKey using `systemd-cryptenroll` and on boot, I get asked "Please enter LUKS2 token PIN:" and then I enter it and tap my YubiKey. This does not unlock the disk like expected, as I am then asked "Please enter security token PIN:" and then as before, I enter it and tap my YubiKey. When this happens, several systemd targets fail and `systemd-cryptsetup@root.service` has the following to say: `loading "/nix/store/hcqgq3y96k0izmffsnaqb2himwspq1br-pscslite-2.1.0-lib/lib/libpcsclite_real.so.1" failed: /nix/store/hcqgq3y96k0izmffsnaqb2himwspq1br-pscslite-2.1.0-lib/lib/libpcsclite_real.so.1: cannot open shared object file: No such file or directory`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Encrypt disk
2. Enroll yubikey using systemd-cryptenroll
3. Try to boot

### Expected behavior
I am asked to enter my security key PIN and after I enter it, I tap the key and the disk is unlocked and boot continues.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@flokli @kloenk

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.0, NixOS, 24.11 (Vicuna), 24.11.20240719.1d9c2c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/l6spwdi1xs20q24fqfi3xwxx0d2x9q2m-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329135
