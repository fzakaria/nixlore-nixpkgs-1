From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/clash-verge: clash-verge.service exits immediately
Date: Fri, 27 Jun 2025 07:41:10 +0000
Message-ID: <420460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420460
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

clash-verge.service exits immediately since the update to 2.3.1 from 2.2.3


### Steps to reproduce
```nix
  programs.clash-verge = {
    enable = true;
    serviceMode = true;
    tunMode = true;
  };
```
1. sudo systemctl start clash-verge.service
2.  systemctl status clash-verge.service
```
○ clash-verge.service - Clash Verge Service Mode
     Loaded: loaded (/etc/systemd/system/clash-verge.service; enabled; preset: ignored)
     Active: inactive (dead) since Fri 2025-06-27 15:20:57 CST; 3s ago
   Duration: 52ms
 Invocation: 4d8482a65a394102b173d16d08a492f8
    Process: 75303 ExecStart=/nix/store/4658w4z0i5w09qanajc3616jk1babfjw-clash-verge-rev-2.3.1/bin/clash-verge-service (code=exited, status=0/SUCCESS)
   Main PID: 75303 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2.7M
        CPU: 20ms

Jun 27 15:20:57 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 15:20:57 desktop systemd[1]: clash-verge.service: Deactivated successfully.
```

### Expected behaviour

It starts and doesn't exit immediately once started

### Screenshots

_No response_

### Relevant log output
I couldn't find better logs other than `journalctl -u clash-verge.service`
```console
Jun 27 14:28:16 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 14:34:59 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 14:34:59 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 14:50:06 desktop systemd[1]: /etc/systemd/system/clash-verge.service:25: Failed to parse address family, ignoring: AF_RAW
Jun 27 14:50:07 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 14:50:07 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 14:50:58 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 14:50:58 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 14:53:02 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 14:53:02 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 14:54:01 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 14:54:01 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 14:54:27 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 14:54:27 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 14:55:05 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 14:55:05 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 14:55:57 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 14:55:57 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 14:56:06 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 14:56:07 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 15:05:26 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 15:05:26 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 15:07:19 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 15:07:19 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 15:08:17 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 15:08:17 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 15:08:24 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 15:08:24 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 15:10:50 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 15:10:50 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 15:11:04 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 15:11:04 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 15:15:34 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 15:15:34 desktop systemd[1]: clash-verge.service: Deactivated successfully.
Jun 27 15:20:51 desktop systemd[1]: /etc/systemd/system/clash-verge.service:25: Failed to parse address family, ignoring: AF_RAW
Jun 27 15:20:57 desktop systemd[1]: Started Clash Verge Service Mode.
Jun 27 15:20:57 desktop systemd[1]: clash-verge.service: Deactivated successfully.
```

### Additional context

I think It's to do with the recent hardening of the service, this service works fine:
```nix
  programs.clash-verge = {
    enable = true;
    serviceMode = false;
    tunMode = true;
  };
  systemd.services.clash-verge = {
    enable = true;
    description = "Clash Verge Service Mode";
    serviceConfig = {
      ExecStart = "${config.programs.clash-verge.package}/bin/clash-verge-service";
      Restart = "on-failure";
    };
    wantedBy = ["multi-user.target"];
  };
```

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20250624.30a61f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source`

### Notify maintainers

@bot-wxt1221 @Guanran928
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
GitHub: https://github.com/NixOS/nixpkgs/issues/420460
