From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM Theme does not seem to work
Date: Sat, 16 Dec 2023 12:11:19 +0000
Message-ID: <274710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274710
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After enabling sddm, I've tried to change its theme with **where-is-my-sddm-theme**, but to no avail. It still boots up with the default sddm theme. The thing is that there are no errors.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable SDDM
2. Add theme = "where-is-my-sddm-theme";
3. Reboot

### Expected behavior
The theme should change without any issues.

### Additional context
```
    services.xserver = {
        enable = true;
        videoDrivers = [ "amdgpu" ];
        displayManager.sddm = {
            enable = true;
            wayland.enable = true;
            #theme = "${pkgs.where-is-my-sddm-theme}";
            theme = "where-is-my-sddm-theme";
        };
    };

    environment.systemPackages = with pkgs; [
        where-is-my-sddm-theme
    ];
```
Also, typing sddm in the terminal returns:
```
[15:09:49.047] (II) DAEMON: Initializing...
[15:09:49.052] (II) DAEMON: Starting...
[15:09:49.053] (II) DAEMON: Logind interface found
[15:09:49.054] (II) DAEMON: Adding new display...
[15:09:49.055] (II) DAEMON: Loaded empty theme configuration
[15:09:49.056] (II) DAEMON: Using VT 7
[15:09:49.056] (II) DAEMON: Display server started.
[15:09:49.056] (II) DAEMON: Socket server starting...
[15:09:49.057] (II) DAEMON: Socket server started.
[15:09:49.057] (WW) DAEMON: Failed to change owner of the socket
```

### Maintainers

@name-snrl 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4-zen1, NixOS, 24.05 (Uakari), 24.05.20231209.666fc80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274710
