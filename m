From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: verify udev rules using udevadm
Date: Thu, 08 May 2025 14:10:03 +0000
Message-ID: <404323.rc2079800646@nixpkgs.nixlore.dev>
In-Reply-To: <404323.rc2079712621@nixpkgs.nixlore.dev>
References: <404323@nixpkgs.nixlore.dev> <404323.rc2079712621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404323#discussion_r2079800646
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -147,6 +151,9 @@ let
>            exit 1
>          fi
>  
> +        # Verify all the udev rules
> +        udevadm verify --resolve-names=never $out

```
Checking that all programs called by relative paths in udev rules exist in /nix/store/6rrvwz3dpqpbd1f9z40wzahfcmxnx9gh-systemd-257.5/lib/udev... OK
Checking that all programs called by absolute paths in udev rules exist... OK
/nix/store/cphwf2lpn269zwwm24dzlzs23dgbc65c-udev-rules/60-upower-battery.rules:5 style: whitespace after comma is expected.
/nix/store/cphwf2lpn269zwwm24dzlzs23dgbc65c-udev-rules/60-upower-battery.rules:5 style: a comma between tokens is expected.
/nix/store/cphwf2lpn269zwwm24dzlzs23dgbc65c-udev-rules/60-upower-battery.rules: udev rules have style issues.
/nix/store/cphwf2lpn269zwwm24dzlzs23dgbc65c-udev-rules/77-mm-huawei-net-port-types.rules:25 style: whitespace after comma is expected.
/nix/store/cphwf2lpn269zwwm24dzlzs23dgbc65c-udev-rules/77-mm-huawei-net-port-types.rules:26 style: whitespace after comma is expected.
/nix/store/cphwf2lpn269zwwm24dzlzs23dgbc65c-udev-rules/77-mm-huawei-net-port-types.rules: udev rules have style issues.

55 udev rules files have been checked.
  Success: 53
  Fail:    2
```
Some modem-manager and upower stuff still fails. Both of these would pass with `--no-style`.
