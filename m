From: "rachitvrma" <rachitvrma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/uwsm: arguments cannot be passed to compositor binaries
Date: Tue, 17 Jun 2025 07:57:17 +0000
Message-ID: <417468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417468
X-GitHub-Login: rachitvrma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

https://github.com/NixOS/nixpkgs/blob/02cad84bb5e9d526479dfc24ad1c602240ad9960/nixos/modules/programs/wayland/uwsm.nix#L19


```
man uwsm

 uwsm start [-h] [-D name[:name...]] [-a|-e] [-N Name] [-C Comment] [-S|-A] [-o] [-n] -- compositor [args ...]

           -F                  Hardcode mode, always write command line to unit drop-ins and use full paths.
           -D name[:name...]   Names to fill XDG_CURRENT_DESKTOP with (:-separated). Existing var content is a starting point if no active session is running.
           -a                  Append desktop names set by -D to other sources (default).
           -e                  Use desktop names set by -D exclusively, discard other sources.
           -N Name             Fancy name for compositor (filled from Desktop Entry by default).
           -C Comment          Fancy description for compositor (filled from Desktop Entry by default).
           -S                  Launch compositor in session.slice (default).
           -A                  Launch compositor in app.slice.
           -g S                Wait for S seconds for system graphical.target in queue and warn if timed out or not in queue (default: 60, negative to disable).
           -G S                Wait for S seconds for system graphical.target in queue and abort if timed out or not in queue (overrides -g, default: -1, (disabled)).
           -o                  Only generate units, but do not start.
           -n                  Dry run, do not write or start anything.

       The first argument of the compositor command line acts as an ID and should be either one of:
       •   Executable name
       •   Desktop Entry ID (optionally with ":"-delimited action ID)
       •   Special value:
           •   select - invoke menu to select compositor.
           •   default - run previously selected compositor (or select if no selection was saved).

       If given as path, hardcode mode will be used implicitly.

       Always use "--" to disambiguate dashed arguments intended for compositor itself.
```

Passing `--session` flag for niri, automatically goes to uwsm. 

Intended to start 
```
uwsm start -S -F -- niri --session
```
But starts 
```
uwsm start -S -F niri --session
```

Error: 
```
 uwsm_start[10877]: .uwsm-wrapped: error: unrecognized arguments: --session
```

### Steps to reproduce

```
{ pkgs, ... }: {
  programs = {
    niri = {
      enable = true;
      package = pkgs.niri;
    };

    uwsm = {
      enable = true;
      waylandCompositors = {
        niri = {
          prettyName = "niri";
          comment = "Niri compositor managed by UWSM";
          binPath = "/run/current-system/sw/bin/niri --session";
        };
      };
    };
  };
  security.pam.services.hyprlock = { };
}
```

in configuration.nix

### Expected behaviour

Niri starts with the passed flags.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.15.1, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@JohnRTitor 
@kai-tub 
@Vladimir-csp 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417468
