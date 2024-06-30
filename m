From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] Agree on a name for hardware.graphics
Date: Sun, 30 Jun 2024 23:21:44 +0000
Message-ID: <323675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323675
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `hardware.opengl.enable` option, as well as the related `addOpenGLRunpath` hook and the `/run/opengl-driver` path, have been historically very confusing (e.g. it's not obvious one has to "enable opengl" in order to use cuda). https://github.com/NixOS/nixpkgs/issues/141803 introduced an arguably better name for the hook, `addDriverRunpath`: although it's not obvious what a "driver" is until you read the documentation, the new name isn't misleading anymore. It's also less ambiguous as to which characters could be upper-case. The `/run/opengl-driver/lib` is so far kept for compatibility purposes, which is fine because it's mostly invisible to the users. https://github.com/NixOS/nixpkgs/pull/320228 shattered the status quo concerning the nixos option name, introducing `hardware.graphics.enable`. However, this might not yet be the permanent solution.

The hook and the option should have consistent names: `addDriverRunpath` doesn't trivially map into `hardware.graphics.enable`.

A number of alternative names had been suggested[^hardware-gpu][^hardware-accelerators][^impure-drivers]. More notably, an alternative and more fine-grained configuration scheme was proposed by @Atemu[^atemu-scheme].

Common concerns that have been raised:
- `hardware.{gp,}gpu`, `hardware.graphics`, `hardware.opengl`, etc aren't actually just about GPUs, graphics, or OpenGL; these options will concern a variety of external devices (e.g. TPUs) and integrated processors' features, and a variety of software stacks (e.g. Vulkan, OpenCL).
- `hardware.{impure-,}drivers`, `hardware.accelerators`, even if technically correct, are non-suggestive; they're likely to confuse the user on the first encounter.

A related note is that Nixpkgs (`pkgs`) also has options, and some of them concern "accelerators" and "devices": `config.cudaSupport`, `config.cudaCapabilities`, `config.rocmSupport`; @NixOS/cuda-maintainers (CC @NixOS/rocm-maintainers) have been considering to aggregate this kind of options into a hierarchy: e.g. `config.accelerators.{cuda,rocm}.enable` instead of `{cuda,rocm}Support`, `config.accelerators.cuda.gencodes` instead of `cudaCapabilities`, etc. We have also been considering adding similar global configuration options for OpenCL, MKL, etc - which would also fit reasonably well under `config.accelerators`. Whatever the name, Nixpkgs' option names should be consistent with NixOS and the hook too.

CC @Atemu @K900

[^atemu-scheme]: https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-2010803483
[^hardware-gpu]: https://github.com/NixOS/nixpkgs/pull/320228#issuecomment-2183092286
[^impure-drivers]: https://github.com/NixOS/nixpkgs/pull/276558
[^hardware-accelerators]: https://github.com/NixOS/nixpkgs/pull/320228#issuecomment-2171511374

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323675
