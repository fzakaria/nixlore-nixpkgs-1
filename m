From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-sysusers: silently ignores password and hashedPassword
Date: Sat, 27 Apr 2024 07:12:58 +0000
Message-ID: <307159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307159
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If `systemd.sysusers.enable` is used with users having passwords set by `hashedPassword`, the defined password is ignored and the users are provisioned as password-less (i.e "disabled").

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `systemd.sysusers.enable`
2. Enable disable `users.mutableUsers` or enable `system.etc.overlay.enable`. (I only tested via `mutableUsers=false`).
3. Test new config (careful!)
4. No user will be able to login via password - including root.

### Expected behavior
Users should retain existing password configured via `hashedPassword`.

The existing `users-groups` module (`./nixos/modules/config/users-groups.nix`) actually sets the default opposite of what the new systemd-sysusers module expects. `users-groups` sets `hashedPassword` and `password` based on the `initialHashedPassword` and `initialPassword` values while `systemd-sysusers` *only* looks in the `initial*` values. `systemd-sysfiles` should just look at `hasedPassword` and `password`.

The assertions that prevent building a config without any login-able user (locally or via SSH) should be reviewed. I believe they were not triggered because while I did have an SSH public key configured via Nix - the config does not have an SSH server enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307159
