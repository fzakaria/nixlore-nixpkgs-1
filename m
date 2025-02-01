From: "C0Florent" <C0Florent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs.hyprland: brightness doesn't work by default
Date: Sat, 01 Feb 2025 22:51:59 +0000
Message-ID: <378681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378681
X-GitHub-Login: C0Florent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The default `hyprland.conf` generated when first enabling `programs.hyprland.enable = true` tries to make it possible to set screen brightness, but it doesn't work at first.

See additional context for more details, but in short, the bindings depend on the `brightnessctl` program, but nothing is done to make this program available to hyprland.

### Steps to reproduce

1. Activate the NixOS option `programs.hyprland.enable = true` without an existing configuration, without brightnessctl explicitly installed
2. Enter Hyprland via the added desktop entry
3. Try hitting the "brightness up" and "brightness down" keys (on a laptop for instance)
4. Notice the brightness doesn't change

### Expected behaviour

The brightness shoud be controllable using the defined bindings

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

When enabling `programs.hyprland.enable = true` for the first time, a `hyprland.conf` is automatically generated to give the user some basic tools to work with. The generated config includes bindings to control screen brightness:
```
bindel = ,XF86MonBrightnessUp, exec, brightnessctl s 10%+
bindel = ,XF86MonBrightnessDown, exec, brightnessctl s 10%-
```
Those bindings rely on `brightnessctl` being installed on the system, which it isn't by default.

I think a simple fix would be to add `pkgs.brightnessctl` to `environment.systemPackages` or something similar when `programs.hyprland.enabled` is set to true.

It may be relevant to also check for other generated bindings to make sure they all work by default.

I am not very familiar with the NixOS ecosystem yet so I don't feel like submitting a PR myself, but I would happily have a look at a PR that addresses this to be able to able to make similar fixes myself next time.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11.20241225.4005c3f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/smgkshm3r00a4rl7gw5ymgfqsd2k573l-source`



### Notify maintainers

@fufexan 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/378681
