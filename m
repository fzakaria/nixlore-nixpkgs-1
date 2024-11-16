From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild output within nixos-enter is confusing
Date: Sat, 16 Nov 2024 10:03:05 +0000
Message-ID: <356432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356432
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `nixos-rebuild` in a `nixos-enter`, there are two messages it can output that are really confusing.

1. We try `systemd-run` to check if it's working, so that we can avoid using it if it isn't: https://github.com/NixOS/nixpkgs/blob/511664f887644142fd07a4cb91ac363007690e8c/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L871-L872 But because we're running in a chroot, we get this message:
    ```
    System has not been booted with systemd as init system (PID 1). Can't operate.
    Failed to connect to bus: Host is down
    ```
    And we don't get the log message explaining this because it uses `logVerbose`. Ideally we should not see this error message at all.
2. If a user mistakenly uses `nixos-rebuild switch` or `nixos-rebuild test`, the output is more like this:
    ```
    System has not been booted with systemd as init system (PID 1). Can't operate.
    Failed to connect to bus: Host is down
    Error: Failed to open dbus connection

    Caused by:
        Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
    warning: error(s) occurred while switching to the new configuration
    ```
    Instead, both `nixos-rebuild` and `switch-to-configuration` should be checking if it even makes sense to attempt `switch` or `test`. Upstream systemd recommends checking for the existence of a directory at `/run/systemd/system` to check if we're running with systemd.



/cc @emilazy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356432
