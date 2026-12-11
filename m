From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-lpmd: 0.1.0-unstable-2026-09-23 -> 0.1.1
Date: Fri, 11 Dec 2026 14:05:48 +0000
Message-ID: <600612.r6300002788@nixpkgs.nixlore.dev>
In-Reply-To: <600612@nixpkgs.nixlore.dev>
References: <600612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600612#pullrequestreview-6300002788
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211140548.W6qF-kIsE8RrDRbGQufkme9PBT6tOopDJ4RjWVkrhg0@z>

Changes requested.

Thanks for restricting `meta.platforms` and bumping to `0.1.1`!

Two items for the `0.1.1` update:

1. **NixOS module (`nixos/modules/services/hardware/intel-lpmd.nix`)**: upstream `v0.1.1` added `intel_lpmd_config_F6_M197.xml` (Arrow Lake-H) to `data/Makefile.am`. Could you add `"intel_lpmd_config_F6_M197.xml"` to `shippedConfigFiles` in `nixos/modules/services/hardware/intel-lpmd.nix` (as a separate `nixos/intel-lpmd: add Arrow Lake-H config` commit or alongside the update)? Without it, `/etc/intel_lpmd/intel_lpmd_config_F6_M197.xml` will not be linked and Arrow Lake-H systems will fall back to the generic config.
2. **Optional (`pkgs/by-name/in/intel-lpmd/package.nix`)**: now that we are on a tagged release instead of an `-unstable-` snapshot, `versionCheckHook` works cleanly (`nativeInstallCheckInputs = [ versionCheckHook ]; doInstallCheck = true;`). I tested both this and the module config (including `configOverrides`) locally on `x86_64-linux` and they pass.

(Also @dmfrpro regarding `nixos-hardware`: I would be cautious about enabling `intel-lpmd` globally right now. Most shipped platform configs default to `OFF`, and `v0.1.1` documents a [known issue with `<Mode>0</Mode>`](https://github.com/intel/intel-lpmd/blob/v0.1.1/README.md#L194-L201) on Arrow Lake-H and Wildcat Lake where an unclean exit leaves systemd slices restricted until reboot or manual cleanup.)
