From: "NomAnor" <NomAnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: preliminarySelfsigned is not working with postRun script
Date: Thu, 15 Aug 2024 09:40:22 +0000
Message-ID: <334817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334817
X-GitHub-Login: NomAnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The example of the `postRun` script shows how to copy the certificate to another place. But this script is never run when the self-signed certificate is created, so the service won't have a certificate if the normal acme request fails (on first run).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Write a `postRun` script that copies `full.pem` to `/root`
2. Block the acme servers
3. Update the nixos system

### Expected behavior
Creating the acme certificate fails, but according to the description of `preliminarySelfsigned`, self-signed certificates should be in place. But they are not, because the `postRun` script was never run to copy them to the right place.

### Additional context
This will only happen on first run, because otherwise the previous certificate is still there.
I ran into this problem while provisioning a new system while we are in the rate-limit for Let's Encrypt and so the first run already fails.

### Notify maintainers
@aanderse
@arianvp
@emily
@flokli
@m1cr0man

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.39, NixOS, 24.05 (Uakari), 24.05.20240714.53e81e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/hkv63lvykwr520xf8yv2gcw3s78fjfpd-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334817
