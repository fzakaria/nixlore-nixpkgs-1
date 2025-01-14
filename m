From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/home-assistant: Imperial unit system deprecated, cannot set new option
Date: Tue, 14 Jan 2025 09:05:51 +0000
Message-ID: <373674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373674
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Setting `services.home-assistant.config.homeassistant.unit_system` to `imperial` causes the following error to be shown inside of home assistant:

> **The imperial unit system is deprecated**
>  *Warning ⸱ Reported by Home Assistant Core Integration*
> The imperial unit system is deprecated and your system is currently using us customary. Please update your configuration to use the us customary unit system and reload the core configuration to fix this issue.

The correct value to use is `us_customary` but setting the option to that throws an error while trying to build the config:
```
error: A definition for option `services.home-assistant.config.homeassistant.unit_system' is not of type `null or one of "metric", "imperial"'. Definition values:
       - In `/nix/store/bc3d7zgqpx1g9vhjf0mi95ajy2kvjc7y-source/nixosModules/home-assistant.nix': "us_customary"
```


### Steps to reproduce

1. Set `services.home-assistant.config.homeassistant.unit_system` to `imperial`
2. Warning about deprecation
3. Set `services.home-assistant.config.homeassistant.unit_system` to `us_customary`
4. Get error building configuration

### Expected behaviour

Setting `unit_system` to `us_customary` should not throw an error

### Screenshots

![image](https://github.com/user-attachments/assets/eb186d40-ff71-4b03-8156-6e8bbe3b0ea3)


### Relevant log output

_No response_

### Additional context

https://github.com/home-assistant/core/pull/130979
https://www.home-assistant.io/integrations/homeassistant/#unit_system

I am running nixos-24.11 for my main system but using the home-assistant package and module from nixos-unstable ([As described in the wiki](https://wiki.nixos.org/wiki/Home_Assistant#Tracking_the_latest_release))

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nullcube/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nullcube/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nullcube/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nullcube/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6dxshp2qaas92v7d36baf7y95q0v98dn-lix-2.91.1/share`
 - nixpkgs: `/nix/store/zd5dgszslv09jzybcpf25gpl12s6r2d9-source`

### Notify maintainers

@Mic92 @fabaff @mweinelt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373674
