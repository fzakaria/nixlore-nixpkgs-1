From: "NoRePercussions" <NoRePercussions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin - Add pam_reattach.so to sudo file
Date: Fri, 08 Mar 2024 04:06:40 +0000
Message-ID: <294208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294208
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The [pam-reattach](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/os-specific/darwin/pam-reattach/default.nix#L31) module for darwin does not work without more configuration. In particular, the following line must be added to `/etc/pam.d/sudo`:

```
auth       optional       /path/to/pam_reattach.so
```

Currently, I mitigate this with:

```
  # Hack to make pam-reattach work
  environment.etc."pam.d/sudo_local".text = ''
    # Written by nix-darwin
    auth       optional       ${pkgs.pam-reattach}/lib/pam/pam_reattach.so
    auth       sufficient     pam_tid.so
  '';
```

However, it is probably better done natively and like `pam` does: 

https://github.com/LnL7/nix-darwin/blob/550340062c16d7ef8c2cc20a3d2b97bcd3c6b6f6/modules/security/pam.nix#L24-L36

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable pam: `security.pam.enableSudoTouchIdAuth = true;`
2. Add pam-reattach

### Expected behavior
pam-reattach should work without any more configuration

### Additional context
This is because pam-reattach is never inserted into the sudo authentication system. See https://github.com/fabianishere/pam_reattach?tab=readme-ov-file#usage

### Notify maintainers

@lockejan 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294208
