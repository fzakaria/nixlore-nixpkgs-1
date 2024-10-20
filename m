From: "tootbrute" <tootbrute@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MissionCenter Flatpak: Call to Gatherer Ping method failed
Date: Sun, 20 Oct 2024 07:47:06 +0000
Message-ID: <349957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349957
X-GitHub-Login: tootbrute
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
MissionCenter Flatpak fails when trying to run it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `flatpak install flathub io.missioncenter.MissionCenter`
2. `flatpak run io.missioncenter.MissionCenter`
3. error message

### Expected behavior
The flatpak should run without error.

### Screenshots
![image](https://github.com/user-attachments/assets/a578d232-04a9-4649-9338-c5c0281f865f)

### Additional context
```
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
sh: line 1: /var/lib/flatpak/app/io.missioncenter.MissionCenter/x86_64/stable/b997aa6e3b70f89d6e89be584e157c703a2cfbcfc01c6ade71a07c881d8a0651/files/bin/missioncenter-gatherer-musl: cannot execute: required file not found
Portal call failed: Failed to start command: Failed to execute child process “missioncenter-gatherer” (No such file or directory)
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:763: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:794: FINISHME: support more multi-planar formats with DRM modifiers

(missioncenter:2): MissionCenter::Gatherer-CRITICAL **: 15:33:07.268: Call to Gatherer Ping method failed on try 0: The name io.missioncenter.MissionCenter.Gatherer was not provided by any .service files
sh: line 1: /var/lib/flatpak/app/io.missioncenter.MissionCenter/x86_64/stable/b997aa6e3b70f89d6e89be584e157c703a2cfbcfc01c6ade71a07c881d8a0651/files/bin/missioncenter-gatherer-musl: cannot execute: required file not found
Portal call failed: Failed to start command: Failed to execute child process “missioncenter-gatherer” (No such file or directory)
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:763: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:794: FINISHME: support more multi-planar formats with DRM modifiers

(missioncenter:2): MissionCenter::Gatherer-CRITICAL **: 15:33:07.268: Call to Gatherer Ping method failed on try 0: The name io.missioncenter.MissionCenter.Gatherer was not provided by any .service files
```
### Notify maintainers

Not sure who is the maintainer. Maybe just the flatpak maintainers? I'm not sure if this is a Nix problem but I can make this flatpak work in Fedora and Bluefin (Fedora Silverblue).

### Metadata

```
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.05 (Uakari), 24.05.20241007.1bfbbbe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/a2gnsay8asfn2kqghz12nhw196cnmf8h-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349957
