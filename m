From: "petertrotman" <petertrotman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca slicer not working
Date: Sun, 15 Feb 2026 13:17:49 +0000
Message-ID: <345590.c3904433594@nixpkgs.nixlore.dev>
In-Reply-To: <345590@nixpkgs.nixlore.dev>
References: <345590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345590#issuecomment-3904433594
X-GitHub-Login: petertrotman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to @Rucadi 's fix, orca-slicer is now already wrapped, so that solution no longer works, here is a working version that adds the required environment to the wrapping (pkg definition not overlay).

```
    (pkgs.orca-slicer.overrideAttrs (prev: {
      preFixup = (prev.preFixup or "") + ''
        gappsWrapperArgs+=(
          --set __GLX_VENDOR_LIBRARY_NAME mesa
          --set __EGL_VENDOR_LIBRARY_FILENAMES /run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json
          --set MESA_LOADER_DRIVER_OVERRIDE zink
          --set GALLIUM_DRIVER zink
          --set WEBKIT_DISABLE_DMABUF_RENDERER 1
        )
      '';
    }))

```
