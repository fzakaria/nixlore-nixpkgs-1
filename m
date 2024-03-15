From: "programotuojes" <programotuojes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Fri, 15 Mar 2024 18:53:48 +0000
Message-ID: <264621.c2000263350@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-2000263350
X-GitHub-Login: programotuojes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably depends on the use case, but for transcoding in Jellyfin, `intel-media-driver` was still required for me. Without it, ffmpeg errored out:

```
[AVHWDeviceContext @ 0x1ca9ac0] Failed to initialise VAAPI connection: -1 (unknown libva error).
Device creation failed: -5.
Failed to set value 'vaapi=va:,kernel_driver=i915,driver=iHD' for option 'init_hw_device': Input/output error
Error parsing global options: Input/output error
```

Additionally, since I wanted to enable regular tone mapping in Jellyfin (the VPP tone mapping was too dark for me), I had to add both `intel-compute-runtime` and `intel-ocl`. Only adding `intel-ocl` resulted in this error:

```
[AVHWDeviceContext @ 0x1678d00] Failed to get number of OpenCL platforms: -1001.
Device creation failed: -19.
Failed to set value 'opencl=ocl@va' for option 'init_hw_device': No such device
Error parsing global options: No such device
```

This is the config I use while this PR is still [underway](https://nixpk.gs/pr-tracker.html?pr=264621). Mostly copied from [here](https://github.com/RyanGibb/nixos/blob/0dbb10a2e7deee8b76129c9f32c07ad7bfb555a5/hosts/elephant/default.nix#L73).

```nix
boot.kernelParams = [ "i915.enable_guc=3" ];

nixpkgs.config.packageOverrides = prev: {
  ffmpeg_6 = prev.ffmpeg_6.overrideAttrs (old: rec {
    configureFlags =
      # Remove deprecated Intel Media SDK support
      (builtins.filter (e: e != "--enable-libmfx") old.configureFlags)
      # Add Intel VPL support
      ++ [ "--enable-libvpl" ];
    buildInputs = old.buildInputs ++ [
      # VPL dispatcher
      pkgs-unstable.libvpl
    ];
  });
};

hardware.opengl = {
  enable = true;
  extraPackages = with pkgs; [
    (pkgs.callPackage ../../pkgs/onevpl-intel-gpu.nix { })
    intel-media-driver
    intel-compute-runtime
    intel-ocl
  ];
};
```
