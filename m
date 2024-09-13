From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Fri, 13 Sep 2024 11:45:25 +0000
Message-ID: <341129.c2348762509@nixpkgs.nixlore.dev>
In-Reply-To: <341129@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#issuecomment-2348762509
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SigmaSquadron  Trying to run this by copying it into my configurations, I run into issue:
```
error: builder for '/nix/store/6yh0amr86fxacw7arv7a3i3495pxsdgm-linux-6.6.51-modules-shrunk.drv' failed with exit code 1;
       last 10 log lines:
       > root module: xen_netfront
       >   copying dependency: /nix/store/jhd4b6hjjbsfig5vdanp0z6a82ba8hjd-linux-6.6.51-modules/lib/modules/6.6.51/kernel/drivers/net/xen-netfront.ko.xz
       > root module: xen_pcifront
       >   copying dependency: /nix/store/jhd4b6hjjbsfig5vdanp0z6a82ba8hjd-linux-6.6.51-modules/lib/modules/6.6.51/kernel/drivers/pci/xen-pcifront.ko.xz
       > root module: xen_scsifront
       >   dependency already copied: /nix/store/jhd4b6hjjbsfig5vdanp0z6a82ba8hjd-linux-6.6.51-modules/lib/modules/6.6.51/kernel/drivers/scsi/scsi_common.ko.xz
       >   dependency already copied: /nix/store/jhd4b6hjjbsfig5vdanp0z6a82ba8hjd-linux-6.6.51-modules/lib/modules/6.6.51/kernel/drivers/scsi/scsi_mod.ko.xz
       >   copying dependency: /nix/store/jhd4b6hjjbsfig5vdanp0z6a82ba8hjd-linux-6.6.51-modules/lib/modules/6.6.51/kernel/drivers/scsi/xen-scsifront.ko.xz
       > root module: xen_balloon
       > modprobe: FATAL: Module xen_balloon not found in directory /nix/store/jhd4b6hjjbsfig5vdanp0z6a82ba8hjd-linux-6.6.51-modules/lib/modules/6.6.51
       For full logs, run 'nix log /nix/store/6yh0amr86fxacw7arv7a3i3495pxsdgm-linux-6.6.51-modules-shrunk.drv'.
error: 1 dependencies of derivation '/nix/store/c4y9s9n2f5isbwsdfrnrbw5v6ywnaswq-initrd-linux-6.6.51.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gjpv0lmis474abx92mi34j3ixjplbm3w-nixos-system-nixos-24.11.20240913.537289e.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rzlk3f3dbxwgll6y3sq7si8y8w15pyyx-activatable-nixos-system-nixos-24.11.20240913.537289e.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q8bfq6a1j3pglybjpy7xhdsgcw1r5qvk-deploy-rs-check-activate.drv' failed to build
error: build of '/nix/store/0f5301z5mm0p0p015im4mg3hw1i5fch9-jsonschema-deploy-system.drv', '/nix/store/q8bfq6a1j3pglybjpy7xhdsgcw1r5qvk-deploy-rs-check-activate.drv' failed
```
Other then that it seems to be working great
