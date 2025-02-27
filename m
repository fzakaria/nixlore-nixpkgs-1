From: "andreashgk" <andreashgk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prismlauncher: Crash when opening file picker
Date: Thu, 27 Feb 2025 21:38:46 +0000
Message-ID: <385645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385645
X-GitHub-Login: andreashgk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Anything that should cause a file picker dialog to open crashes prismlauncher instead. This happens for instance when pressing `Add to Minecraft.jar` as described in the steps to reproduce or other

### Steps to reproduce

1. Create a new minecraft instance or find an existing instance
2. Edit the instance
3. Navigate to `Version` in the edit menu
4. Click `Add to Minecraft.jar`

Prismlauncher will now crash

### Expected behaviour

A file picker should open

### Screenshots

_No response_

### Relevant log output

```console
...
     2.846 D | Parsing Mojang response...
     2.846 D | Mojang response is valid.
     2.846 D | AuthFlow: "Fetching Xbox profile."
     2.846 D | Getting Xbox profile...
     3.906 D | AuthFlow: "Determining game ownership."
     3.906 D | Getting entitlements...
     4.371 D | Parsing Minecraft entitlements...
     4.371 D | AuthFlow: "Fetching the Minecraft profile."

(prismlauncher:149634): GLib-GIO-ERROR **: 22:20:26.305: Settings schema 'org.gtk.Settings.FileChooser' is not installed
zsh: trace trap (core dumped)  prismlauncher
```

### Additional context

I am on hyprland.
Other gtk apps file pickers do work for me (I tried with pinta). Going by https://discourse.nixos.org/t/org-gtk-settings-filechooser-is-not-installed-when-running-i3/24373/5 I believe this may be a packaging error.
`programs.dconf.enable` is set to true.

The following command does work: 
```bash
XDG_DATA_DIRS="$XDG_DATA_DIRS:/nix/store/lfjyqlk2q4dk1idfq6lfdqijflx6khqs-gtk+3-3.24.48/share/gsettings-schemas/gtk+3-3.24.48/" prismlauncher
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.3, NixOS, 25.05 (Warbler), 25.05.20250221.32fb99b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - channels(andreas): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/qc7n2v5yl42m2wq59f59ly6igiwljh11-source`

### Notify maintainers

@Minion3665 
@Scrumplex 
@getchoo 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/385645
