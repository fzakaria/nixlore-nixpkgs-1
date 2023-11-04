From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vanilla cryptsetup doesn't have access to systemd-cryptsetup plugins (FIDO2, pkcs11, tpm2))
Date: Sat, 04 Nov 2023 01:51:38 +0000
Message-ID: <265366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265366
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

We can't currently use `cryptsetup` to unlock volumes via token plugins (aka, FIDO2, pkcs11, tpm2)

Context:
* `cryptsetup` doesn't ship with support for FIDO2, etc
* it relies on "plugins" to do this
* we patch the `cryptsetup` so it will load from `LD_LIBRARY_PATH`
* we wrap `systemd-crypt{setup,enroll}` to set `LD_LIBRARY_PATH` to systemd's cryptsetup plugin dir, which is why enrollment/boot-unlocking works.

Problem:
* we don't do this wrapping for `cryptsetup`
* I'm not sure how we would without a circular dependency

Evidence:
* if I `sudo -s`, set `LD_LIBRARY_PATH` to include `${pkgs.systemd}/lib/cryptsetup`, I'm able to use `cryptsetup` to unlock with my token.
* looking at the `pkgs/os-specific/linux/systemd/default.nix` where we `wrapProgram` those the two binaries noted above

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add a fido2 token to a luks volume
1. Try to test unlocking, and add `--debug` because by default it just exits `exitcode=1` with no useful error message.

And you'll see this:

```
# add a token
sudo systemd-cryptsetup --fido2-device auto /dev/nvme0n1p7

# test opening the token
sudo cryptsetup luksOpen --token-only --test-passphrase --debug /dev/nvme0n1p7

# [snip]
# Checking volume passphrase [keyslot 1] using token.
# Trying to load libcryptsetup-token-systemd-fido2.so.
# libcryptsetup-token-systemd-fido2.so: cannot open shared object file: No such file or directory
No usable token is available.
```

### Expected behavior
I'm able to use `cryptsetup` to unlock a LUKS volume with my FIDO2 key, or to test unlocking, as I'm originally trying to do.

### Notify maintainers
cc: @ElvishJerricco 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265366
