From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vkcapture: 1.4.7 -> 1.5.0
Date: Tue, 26 Mar 2024 15:06:13 +0000
Message-ID: <277671.c2020686034@nixpkgs.nixlore.dev>
In-Reply-To: <277671@nixpkgs.nixlore.dev>
References: <277671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277671#issuecomment-2020686034
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are now dlopening libGLX, may require some patching.

Testing out 1.4.9. vkcube & Vulkan games work as expected, but OpenGL games do not (though glxgears does).

`nix-shell -p srb2.out --run 'obs-gamecapture srb2'` (Also happens for 1.4.7)
```
[obs-vkcapture] Init GLX 1.4.9 (64bit)
[obs-vkcapture] Failed to open libX11-xcb.so.1
```
`nix-shell -p ecwolf.out --run 'obs-gamecapture ecwolf'` (Also happens for 1.4.7)
```
[obs-vkcapture] Init GLX 1.4.9 (64bit)
[obs-vkcapture] Failed to open libX11-xcb.so.1
```
`obs-gamecapture flatpak run io.openrct2.OpenRCT2` (Probably to be expected as Flatpak. The flatpak does have access to this location.)
```
ERROR: ld.so: object '/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/$LIB/obs_glcapture/libobs_glcapture.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
```
The difference in binaries:

1.4.9
``` bash
#!/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/sh

if [ "$#" -eq 0 ]; then
    programname=`basename "$0"`
    echo "ERROR: No program supplied"
    echo
    echo "Usage: $programname <program>"
    exit 1
fi

OBS_GLCAPTURE_LIB="/nix/store/npq4wzah724n9nassjkg3frzgr79m5i6-obs-vkcapture-1.4.9/\$LIB/obs_glcapture/libobs_glcapture.so"

exec env LD_PRELOAD="${LD_PRELOAD}${LD_PRELOAD:+:}${OBS_GLCAPTURE_LIB}" \
    OBS_VKCAPTURE=1 \
    "$@"
```
1.4.7
``` bash
#!/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/sh

if [ "$#" -eq 0 ]; then
    programname=`basename "$0"`
    echo "ERROR: No program supplied"
    echo
    echo "Usage: $programname <program>"
    exit 1
fi

OBS_GLCAPTURE_LIBDIR="/nix/store/qnxqjxjavq2kfzvndvzb4gm0vd73f516-obs-vkcapture-1.4.7/\$LIB"
OBS_GLCAPTURE_LIB="libobs_glcapture.so"

if [ -n "${LD_LIBRARY_PATH}" ]; then
    export LD_LIBRARY_PATH="${LD_LIBRARY_PATH}:${OBS_GLCAPTURE_LIBDIR}"
    OBS_GLCAPTURE_PRELOAD="${OBS_GLCAPTURE_LIB}"
else
    OBS_GLCAPTURE_PRELOAD="${OBS_GLCAPTURE_LIBDIR}/${OBS_GLCAPTURE_LIB}"
fi

exec env LD_PRELOAD="${LD_PRELOAD}${LD_PRELOAD:+:}${OBS_GLCAPTURE_PRELOAD}" \
    OBS_VKCAPTURE=1 \
    "$@"

```
