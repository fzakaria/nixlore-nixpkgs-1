From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deviceTree.applyOverlays: rewrite in Python/libfdt
Date: Tue, 24 Sep 2024 10:31:06 +0000
Message-ID: <341883.c2370887311@nixpkgs.nixlore.dev>
In-Reply-To: <341883@nixpkgs.nixlore.dev>
References: <341883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341883#issuecomment-2370887311
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This regressed device tree overlays for me.

I'm using the following device tree overlay on a 6.11 kernel:
```
  hardware.deviceTree.overlays = [
    {
      name = "fan-cooling-levels";
      dtsText = ''
        #include <dt-bindings/gpio/gpio.h>
        #include <dt-bindings/interrupt-controller/irq.h>
        #include <dt-bindings/pinctrl/rockchip.h>
        #include <dt-bindings/thermal/thermal.h>

        /dts-v1/;
        /plugin/;
        / {
          compatible = "xunlong,orangepi-5-plus", "rockchip,rk3588";
        };

        &fan {
          cooling-levels = <0 65 70 80 100>;
        };

        &package_thermal {
          polling-delay = <1000>;

          trips {
            package_fan0: package-fan0 {
              temperature = <55000>;
              hysteresis = <2000>;
              type = "active";
            };

            package_fan1: package-fan1 {
              temperature = <65000>;
              hysteresis = <2000>;
              type = "active";
            };
          };

          cooling-maps {
            map1 {
              trip = <&package_fan0>;
              cooling-device = <&fan THERMAL_NO_LIMIT 1>;
            };

            map2 {
              trip = <&package_fan1>;
              cooling-device = <&fan 2 THERMAL_NO_LIMIT>;
            };
          };
        };
      '';
    }
  ];

```
With this PR, the build fails:
```
Processing source device tree rockchip/rk3588-armsom-sige7.dtb...
  Applying overlay fan-cooling-levels
Saving final device tree rockchip/rk3588-armsom-sige7.dtb...
Processing source device tree rockchip/rk3588-coolpi-cm5-evb.dtb...
  Applying overlay fan-cooling-levels
Traceback (most recent call last):
  File "/nix/store/206l37y6cvcwl3ck1ppwgnxn4cnm818i-apply_overlays.py", line 102, in <module>
    main()
  File "/nix/store/206l37y6cvcwl3ck1ppwgnxn4cnm818i-apply_overlays.py", line 92, in main
    dt = apply_overlay(dt, overlay.fdt)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/206l37y6cvcwl3ck1ppwgnxn4cnm818i-apply_overlays.py", line 50, in apply_overlay
    raise FdtException(err)
libfdt.FdtException: pylibfdt error -1: FDT_ERR_NOTFOUND
```
Without it (reverting this PR), it succeeds:
```
[…]
Skipping overlay fan-cooling-levels: incompatible with rk3588-evb1-v10.dtb
Skipping overlay fan-cooling-levels: incompatible with rk3588-friendlyelec-cm3588-nas.dtb
Skipping overlay fan-cooling-levels: incompatible with rk3588-jaguar.dtb
Skipping overlay fan-cooling-levels: incompatible with rk3588-nanopc-t6.dtb
Skipping overlay fan-cooling-levels: incompatible with rk3588-ok3588-c.dtb
Applying overlay fan-cooling-levels to rk3588-orangepi-5-plus.dtb... ok
Skipping overlay fan-cooling-levels: incompatible with rk3588-quartzpro64.dtb
Skipping overlay fan-cooling-levels: incompatible with rk3588-rock-5-itx.dtb
Skipping overlay fan-cooling-levels: incompatible with rk3588-rock-5b.dtb
Skipping overlay fan-cooling-levels: incompatible with rk3588-tiger-haikou.dtb
Skipping overlay fan-cooling-levels: incompatible with rk3588-toybrick-x0.dtb
[…]
```
It seems it tries to apply to the wrong overlays too eagerly.
