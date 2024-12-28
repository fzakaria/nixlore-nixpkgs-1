From: "agh2342" <agh2342@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd.systemd FIDO2 support broken
Date: Sat, 28 Dec 2024 16:31:40 +0000
Message-ID: <368856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368856
X-GitHub-Login: agh2342
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
boot.initrd.luks.devices.<name>.crypttabExtraOpts = [ "fido2-device=auto" ] results in a system not able to boot with the usb key present.
the problem is usb enumeration happens after the systemd service for cryptsetup is already started.
restarting either the cryptsetup service from an initrd debug_shell or including '60-fido-id.rules' and 'fido_id' from the systemd package into the initrd fixes this issue.

## Steps To Reproduce
see above.

## Expected behavior
it works.

## Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.4, NixOS, 24.05 (Uakari), 24.05.7101.64e9404f308e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05, nixos-23.05-23.05, nixos-23.11-23.11, nixos-24.05-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers
@ElvishJerricco

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368856
