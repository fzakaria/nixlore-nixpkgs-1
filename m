From: "richardtjornhammar" <richardtjornhammar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: adjusted build script suggestion to ensure more games run
Date: Sun, 04 May 2025 20:41:54 +0000
Message-ID: <404205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404205
X-GitHub-Login: richardtjornhammar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The issue I was having was that some games exited without useful error messages and it was most likely due to some sort of linking issue.

I had issues with the steam package on nix and getting games (like BG3) to run as intended. Reverted to the flatpak steam version to get around it because I couldn't make sense of the issue (things worked in flatpak). Then I created this environment shell and it worked as intended:

`

# steam-rebuild.nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    steam
    xorg.libX11
    xorg.libXcursor
    xorg.libXi
    xorg.libXrandr
    libpulseaudio
    libglvnd
    mesa
    vulkan-loader
    vulkan-tools
    vulkan-validation-layers
    gamemode
    glib
    gnome.zenity  # Some games need this for dialogues
  ];

  shellHook = ''
    export STEAM_EXTRA_COMPAT_TOOLS_PATHS="$HOME/.steam/root/compatibilitytools.d"
    export MESA_GL_VERSION_OVERRIDE=4.5
    export MESA_VK_DEVICE_SELECT=1
    export VK_ICD_FILENAMES=${pkgs.vulkan-loader}/etc/vulkan/icd.d/nvidia_icd.json:${pkgs.vulkan-loader}/etc/vulkan/icd.d/intel_icd.x86_64.json
    export VK_LAYER_PATH=${pkgs.vulkan-validation-layers}/etc/vulkan/explicit_layer.d
    export LD_LIBRARY_PATH="${pkgs.libglvnd}/lib:${pkgs.mesa}/lib:${pkgs.vulkan-loader}/lib:$LD_LIBRARY_PATH"
    export PATH=$PATH:${pkgs.gamemode}/bin
  '';
}

`

Now the issue I had was resolved.

### Steps to reproduce

I am running an i3 only (no DE) NixOS system on a legacy rig (Xeon+Quadro RTX 4000) and was using this configuration: https://github.com/richardtjornhammar/rixcfgs/blob/master/code/configurations/configuration.nix

After installing running steam and installing games some would work and others fail.

### Expected behaviour

working execution of steam games running well using flatpak on the same rig.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 24.11 (Vicuna), 24.11.713790.2b4230bf03de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(richardt): `""`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/home/richardt/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404205
