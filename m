From: "BaconCondensate" <BaconCondensate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Tue, 28 May 2024 04:34:17 +0000
Message-ID: <295107.c2134328664@nixpkgs.nixlore.dev>
In-Reply-To: <295107@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#issuecomment-2134328664
X-GitHub-Login: BaconCondensate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you need to either compile monado with basalt, so you would need to override the derivation to add the package to the build inputs, or set the env var `VIT_SYSTEM_LIBRARY_PATH` as described here https://gitlab.freedesktop.org/mateosss/basalt#usage.

How do you compile monado with basalt on nix? Just setting `VIT_SYSTEM_LIBRARY_PATH` via `$ VIT_SYSTEM_LIBRARY_PATH=/nix/store/m07mkqr8br9qpp3gcx75yk27i50m7xi2-basalt-monado-release-673cc5c6/lib/libbasalt.so` doesn't seem to work

currently I install monado via this nix file

```
{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: {

  services.monado = {
    enable = true;
    defaultRuntime = true; # Register as default OpenXR runtime
  };

  systemd.user.services.monado.environment = {
    STEAMVR_LH_ENABLE = "1";
    XRT_COMPOSITOR_COMPUTE = "1";
    WMR_HANDTRACKING= "FALSE";
  };

  environment.systemPackages = with pkgs; [
    onnxruntime
    libusb1
    hidapi
    opencomposite
    wlx-overlay-s
    xrgears
    openxr-loader
    #basalt-monado #check https://github.com/NixOS/nixpkgs/pull/295107/

    #envision
  ];
}
```
