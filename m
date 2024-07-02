From: "BloodStainedCrow" <BloodStainedCrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.uptime-kuma.settings.DATA_DIR is not defined as default value
Date: Tue, 02 Jul 2024 17:38:17 +0000
Message-ID: <324105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324105
X-GitHub-Login: BloodStainedCrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting a value for DATA_DIR results in `The option 'services.uptime-kuma.settings.DATA_DIR' has conflicting definition values`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `services.uptime-kuma = {
    enable = true;
    settings = {
      DATA_DIR = "/mnt/tank/uptime-kuma/data";
    };
  };` to your configuration.nix

### Expected behavior
The default value of `/var/lib/uptime-kuma/` gets overwritten by `/mnt/tank/uptime-kuma/data`

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/23032812/57c9c32c-2e9b-4420-97aa-2e8eeb885749)

### Additional context
This is a result of the defualt value for DATA_DIR not being labeled as `mkDefault` in [it's definition](https://github.com/NixOS/nixpkgs/blame/d032c1a6dfad4eedec7e35e91986becc699d7d69/nixos/modules/services/monitoring/uptime-kuma.nix#L39)

### Notify maintainers

@JulienMalka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 24.05 (Uakari), 24.05.20240701.d032c1a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324105
