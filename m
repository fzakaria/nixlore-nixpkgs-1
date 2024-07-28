From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwig-studio: vulkan fails to create a GPU accelerated window surface (Solution: Don't use AMDVLK)
Date: Sun, 28 Jul 2024 04:49:25 +0000
Message-ID: <330577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330577
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vulkan is not working. I have to hit cntl-enter and search for advanced settings and change the engine to OpenGL as a fallback. I've asked on the unofficial discord and nobody seems to have Vulkan working that has responded.

In my logs I get this error when attempting to use Vulkan:

```
[2024-7-27 23:46:53.652 skia info] Using "AMD Radeon RX 6700 XT" vulkan physical device
[2024-7-27 23:46:53.676 skia info] GPU context created
[2024-07-27 23:46:53.688 package-manager info] Finished scanning for available packages
[2024-7-27 23:46:53.788 skia error] vkGetPhysicalDeviceSurfaceCapabilitiesKHR failed: ErrorSurfaceLostKHR
[2024-7-27 23:46:53.788 skia error] failed to create a GPU accelerated window surface, fallback to software presentation
[2024-7-27 23:46:53.813 skia error] vkGetPhysicalDeviceSurfaceCapabilitiesKHR failed: ErrorSurfaceLostKHR
[2024-7-27 23:46:53.813 skia error] failed to create a GPU accelerated window surface, fallback to software presentation
```

@kkoniuszy

-->
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8-zen1, NixOS, 24.11 (Vicuna), 24.11.git.68c9ed8bbed9M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos'

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330577
