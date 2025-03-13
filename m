From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: <https://search.nixos.org/options> does not show related packages
Date: Thu, 13 Mar 2025 07:51:22 +0000
Message-ID: <388922.c2720274411@nixpkgs.nixlore.dev>
In-Reply-To: <388922@nixpkgs.nixlore.dev>
References: <388922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388922#issuecomment-2720274411
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest that the services.xserver.videoDrivers option’s documentation say from where these driver

Isn't the "related packages" section good enough?

```
services.xserver.videoDrivers

   The names of the video drivers the configuration supports. They will be tried in order until
   one that supports your card is found. Don’t combine those with “incompatible” OpenGL
   implementations, e.g. free ones (mesa-based) with proprietary ones.

   For unfree “nvidia*”, the supported GPU lists are on https://www.nvidia.com/object/unix.html

   Type: list of string

   Default:

       [
         "modesetting"
         "fbdev"
       ]

   Example:

       [
         "nvidia"
         "amdgpu"
       ]

   Related packages:

     • amdgpu aka ‘pkgs.xorg.xf86videoamdgpu’[1]
     • apm aka ‘pkgs.xorg.xf86videoapm’[2]
     • ark aka ‘pkgs.xorg.xf86videoark’[3]
     • ast aka ‘pkgs.xorg.xf86videoast’[4]
     • ati aka ‘pkgs.xorg.xf86videoati’[5]
     • chips aka ‘pkgs.xorg.xf86videochips’[6]
     • cirrus aka ‘pkgs.xorg.xf86videocirrus’[7]
     • dummy aka ‘pkgs.xorg.xf86videodummy’[8]
     ...
```

> I ought to put "i915g" in this option or whether that will mess things up.

No, that is the name of a Mesa[^1] Gallium3D[^2] DRI[^3] driver, it's unrelated to this option. Also, IIUC, i915g (the "g" stands for Gallium) has been the default for quite some time (Mesa 21.3), so blender is likely already using it.

[^1]: A a collection of the userspace parts (the OpenGL, Vulkan, and other APIs used by applications and games to do 3D rendering) of the graphical drivers for the most common GPUs.

[^2]: A framework for facilitating the implementation of those drivers, also part of Mesa.

[^3]: The Direct Rendering Infrastructure, the interface these userspace drivers use to talk to the kernelspace driver, which actually controls the GPU.

`videoDrivers` is for setting the DDX[^4]. Nowadays, you can just leave the default `modesetting`, which is a generic driver that supports most modern GPUs, especially if you have an Intel (i)GPU.

[^4]: The Device-Dependent X, part of the X server that actually draws stuff on the screen and may use a GPU (through the same DRI thing) to accelerate 2D rendering. Most of these are now obsolete.
