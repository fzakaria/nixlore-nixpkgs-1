From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.loader.raspberrypi.firmwareConfig` got deprecated without providing alternatives
Date: Tue, 18 Jun 2024 09:25:24 +0000
Message-ID: <320557.c2175630469@nixpkgs.nixlore.dev>
In-Reply-To: <320557@nixpkgs.nixlore.dev>
References: <320557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320557#issuecomment-2175630469
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking a bit i found <https://github.com/raspberrypi/firmware/tree/master/boot/overlays>'s readme mentioning the `ovmerge` utility which converts config.txt style `dtoverlay` entries into a dts file which would sound great as a convenience wrapper.

My entries in particular look like this
```
dtparam=spi=on
dtparam=i2s=on
dtoverlay=spi1-3cs
dtoverlay=mcp251xfd,spi0-0,interrupt=25
dtoverlay=mcp251xfd,spi1-0,interrupt=24
```
Running `ovmerge` on a checkout of <https://github.com/raspberrypi/linux/tree/rpi-6.1.y/arch/arm/boot/dts/overlays>
```
// redo: ovmerge -c mcp251xfd-overlay.dts,spi0-0,interrupt=25 mcp251xfd-overlay.dts,spi1-0,interrupt=24 spi1-3cs-overlay.dts

/dts-v1/;
/plugin/;

#include <dt-bindings/gpio/gpio.h>
#include <dt-bindings/interrupt-controller/irq.h>
#include <dt-bindings/pinctrl/bcm2835.h>

/ {
	compatible = "brcm,bcm2835";
	fragment@0 {
		target = <&spidev0>;
		__overlay__ {
			status = "disabled";
		};
	};
	fragment@1 {
		target = <&gpio>;
		__overlay__ {
			mcp251xfd_pins: mcp251xfd_spi0_0_pins {
				brcm,pins = <25>;
				brcm,function = <BCM2835_FSEL_GPIO_IN>;
			};
		};
	};
	fragment@2 {
		target-path = "/clocks";
		__overlay__ {
			clk_mcp251xfd_osc: mcp251xfd-spi0-0-osc {
				#clock-cells = <0>;
				compatible = "fixed-clock";
				clock-frequency = <40000000>;
			};
		};
	};
	fragment@3 {
		target = <&spi0>;
		__overlay__ {
			status = "okay";
			#address-cells = <1>;
			#size-cells = <0>;
			mcp251xfd@0 {
				compatible = "microchip,mcp251xfd";
				reg = <0>;
				pinctrl-names = "default";
				pinctrl-0 = <&mcp251xfd_pins>;
				spi-max-frequency = <20000000>;
				interrupt-parent = <&gpio>;
				interrupts = <25 IRQ_TYPE_LEVEL_LOW>;
				clocks = <&clk_mcp251xfd_osc>;
			};
		};
	};
	fragment@4 {
		target-path = "spi1/spidev@0";
		__overlay__ {
			status = "disabled";
		};
	};
	fragment@5 {
		target = <&gpio>;
		__overlay__ {
			mcp251xfd_pins_1: mcp251xfd_spi1_0_pins {
				brcm,pins = <24>;
				brcm,function = <BCM2835_FSEL_GPIO_IN>;
			};
		};
	};
	fragment@6 {
		target-path = "/clocks";
		__overlay__ {
			clk_mcp251xfd_osc_1: mcp251xfd-spi1-0-osc {
				#clock-cells = <0>;
				compatible = "fixed-clock";
				clock-frequency = <40000000>;
			};
		};
	};
	fragment@7 {
		target = <&spi1>;
		__overlay__ {
			status = "okay";
			#address-cells = <1>;
			#size-cells = <0>;
			mcp251xfd@0 {
				compatible = "microchip,mcp251xfd";
				reg = <0>;
				pinctrl-names = "default";
				pinctrl-0 = <&mcp251xfd_pins_1>;
				spi-max-frequency = <20000000>;
				interrupt-parent = <&gpio>;
				interrupts = <24 IRQ_TYPE_LEVEL_LOW>;
				clocks = <&clk_mcp251xfd_osc_1>;
			};
		};
	};
	fragment@8 {
		target = <&gpio>;
		__overlay__ {
			spi1_pins: spi1_pins {
				brcm,pins = <19 20 21>;
				brcm,function = <3>;
			};
			spi1_cs_pins: spi1_cs_pins {
				brcm,pins = <18 17 16>;
				brcm,function = <1>;
			};
		};
	};
	fragment@9 {
		target = <&spi1>;
		frag1: __overlay__ {
			#address-cells = <1>;
			#size-cells = <0>;
			pinctrl-names = "default";
			pinctrl-0 = <&spi1_pins &spi1_cs_pins>;
			cs-gpios = <&gpio 18 1>, <&gpio 17 1>, <&gpio 16 1>;
			status = "okay";
			spidev1_0: spidev@0 {
				compatible = "spidev";
				reg = <0>;
				#address-cells = <1>;
				#size-cells = <0>;
				spi-max-frequency = <125000000>;
				status = "okay";
			};
			spidev1_1: spidev@1 {
				compatible = "spidev";
				reg = <1>;
				#address-cells = <1>;
				#size-cells = <0>;
				spi-max-frequency = <125000000>;
				status = "okay";
			};
			spidev1_2: spidev@2 {
				compatible = "spidev";
				reg = <2>;
				#address-cells = <1>;
				#size-cells = <0>;
				spi-max-frequency = <125000000>;
				status = "okay";
			};
		};
	};
	fragment@10 {
		target = <&aux>;
		__overlay__ {
			status = "okay";
		};
	};
	__overrides__ {
		cs0_pin = <&spi1_cs_pins>, "brcm,pins:0", <&frag1>, "cs-gpios:4";
		cs1_pin = <&spi1_cs_pins>, "brcm,pins:4", <&frag1>, "cs-gpios:16";
		cs2_pin = <&spi1_cs_pins>, "brcm,pins:8", <&frag1>, "cs-gpios:28";
		cs0_spidev = <&spidev1_0>, "status";
		cs1_spidev = <&spidev1_1>, "status";
		cs2_spidev = <&spidev1_2>, "status";
	};
};
```
Which i then added to my nixos config like this
```nix
  hardware = {
    raspberry-pi."4".apply-overlays-dtmerge.enable = true;
    deviceTree = {
      enable = true;
      filter = "*rpi-4-*.dtb";
      overlays = [{ name = "can-rpi-4-hat"; dtsFile = ./can-hat.dts; }];
    };
  };

```
But it doesn't seem to work, theres no `/dev/spi{,dev}` or can interfaces, i get nothing in dmesg about any overlay being applied and grepping for `spi` or `mcp251xfd` also shows no logs. I also tried with the `filter` option being commented out.

Sadly device trees are a new concept to me so i dont know whether im doing something stupid that is a dead end
