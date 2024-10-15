From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RetroArch falls back to an older core, not referenced by the package
Date: Tue, 15 Oct 2024 20:50:53 +0000
Message-ID: <348881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348881
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know if this bug is placed here appropriately, but as of now, I do not know a better location (& if this behavior from RetroArch has any consequences for OSes other than NixOS).

### Describe the bug
When installing RetroArch as described in the NixOS Wiki (see also example code below), RetroArch remembers the location of the cores in `~/.config/retroarch/retroarch.cfg`. More precisely, it remembers the path for the package `retroarch-with-cores` in the setting `libretro_directory`, as e.g.:
```
libretro_directory = "/nix/store/9zblj7d2idpw4kc02hmrjagq85h0jvap-retroarch-with-cores-1.18.0/lib/retroarch/cores"
```
@thiagokokada mentioned [here](https://github.com/NixOS/nixpkgs/issues/146402#issuecomment-980783049) that RetroArch ignores those settings on launch because of auto detection. I can confirm that only on the first launch of a game. On the second launch, RetroArch "falls back" to using an older core (assuming it is available).

I discovered this while patching a RetroArch core.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build & Switch to system with following config:
```nix
{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    (retroarch.override {
      cores = with libretro; [
        dolphin
      ];
    })
  ];
}
```
2. Launch RetroArch on that system (so that the `retroarch.cfg` gets deployed)
3. Build & Switch to system with following config instead (name change makes it easier to verify that older core is used):
```nix
{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    (retroarch.override {
      cores = with libretro; [
		(dolphin.overrideAttrs (old: {
          patches = (old.patches or [ ]) ++ [''
            diff --git a/Source/Core/DolphinLibretro/Main.cpp b/Source/Core/DolphinLibretro/Main.cpp
			index 9ce0e4d43e..bb84949f41 100644
			--- a/Source/Core/DolphinLibretro/Main.cpp
			+++ b/Source/Core/DolphinLibretro/Main.cpp
			@@ -139,7 +139,7 @@ void retro_get_system_info(retro_system_info* info)
			   info->need_fullpath = true;
			   info->valid_extensions = "elf|dol|gcm|iso|tgc|wbfs|ciso|gcz|wad|wia|rvz|m3u";
			   info->library_version = Common::scm_desc_str.c_str();
			-  info->library_name = "dolphin-emu";
			+  info->library_name = "dolphin-emu (modified)";
			   info->block_extract = true;
			 }
          ''];
        }))
      ];
    })
  ];
}
```
4. Launch RetroArch again
5. Load game for that core (here `dolphin`) & verify in RetroArch Quick Menu that "dolphin-emu (modified)" is shown
6. "Close Content"
7. Load the same game again & verify that now "dolphin-emu" is shown

### Expected behavior
The new core should always be used.

### Additional context
For completeness, my retroarch remembered following nix store paths in its auto-generated config file:
```
assets_directory = "/nix/store/wq6w62bqw30110rzwacza1fwmm93lcpk-retroarch-assets-1.17.0-unstable-2024-04-24/share/retroarch/assets"
joypad_autoconfig_dir = "/nix/store/yd1683h6la849g9ykwg8hbkcf8246l16-retroarch-joypad-autoconfig-1.18.1/share/libretro/autoconfig"
libretro_directory = "/nix/store/9zblj7d2idpw4kc02hmrjagq85h0jvap-retroarch-with-cores-1.18.0/lib/retroarch/cores"
libretro_info_path = "/nix/store/iqwbvqn5zpsyrdyzknsp682n0sdwdba6-libretro-core-info-1.18.0/share/retroarch/cores"
```
The `.retroarch-wrapper` launches RetroArch with a `declarative-retroarch.cfg`, which overrides the values of `assets_dir`, `joypad_autoconfig_dir` and `libretro_info_path`, but not `libretro_directory`.
So I do not understand, how RetroArch is even getting the "new value" for `libretro_directory` which it uses at first.

### Notify maintainers

libretro team: @aanderse @edwtjo @thiagokokada

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.20240922.23cbb25`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/rqicl40jqw5d93l43s1xq0bm6yy0gpx4-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348881
