From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: allow selecting qt5 or 6 and gtk3 or 4
Date: Thu, 04 Jul 2024 20:28:17 +0000
Message-ID: <292148.c2209535598@nixpkgs.nixlore.dev>
In-Reply-To: <292148@nixpkgs.nixlore.dev>
References: <292148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292148#issuecomment-2209535598
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I confirm that for Plasma 6 the following does the trick :
> 
> ```nix
> cus_vivaldi = pkgs.vivaldi.overrideAttrs (oldAttrs: {
>       dontWrapQtApps = false;
>       dontPatchELF = true;
>       nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.kdePackages.wrapQtAppsHook ];
>     });
> ```

for me this now lets me start it from terminal again, but the taskbar icon just does nothing after some short loading.
it worked with 

```nix
vivaldi.override { commandLineArgs = "--disable-features=AllowQt"; };
```

for quite some time but after the last update it just stopped working. using the wrapQtAppsHook i can at least open it in the terminal now, but i cant figure out what is still wrong with the icon alone

edit:

something i just found out is that if I attempt to run the pkg that is referenced in the .desktop file it does not work, but if i add a command line parameter it does start up

```bash
❯ /nix/store/i5324pwbijs0r0prh4x2ds4yrkv5w8vk-vivaldi-6.8.3381.46/bin/vivaldi
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.

[0704/232857.071733:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0704/232857.071986:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0704/232857.073038:ERROR:process_memory_range.cc(75)] read out of range
fish: Job 1, '/nix/store/i5324pwbijs0r0prh4x2…' terminated by signal SIGABRT (Abort)
❯ /nix/store/i5324pwbijs0r0prh4x2ds4yrkv5w8vk-vivaldi-6.8.3381.46/bin/vivaldi --ozone-platform=wayland
libEGL warning: egl: failed to create dri2 screen
DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.
MESA: error: ZINK: failed to choose pdev
libEGL warning: egl: failed to create dri2 screen
libEGL warning: egl: failed to create dri2 screen
DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.
MESA: error: ZINK: failed to choose pdev
libEGL warning: egl: failed to create dri2 screen
[221184:221184:0704/232905.987894:ERROR:viz_main_impl.cc(166)] Exiting GPU process due to errors during initialization
libEGL warning: egl: failed to create dri2 screen
DRM kernel driver 'nvidia-drm' in use. NVK requires nouv
```

my current overlay looks like this:

```nix
final: prev: {
  vivaldi = (prev.vivaldi.overrideAttrs (oldAttrs: {
    dontWrapQtApps = false;
    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
    channels.unstable.kdePackages.wrapQtAppsHook ];
  })).override {
    commandLineArgs = ''
      -enable-features=UseOzonePlatform
      --ozone-platform=wayland
      --ozone-platform-hint=auto
      --enable-features=WaylandWindowDecorations 
    '';
  };
}
```
