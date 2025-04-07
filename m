From: "sergiimk" <sergiimk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-x11-565.77-6.14
Date: Mon, 07 Apr 2025 03:04:43 +0000
Message-ID: <396716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396716
X-GitHub-Login: sergiimk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

```
  boot.kernelPackages = pkgs.linuxPackages_latest;
  services.xserver.videoDrivers = ["nvidia"];
  hardware.graphics.enable = true;

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

Hydra times out when searching for a package

### Relevant log output

```console
error: builder for '/nix/store/y96bachhn2cs13yw0f88gvqi7083vq5m-nvidia-x11-565.77-6.14.drv' failed with exit code 2;
       last 25 log lines:
       >   CC [M]  nvidia-drm/nvidia-drm-encoder.o
       >   CC [M]  nvidia-drm/nvidia-drm-connector.o
       >   CC [M]  nvidia-drm/nvidia-drm-gem.o
       >   CC [M]  nvidia-drm/nvidia-drm-fb.o
       >   CC [M]  nvidia-drm/nvidia-drm-modeset.o
       >   CC [M]  nvidia-drm/nvidia-drm-fence.o
       >   CC [M]  nvidia-drm/nvidia-drm-helper.o
       >   CC [M]  nvidia-drm/nv-kthread-q.o
       > nvidia-drm/nvidia-drm-drv.c:1907:6: error: 'struct drm_driver' has no member named 'date'
       >  1907 |     .date                   = "20160202",
       >       |      ^~~~
       > nvidia-drm/nvidia-drm-drv.c:1907:31: warning: initialization of 'unsigned int' from 'char *' makes integer from pointer without a cast []
       >  1907 |     .date                   = "20160202",
       >       |                               ^~~~~~~~~~
       > nvidia-drm/nvidia-drm-drv.c:1907:31: note: (near initialization for 'nv_drm_driver.driver_features')
       > nvidia-drm/nvidia-drm-drv.c:1907:31: error: initializer element is not computable at load time
       > nvidia-drm/nvidia-drm-drv.c:1907:31: note: (near initialization for 'nv_drm_driver.driver_features')
       > make[4]: *** [/nix/store/bbj62im6i04hl06a5khhglx6c2mia6jb-linux-6.14-dev/lib/modules/6.14.0/source/scripts/Makefile.build:207: nvidia-drm/nvidia-drm-drv.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[3]: *** [/nix/store/bbj62im6i04hl06a5khhglx6c2mia6jb-linux-6.14-dev/lib/modules/6.14.0/source/Makefile:1994: .] Error 2
       > make[2]: *** [/nix/store/bbj62im6i04hl06a5khhglx6c2mia6jb-linux-6.14-dev/lib/modules/6.14.0/source/Makefile:251: __sub-make] Error 2
       > make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-565.77/kernel'
       > make[1]: *** [Makefile:251: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/bbj62im6i04hl06a5khhglx6c2mia6jb-linux-6.14-dev/lib/modules/6.14.0/source'
       > make: *** [Makefile:115: modules] Error 2
       For full logs, run 'nix log /nix/store/y96bachhn2cs13yw0f88gvqi7083vq5m-nvidia-x11-565.77-6.14.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 24.11 (Vicuna), 24.11.20250405.7819a0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/v79jbgwmxgiy8m01rhmj4yzn5y507z2c-source`


### Notify maintainers

@Kiskae @edwtjo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396716
