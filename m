From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: Crash on launch
Date: Tue, 11 Mar 2025 08:21:02 +0000
Message-ID: <388300.c2713116111@nixpkgs.nixlore.dev>
In-Reply-To: <388300@nixpkgs.nixlore.dev>
References: <388300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388300#issuecomment-2713116111
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>What GPU do you have and what driver is in-use?

If I’m interpreting the output of `lshw` correctly, the driver is `i915`:
```
       *-display
             product: i915drmfb
             physical id: 2
             bus info: pci@0000:00:02.0
             logical name: /dev/fb0
             version: 09
             width: 64 bits
             clock: 33MHz
             capabilities: bus_master cap_list rom fb
             configuration: depth=32 driver=i915 latency=0 resolution=1920,1080
```
I first tried `lshw | grep -i gpu` and `lshw | grep -i graphic`, but no matches were found.

>What is `glxinfo | grep -i version`?
```sh_session
$ glxinfo
The program 'glxinfo' is not in your PATH. It is provided by several packages.
You can make it available in an ephemeral shell by typing one of the following:
  nix-shell -p mesa-demos
  nix-shell -p virtualgl
  nix-shell -p virtualglLib
```
Both `mesa-demos`’s `glxinfo` and `virtualglLib`’s `glxinfo` say the same (but I didn’t try `virtualgl`’s because that package is much larger):
```
server glx version string: 1.4
client glx version string: 1.4
GLX version: 1.4
    Version: 24.2.8
    Max core profile version: 3.3
    Max compat profile version: 3.3
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 3.0
OpenGL core profile version string: 3.3 (Core Profile) Mesa 24.2.8
OpenGL core profile shading language version string: 3.30
OpenGL version string: 3.3 (Compatibility Profile) Mesa 24.2.8
OpenGL shading language version string: 3.30
OpenGL ES profile version string: OpenGL ES 3.0 Mesa 24.2.8
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.00
```
From the full output of (`mesa-demos`’s) `glxinfo`, I guess the GPU is this:
```
Extended renderer info (GLX_MESA_query_renderer):
    Vendor: Intel (0x8086)
    Device: Mesa Intel(R) HD Graphics 2000 (SNB GT1) (0x102)
    Version: 24.2.8
    Accelerated: yes
    Video memory: 1536MB
    Unified memory: yes
    Preferred profile: core (0x1)
    Max core profile version: 3.3
    Max compat profile version: 3.3
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 3.0
```
At <https://docs.mesa3d.org/amber.html> I see
>users of i915 should migrate to i915g (the Gallium driver for the same hardware), as it’s still being maintained.

...which leads me to file #388922.
