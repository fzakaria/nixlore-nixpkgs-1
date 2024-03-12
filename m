From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Autologin broken with Plasma6 on Nvidia
Date: Tue, 12 Mar 2024 04:15:43 +0000
Message-ID: <295218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295218
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Plasma 6 on my RTX 3080 system works, but only with autologin disabled.  With it enabled, my system instead boots to a virtual console with a blinking cursor, without even failing back to the SDDM login screen.

### Steps To Reproduce
Apply the following to the NixOS system configuration and reboot.
```nix
  hardware.opengl = {
    enable = true;
    driSupport32Bit = true;
  };
  hardware.nvidia = {
    modesetting.enable = true;
    nvidiaPersistenced = true;
    package = config.boot.kernelPackages.nvidiaPackages.vulkan_beta;
    open = true;
  };

  services.xserver = {
    enable = true;
    videoDrivers = ["nvidia"];
    displayManager = {
      sddm.enable = true;
      autoLogin.user = "bob";
    };
    desktopManager.plasma6.enable = true;
    wacom.enable = true;
  };
```

### Expected behavior
The system to boot into a Plasma 6 session for user "bob".

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers
@NixOS/qt-kde

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix shell nixpkgs#nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.21, NixOS, 24.05 (Uakari), 24.05.20240309.3030f18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```

System NixOS flake `nixpkgs` input revision (from `nix flake metadata`):
```
Inputs:
└───nixpkgs: github:NixOS/nixpkgs/3030f185ba6a4bf4f18b87f345f104e6a6961f34
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295218
