From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: enable more arm drivers on x86, improve customizability
Date: Wed, 09 Jul 2025 00:03:12 +0000
Message-ID: <423663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423663
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the mesa package builds `asahi` and `panfrost` gallium-drivers (only `asahi` Vulkan though) on non-ARM "for cross tools".

However for emulation (e.g. with FEX-Emu) it would be really useful to have the other Arm drivers available in pre-cached x86_64 and i686 packages. The emulators are getting the ability to substitute emulated libraries with host ones (https://github.com/NixOS/nixpkgs/pull/413255) but that doesn't work with all applications yet, so drivers built for the emulated architecture are still used rather often.

Building x86 Mesa right now on an Arm machine with a `mesa.override { … }` to add drivers involves either running the compiler in emulation (slow) or cross-compiling (rebuilds the whole dependency chain, ugh).

Also the customization of the drivers via `override` feels half-baked since some things in the package are unconditionally hardcoded to depend on some drivers being present. At least:

- if you kick out `"microsoft-experimental"`, package build will fail due to the `spirv2dxil` output failing to build (its existence is hardcoded)
- `gallium-xa` is hardcoded to `true` so building with only `"freedreno"` fails due to no drivers implementing `xa`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423663
