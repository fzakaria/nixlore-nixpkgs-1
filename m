From: "yodaldevoid" <yodaldevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: power.ups.upsmon.settings doesn't allow RUN_AS_USER to be set
Date: Sun, 09 Jun 2024 17:13:13 +0000
Message-ID: <318582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318582
X-GitHub-Login: yodaldevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The UPS module allows additional settings for the upsmon.conf file to be specified. `RUN_AS_USER` is a setting defined with a default of "root", and if anything else is specified an error is thrown at build time.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add the following configuration to a NixOS configuration
  - `power.ups.upsmon.settings.RUN_AS_USER = "otheruser";` 
2. Run `sudo nixos-rebuild switch`

### Expected behavior
The configuration value of `RUN_AS_USER otheruser` in /etc/nut/upsmon.conf.

### Additional context
It looks like the default `RUN_AS_USER` value is missing `mkdefault`. https://github.com/NixOS/nixpkgs/blob/9b5328b7f761a7bbdc0e332ac4cf076a3eedb89b/nixos/modules/services/monitoring/ups.nix#L331

### Notify maintainers

@Majiir 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 23.11 (Tapir), 23.11.7503.a2e1d0414259`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318582
