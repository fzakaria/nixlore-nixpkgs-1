From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/steam: Steam's desktop session doesn't invoke systemd unit graphical-session.target
Date: Sun, 22 Jun 2025 23:58:21 +0000
Message-ID: <419121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419121
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The desktop session for Steam using gamescope does not invoke systemd unit `graphical-session.target`, thus inhibiting auto startup of services wanted by said systemd unit, e.g Sunshine for remote desktop display streaming.

Perhaps `steam-gamescope` script should be replicating the same graphical-session singles as other DEs?

### Steps to reproduce

Enable `gamescopeSession` for program Steam and `autoStart` for the service Sunshine:

```nix
  programs.steam = {
    enable = true;
    gamescopeSession = {
      enable = true;
    };
  };

  services.sunshine = {
    enable = true;
    autoStart = true;
  };
```

Then re-login the user desktop session and select Steam alongside other listed Wayland and X11 options.

Once Steam's big picture mode has loaded, inspect the service status of Sunshine from a separate TTY:

```
systemctl --user status sunshine.service
```

### Expected behaviour

The systemd status for the user service Sunshine should be now: `active (running)`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

- https://github.com/NixOS/nixpkgs/pull/187507
- https://github.com/NixOS/nixpkgs/pull/294641
- https://github.com/NixOS/nixpkgs/issues/339865

https://github.com/NixOS/nixpkgs/blob/4585b48c6f02d5a712559391ffa87017bd46dbee/nixos/modules/programs/steam.nix#L20-L31

https://github.com/NixOS/nixpkgs/blob/4585b48c6f02d5a712559391ffa87017bd46dbee/nixos/modules/services/networking/sunshine.nix#L169-L175

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250620.b2485d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/qvzh8safmlwl7akk3ffgx1mjw8hs2w76-source`

### Notify maintainers

@atemu @k900 @mkg20001 , @tarantoj @Scrumplex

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419121
