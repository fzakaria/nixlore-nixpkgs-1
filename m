From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Mon, 15 Jan 2024 15:28:34 +0000
Message-ID: <278969.rc1452512821@nixpkgs.nixlore.dev>
In-Reply-To: <278969.patch.eeb1b2ffec93@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.patch.eeb1b2ffec93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1452512821
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix

> Although nvidia-smi works in the case I described, having an application relying on CUDA (e.g. ludwigai/ludwig-gpu:latest) does not identify the GPU's

I don't know yet what exactly `update-ldcache` refers to, but the FHS apps rely on `/etc/ld.so.{cache,conf}` to discover "global" libraries, whereas NixOS deploys the impure drivers in a predefined location. You'd have to generate the `/etc/ld.so.*` stuff in the container as aware of the drivers' location for the FHS apps to work, and you would also have to mount the `/run/opengl-driver/lib` link farm for Nixpkgs apps to work. Alternatively, you can set the `LD_LIBRARY_PATH` for both.

You could test if the Nixpkgs apps currently work for you by building and `docker load`-ing something simple like

```
with import ./. { config.allowUnfree = true; };

dockerTools.buildLayeredImage rec{
  name = cudaPackages.saxpy.pname;
  tag = "latest";

  contents = buildEnv {
    inherit name;
    paths = [ cudaPackages.saxpy ];
  };
}
```
