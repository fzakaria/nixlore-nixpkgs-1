From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nh: system fails to boot if `flake` is not set/set to a wrong value
Date: Sun, 28 Jul 2024 03:58:53 +0000
Message-ID: <330571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330571
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I had set the following in `configuration.nix`:
```
  programs = {
    nh = {
      enable = true;
      clean = {
        enable = true;
        extraArgs = "--keep 3 --keep-since 14d";
      };
      flake = "oldPath"; 
    };
  };
```
I then changed the location of the flake, *commented out* the `flake` value in `configuration.nix` and set the new FLAKE environment variable in my user shell. The new generation was applied successfully but upon rebooting, the system stopped after reaching the Timers target with a forever blinking underscore and no error message.

After setting the `flake` value in `configuration.nix` to the new location, the system booted successfully.

I didn't expect this behaviour and it took me some time to figure it out. Is it possible to improve this behaviour?

### Steps To Reproduce
Steps to reproduce the behavior:
1. see above

### Expected behavior
System boots successfully or throws an error while building the new generation.

### Notify maintainers
@viperML

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.0, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330571
