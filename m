From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca slicer not working
Date: Fri, 22 Aug 2025 10:15:32 +0000
Message-ID: <345590.c3213852487@nixpkgs.nixlore.dev>
In-Reply-To: <345590@nixpkgs.nixlore.dev>
References: <345590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345590#issuecomment-3213852487
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dug a bit more into this issue, and apparently Orca Slicer fixed this issue, but only with the AppImage release. The way they fixed this is by using Zink on Wayland with Nvidia GPUs. The way to do the same on NixOS is with the following command:
> 
> ```
> env __GLX_VENDOR_LIBRARY_NAME=mesa __EGL_VENDOR_LIBRARY_FILENAMES=/run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json MESA_LOADER_DRIVER_OVERRIDE=zink GALLIUM_DRIVER=zink WEBKIT_DISABLE_DMABUF_RENDERER=1 orca-slicer
> ```
> 
> This makes Orca Slicer work without problems and still preserves GPU acceleration, unlike all the solutions above. This way moving big objects around in the preview tab doesn't become a slideshow.

Can confirm this works, thank you very much.

Didn't want to complicate myself too much so just copied the command and created the overlay:

```
      orca-slicer-overlay = final: prev: {
        orca-slicer = prev.orca-slicer.overrideAttrs (old: {
          postInstall = (old.postInstall or "") + ''
            mv $out/bin/orca-slicer $out/bin/.orca-slicer-wrapped
            echo "env __GLX_VENDOR_LIBRARY_NAME=mesa __EGL_VENDOR_LIBRARY_FILENAMES=/run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json MESA_LOADER_DRIVER_OVERRIDE=zink GALLIUM_DRIVER=zink WEBKIT_DISABLE_DMABUF_RENDERER=1 $out/bin/.orca-slicer-wrapped" > $out/bin/orca-slicer
            chmod +x $out/bin/orca-slicer
          '';
        });
      };
```
