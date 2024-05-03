From: "CarterLi" <CarterLi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Fastfetch] Replace hard coded paths
Date: Fri, 03 May 2024 16:50:10 +0000
Message-ID: <308849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308849
X-GitHub-Login: CarterLi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[Fastfetch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/fa/fastfetch/package.nix) uses `hwdata/pci.ids` and `libdrm/amdgpu.ids` to convert PCI device ID to human-readable product name.

Currently their paths are hard coded as `/usr/share/hwdata/pci.ids` and `/usr/share/libdrm/amdgpu.ids`. It won't work with NixOS of course.

https://github.com/fastfetch-cli/fastfetch/blob/dev/src/detection/gpu/gpu_linux.c#L126-L137

I found some packages that have similar issues. They are patched directly before building: https://github.com/NixOS/nixpkgs/blob/662ae2a0cf412fec9f7ffefa16dc4cb70343814b/pkgs/tools/graphics/mangohud/hardcode-dependencies.patch#L38

Fastfetch needs to be patched too.

### Steps To Reproduce
Steps to reproduce the behavior:

N/A

### Expected behavior

Fastfetch can properly find `pci.ids` and `amdgpu.ids`

### Screenshots

N/A

### Additional context

Reference: https://github.com/fastfetch-cli/fastfetch/issues/855

Fastfetch provided cmake config option [`CUSTOM_PCI_IDS_PATH`](https://github.com/fastfetch-cli/fastfetch/blob/dev/CMakeLists.txt#L81) for `pci.ids` but not for `amdgpu.ids`. I can add one if needed.

### Notify maintainers

@chewblacka @r-ryantm

### Metadata

N/A

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308849
