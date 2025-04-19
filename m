From: "florensie" <florensie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-pipewire-audio-capture: localization missing
Date: Sat, 19 Apr 2025 16:48:00 +0000
Message-ID: <400117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400117
X-GitHub-Login: florensie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`obs-studio-plugins.obs-pipewire-audio-capture` appears to be missing its localizations. The following warning is logged:

```
warning: Failed to load 'en-US' text for module: 'linux-pipewire-audio.so'
```

The interface is untranslated (shows translation keys):

![Image](https://github.com/user-attachments/assets/0561e5fd-58a3-4eda-9f12-b21aa9b1b8bc)

It should look more like this (from the [readme of the upstream](https://github.com/dimtpap/obs-pipewire-audio-capture/blob/main/README.md)):

![Image](https://github.com/user-attachments/assets/cfa1bebb-8d93-4352-8e50-8edf75585f9b)

### Steps to reproduce

1. Enable OBS with the `obs-pipewire-audio-capture` plugin:
```nix
programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
        obs-pipewire-audio-capture
    ];
};
```

2. Start `obs` in your terminal. The before mentioned warning is logged early on.
3. In the application, create any of the pipewire sources added by the plugin, the interface is untranslated.

### Expected behaviour

Interface is translated, no warnings logged

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05pre778048.2c8d3f48d339`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@Elinvention @fxzzi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/400117
