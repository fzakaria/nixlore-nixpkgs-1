From: "de-abreu" <de-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: writers.scripts.nix: Lua script fails to be built due to line length constraints
Date: Tue, 18 Feb 2025 23:19:39 +0000
Message-ID: <383195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383195
X-GitHub-Login: de-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The following script cannot be built as some of its lines (all that contain ${bctl}) go over the 120 character limit that triggers a warning message:
```lua
{ pkgs, ... } : let
    bctl = "${pkgs.brightnessctl}/bin/brightnessctl -d dell::kbd_backlight";
    adjust_kbd_backlight = pkgs.writers.writeLuaBin "adjust_kbd_backlight" {} 
        # Lua
        ''
        local handle = io.popen("${bctl} get")
        local next = (tonumber(handle:read("*a")) + 1) % 3
        handle:close()
 
        os.execute("${bctl} set" .. next)
        '';
in {
    home.packages = [adjust_kbd_backlight];
}
```
Upon receiving the warning message, `nixos-rebuild switch` stops.

### Steps to reproduce

Add the above script to your configuration and attempt to run `nixos-rebuild switch`

### Expected behaviour

The build is completed without errors or warnings.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.20250126.4e96537`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/50yickar04m51aqnc43gxf45g2i0n3k9-source`


### Notify maintainers

@tulilirockz @Lassulus 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383195
