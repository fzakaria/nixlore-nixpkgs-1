From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a built in script for running zink
Date: Wed, 19 Feb 2025 17:49:43 +0000
Message-ID: <383444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383444
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So when it comes to Laptops with Intel CPU's and nVidia GPU's in a prime relationship, we have this: 

https://search.nixos.org/options?channel=24.11&show=hardware.nvidia.prime.offload.enableOffloadCmd&from=0&size=50&sort=relevance&type=packages&query=hardware.nvidia

Which essentially is a shell script that directs an application to use the nVidia GPU. Seems reasonable.

Zink can in theory be handled in the same way. I would like to propose, and honestly I am not sure where, the inclusion of this script as a boolean toggle:

```
  zink-run = pkgs.writeShellScriptBin "zink-run" ''
    env __GLX_VENDOR_LIBRARY_NAME=mesa __EGL_VENDOR_LIBRARY_FILENAMES=/run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json MESA_LOADER_DRIVER_OVERRIDE=zink GALLIUM_DRIVER=zink "$@"
  '';
```
Which would add `zink-run` as a command line script that will run any given OpenGL application under zink.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383444
