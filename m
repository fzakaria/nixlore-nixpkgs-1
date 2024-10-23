From: "Sw3d15h-F1s4" <Sw3d15h-F1s4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCAD OpenGL doesn't work anymore
Date: Wed, 23 Oct 2024 04:17:28 +0000
Message-ID: <338062.c2430847477@nixpkgs.nixlore.dev>
In-Reply-To: <338062@nixpkgs.nixlore.dev>
References: <338062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338062#issuecomment-2430847477
X-GitHub-Login: Sw3d15h-F1s4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having this issue. Other OpenGL apps seem to be working ok (? glxgears runs fine, and I don't have an integrated GPU or any other GPU on the system). I'm using an AMD 7900GRE, I'm on wayland, using the modesetting driver, I have hardware.amdgpu.opencl and initrd enabled, hardware.graphics.enable and enable32Bit as well. Any updates?

for me kicad is unusable rn, as the fallback rendering doesn't seem to capture my cursor and I can't move the cursor around the canvas on either the PCB or the schematic editor.

i have a workaround for the fallback graphics not working at all: launch with `env GDK_BACKEND=x11 kicad`. Seems to work so far. Still not working with OpenGL. Is this a wayland issue, an opengl issue, or both?

further updates: the flatpak version works with OpenGL just fine. Is the version in nixpkgs compiled with opengl support? When I tried to check in help -> about kicad -> version, the flatpak version tells me what version of opengl is used, while the nixpkgs version doesn't mention opengl. Just food for thought, though I'll probably keep using the flatpak version (even though I'd like to have kicad in my nixos config for reproducibility)
