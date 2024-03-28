From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyprshade: systemd user service fails to find hyprctl
Date: Thu, 28 Mar 2024 02:54:26 +0000
Message-ID: <299641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299641
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hyprshade works as expected, but the systemd service provided by `hyprshade install` fails to run due to an inability to find `hyprctl`.

### Steps To Reproduce
1. Install hyprland and hyprshade
2. Configure shader (eg. blue light filtering) to run at certain times.
3. Run `hyprshade install` to generate a user service to automatically run in the background with hyprshade.service and hyprshade.timer.
4. Run `systemctl enable --now --user hyprshade` to enable the generated user service.
5. Wait for failure at the time designated in your hyprshade configuration.

### Expected behavior
Hyprshade should have access to and call `hyprctl` appropriately.

### Additional context
```console
[aly@lavaridge:~] $ systemctl status --user hyprshade
× hyprshade.service - Apply screen filter
     Loaded: loaded (/home/aly/.config/systemd/user/hyprshade.service; static)
     Active: failed (Result: exit-code) since Wed 2024-03-27 22:36:17 EDT; 7s ago
TriggeredBy: ● hyprshade.timer
    Process: 121131 ExecStart=/nix/store/fvp8yqym166bg7s26r01pnf35gapq374-python3.11-hyprshade-3.2.1/bin/hyprshade auto (code>
   Main PID: 121131 (code=exited, status=1/FAILURE)
        CPU: 45ms

Mar 27 22:36:17 lavaridge systemd[2170]: Starting Apply screen filter...
Mar 27 22:36:17 lavaridge hyprshade[121131]: Error: [Errno 2] No such file or directory: 'hyprctl'
Mar 27 22:36:17 lavaridge systemd[2170]: hyprshade.service: Main process exited, code=exited, status=1/FAILURE1
```

```console
[aly@lavaridge:~] $ cat .config/systemd/user/hyprshade.service 
[Unit]
Description=Apply screen filter

[Service]
Type=oneshot
ExecStart=/nix/store/fvp8yqym166bg7s26r01pnf35gapq374-python3.11-hyprshade-3.2.1/bin/hyprshade auto
```

```console
[aly@lavaridge:~] $ cat .config/hypr/hyprshade.toml 
[[shades]]
name = "blue-light-filter"
start_time = 19:00:00
end_time = 06:00:00   # optional if you have more than one shade with start_time
```

### Notify maintainers

@willswats 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[aly@lavaridge:~] $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240325.57e6b3a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/161i7cxz0w0raqmrj88z86cj66babp9z-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299641
