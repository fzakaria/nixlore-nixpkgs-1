From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Better hardware accelerated compute drivers NixOS API design
Date: Mon, 21 Oct 2024 06:59:00 +0000
Message-ID: <350162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350162
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This is an adaptation into a separate issue/continuation from [my comment in #141803](https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-2010803483). I revised it a bit though.)

## The problem

Currently in NixOS, we have an option `hardware.grahpics` which controls the userspace drivers libraries at `/run/opengl-driver`. It provides mesa's drivers by default (which are the most sensible for most hardware) aswell as an option to install additional driver packages.

This is a very clunky design because it assumes mesa is always the best driver for everything which makes configuring other drivers hard. System configurations which have no use for mesa but do require another driver are possible.

It also doesn't allow for finer-grained control over drivers. Perhaps you want some driver's OpenGL driver but mesa's drivers for everything else. This is currently hard/impossible to express using the existing options.

Dealing with bitnesses is also clunky because it always requires setting two values to do one thing.

## The terms

To discuss this properly, I came up with the following terms to describe the components that are relevant to this discussion:

- acceleration API = an API standard which intends to provide hardware-assisted compute acceleration such as OpenGL, Vulkan or CUDA
- driver = userspace library component which implements one or more hardware-based acceleration APIs such as mesa or Nvidia

I think it is important to make the distinction between these two and express that distinction in the options API used to configure them.

Therefore, these terms are important to get right because they'll be exposed to users as part of the options API.

"driver" should be pretty palatable as even non-nerds will roughly know what that means: a software component that makes a piece of hardware work.

"hardware acceleration API" is a pill that's a lot harder to swallow as it requires the user to know what hardware-accelerated compute is but all alternative terms I have managed to come up with are either too broad or too specific and frequently equally confusing.  
For instance the current "graphics" term or "GPU" are too specific because compute acceleration APIs can also be used for non-graphical tasks. "compute" is too general as these APIs typically exist in order to facilitate an acceleration in computational speed by use of hardware that is more specialised than a CPU but a CPU can also do "compute".

If you have another term that does not suffer from these two problems, please let me know.

A silver lining in this might be that users are likely to be familiar with the individual acceleration API's name. Gamers will have heard of "OpenGL" and "Vulkan" and GPGPU users will have heard of OpenCL or CUDA. If a user searches for these terms, they will find the correct option even if it has an unknown word in it.

I have played with the thought of shortening "acceleration" to "accel". Please discuss which you prefer. Rationale is that it's just a lot shorter which is preferable for option names and that people who know what hardware-accelerated compute is will have likely heard the abbreviation too.

## The idea

My idea is that the NixOS options API for graphics could look a little like this instead:

```Nix
{
  hardware.acceleration.opengl.enable = true;
  hardware.drivers.mesa.enable = true;
}
```

Individual drivers would also have a `package` option which is a package selector for the specific package to use aswell as driver-specific settings. (More on the package selector data type when I have a more concrete implementation but it'd allow setting 64/32 bit using a single value.)

Each acceleration API would have a `drivers` option which is an attrset of driver names as keys and package selectors as values. These could then be overridden individually. The intention behind this is to enable use-cases where e.g. different versions of the same driver are required for different APIs or a specific driver must be disabled for one API but enabled in all others.  
All enabling a driver would do would be to insert the driver's package into the options of all APIs that it implements. The individual accel modules would then do further selection based on internal logic and ultimately pass their drivers to an option which combines them into the global drivers path.

Additionally, accel APIs have a `default` option and of course API-specific knobs too.

Here's an example of how a non-trivial driver/accel config could look like:

```Nix
{
  hardware.drivers.mesa.enable = true; # Would be default if graphical-desktop is enabled
  hardware.drivers.mesa.package = p: p.mesa_42; # Perhpaps possible at some point
  hardware.drivers.amdvlk.enable = true;
  hardware.drivers.amdgpu-pro.enable = true;

  hardware.acceleration.vulkan.enable = true; # Steam would enable this and perhaps graphical-desktop too
  # Ideally you could specify the concrete driver name ("RADV", "radeonsi", "zink" etc.) here
  hardware.acceleration.vulkan.default = "mesa"; # AMDVLK is still present but mesa's drivers are preferred
  hardware.acceleration.vulkan.drivers.mesa = p: p.mesa_43; # Newer version of mesa but only for VK
  hardware.acceleration.vulkan.drivers.amdgpu-pro = null; # Disable the vulkan driver; can't ever be used
  # Perhaps instead or also:
  # hardware.drivers.amdgpu-pro.apis.vulkan = false; # to not insert itself into drivers other than OpenCL?
  # or
  # hardware.drivers.amdgpu-pro.apis = lib.mkForce { opencl = true; }
  # Where apis is the set of APIs to enable and absence implies disablement

  hardware.acceleration.opencl.enable = true;
  hardware.acceleration.opencl.default = "amdgpu-pro"; # OpenCL from AMDGPU-PRO
  # (For illustrative purposes only, I don't know if this is actually possible in OpenCL)
  # If it's not possible, all other drivers would be filtered out

  hardware.acceleration.vaapi.enable = true; # graphical-desktop would enable this by default
  # It's not necessary to explicitly enable Mesa for VAAPI here as mesa enables all of its drivers by default, including vaapi

  hardware.drivers.nvidia.enable = true;
  hardware.acceleration.cuda.enable = true;
}
```

## The challenges

The Nvidia driver produces both bitnesses from a single derivation and the drv in `pkgs686Linux` produces an older driver. This requires bespoke handling somewhere and other drivers might be the same, so we need some sort of standard method to expose two bitnesses in one derivation.

It's currently not possible to know which `.so` implements which driver and all drivers are thrown into the same directory but the NixOS API drafted above requires this information for fine-grained control, so we will have to define an interface here. I've been thinking of defining the `drivers` output to contain all driver bits and subdivide it into acceleration API subdirs like this:

    vulkan/lib/libvulkan_radeon.so
    vulkan/share/vulkan/icd.d/radeon_icd.x86_64.json
    vulkan/...
    cuda/...
    opengl/...

As an alternative to one `drivers` output and a passthru list of APIs, I had thought of requiring driver packages to have one output for each acceleration API. This approach generally strikes me as a little cleaner and has the potential to reduce effective closure size (`mesa.drivers` is ~135M) but am not sure about potential naming conflicts or other downsides.

## The implementation

I have a draft implementation at https://github.com/NixOS/nixpkgs/pull/350161

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350162
