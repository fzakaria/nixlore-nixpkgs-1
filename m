From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ly: services cannot find WAYLAND_DISPLAY or related variables after log in
Date: Fri, 16 May 2025 18:45:41 +0000
Message-ID: <407700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407700
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I recently migrated from `sddm` to `ly` (using `sway` as window manager) and found out some services that require WAYLAND_DISPLAY (and probably other Wayland related variables) fail at startup, for example `kanshi`, `swayidle` or `wlsunset`:
```
❯ systemctl status --user wlsunset swayidle.service kanshi.service
○ wlsunset.service - Day/night gamma adjustments for Wayland compositors.
     Loaded: loaded (/home/arun/.config/systemd/user/wlsunset.service; enabled; preset: ignored)
     Active: inactive (dead) since Fri 2025-05-16 12:34:23 CST; 5s ago
   Duration: 16ms
 Invocation: b9d417493bd947cb86b7a45f38984f06
    Process: 1911 ExecStart=/nix/store/rjkcscrsi813sd2cdrpqrx3fxvshal54-wlsunset-0.4.0/bin/wlsunset -L -86.2504 -T 6500 -g 1.000000 -l 12.13282 -t 2500 (code=exited, status=1/FAILURE)
   Main PID: 1911 (code=exited, status=1/FAILURE)
   Mem peak: 1.7M
        CPU: 3ms

May 16 12:34:23 arenal systemd[1793]: Started Day/night gamma adjustments for Wayland compositors..
May 16 12:34:23 arenal wlsunset[1911]: failed to create display
May 16 12:34:23 arenal systemd[1793]: wlsunset.service: Main process exited, code=exited, status=1/FAILURE
May 16 12:34:23 arenal systemd[1793]: wlsunset.service: Failed with result 'exit-code'.

○ swayidle.service - Idle manager for Wayland
     Loaded: loaded (/home/arun/.config/systemd/user/swayidle.service; enabled; preset: ignored)
     Active: inactive (dead)
  Condition: start condition unmet at Fri 2025-05-16 12:34:23 CST; 6s ago
             └─ ConditionEnvironment=WAYLAND_DISPLAY was not met
       Docs: man:swayidle(1)

May 16 12:34:23 arenal systemd[1793]: Idle manager for Wayland was skipped because of an unmet condition check (ConditionEnvironment=WAYLAND_DISPLAY).

○ kanshi.service - Dynamic output configuration
     Loaded: loaded (/home/arun/.config/systemd/user/kanshi.service; enabled; preset: ignored)
     Active: inactive (dead)
  Condition: start condition unmet at Fri 2025-05-16 12:34:23 CST; 6s ago
             └─ ConditionEnvironment=WAYLAND_DISPLAY was not met
       Docs: man:kanshi(1)

May 16 12:34:23 arenal systemd[1793]: Dynamic output configuration was skipped because of an unmet condition check (ConditionEnvironment=WAYLAND_DISPLAY).
```
If I restart those services, they start with no problems:
```
❯ systemctl restart --user wlsunset swayidle.service kanshi.service
❯ systemctl status --user wlsunset swayidle.service kanshi.service
● wlsunset.service - Day/night gamma adjustments for Wayland compositors.
     Loaded: loaded (/home/arun/.config/systemd/user/wlsunset.service; enabled; preset: ignored)
     Active: active (running) since Fri 2025-05-16 12:37:16 CST; 1s ago
 Invocation: 7b5538c1e84d4706a0de2b6ebbb1b82b
   Main PID: 2649 (wlsunset)
      Tasks: 1 (limit: 18979)
     Memory: 1.7M (peak: 2M)
        CPU: 37ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/wlsunset.service
             └─2649 /nix/store/rjkcscrsi813sd2cdrpqrx3fxvshal54-wlsunset-0.4.0/bin/wlsunset -L -86.2504>

● swayidle.service - Idle manager for Wayland
     Loaded: loaded (/home/arun/.config/systemd/user/swayidle.service; enabled; preset: ignored)
     Active: active (running) since Fri 2025-05-16 12:37:16 CST; 1s ago
 Invocation: f3348202ac8344c4a5b0105bb559e6de
       Docs: man:swayidle(1)
   Main PID: 2650 (swayidle)
      Tasks: 1 (limit: 18979)
     Memory: 476K (peak: 1.6M)
        CPU: 4ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/swayidle.service
             └─2650 /nix/store/n4jzaxara3a217gbxrifc0zqnvzs8qa6-swayidle-1.8.0/bin/swayidle -w timeout >

● kanshi.service - Dynamic output configuration
     Loaded: loaded (/home/arun/.config/systemd/user/kanshi.service; enabled; preset: ignored)
     Active: active (running) since Fri 2025-05-16 12:37:16 CST; 1s ago
 Invocation: bac56d22beb8473e8801bd21a95406c1
       Docs: man:kanshi(1)
   Main PID: 2651 (kanshi)
      Tasks: 1 (limit: 18979)
     Memory: 516K (peak: 1.7M)
        CPU: 8ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/kanshi.service
             └─2651 /nix/store/yh1ki66avmx55lxzmmwx5hnscfdlv9vb-kanshi-1.7.0/bin/kanshi
```

I built a separate profile again with `sddm` to see if this wasn't related with a flake update, but no issues arose when testing it, so this looks like an issue exclusive to `ly`.

### Steps to reproduce

1- Add the following settings and ensure you have a Wayland window manager enabled:
```nix
{
  services.displayManager.ly.enable = true;
}
```
2- Build system and reboot to the generation created on step above
3- Log in on Ly
4- Open terminal and run `systemctl status --user WAYLAND_SERVICE.service`, replacing WAYLAND_SERVICE with a service that uses Wayland

### Expected behaviour

Services that use Wayland should start with no problems after log in

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
fetching path input 'path:/nix/store/a4lkx9hmv2099n6p1rkzxm481hfw7pwr-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.90, NixOS, 25.05 (Warbler), 25.05.20250512.eaeed95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/bjorn/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/bjorn/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/bjorn/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/bjorn/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/iykbiflksd28lcnj7zm3hr8nvy6y99pm-lix-2.93.0/share`
 - nixpkgs: `/nix/store/a4lkx9hmv2099n6p1rkzxm481hfw7pwr-source`
```

### Notify maintainers

@Vonfry 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/407700
