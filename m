From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: umask from `/etc/login.defs` is not applied
Date: Sun, 06 Oct 2024 18:54:11 +0000
Message-ID: <346922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346922
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The default umask from `/etc/login.defs` is not applied for user logins because there's nothing that does so. The usual mechanism for this is `pam_umask`. This is not configured on NixOS as of writing; the specific proposal here is to add it to the relevant files in `/etc/pam.d`.

NB: this will inadvertently be a breaking change that should be mentioned in release notes. Reason being that the __intended default__ NixOS umask (again, see `/etc/login.defs`) is more restrictive than the __effective default__ 0022 that everyone gets right now. The more restrictive umask is better for single-user systems, so it should probably be kept as the default.


### Steps to reproduce
1. Set a non-`0022` `UMASK` in `/etc/login.defs` (`security.loginDefs.settings.UMASK`; the current default `077` works fine)
2. login to a user account
3. `umask` in a shell gives 0022

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11pre688563.bc947f541ae5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346922
