From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Fri, 17 May 2024 18:52:35 +0000
Message-ID: <310121.c2118203869@nixpkgs.nixlore.dev>
In-Reply-To: <310121@nixpkgs.nixlore.dev>
References: <310121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310121#issuecomment-2118203869
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have written an overlay and adapted it to my configuration. The overwrite works successfully (I just used your github repo temporarily).
> 
> ```
> 
>     vmware-workstation = prev.vmware-workstation.overrideAttrs (old: {
> 	src = final.fetchurl {
> 	url = "https://github.com/kulczwoj/vmware-workstation/releases/download/v${builtins.head (final.lib.splitString "." old.version)}.0/VMware-Workstation-Full-${old.version}-${old.build}.x86_64.bundle";
> 	sha256 = "sha256-qmC3zvKoes77z3x6UkLHsJ17kQrL1a/rxe9mF+UMdJY=";
> 	};
> 	unpackPhase = let
> 	vmware-unpack-env = final.buildFHSEnv {
> 	name = "vmware-unpack-env";
> 	targetPkgs = pkgs: [ final.zlib ];
> 	};
> 	in ''
> 	${vmware-unpack-env}/bin/vmware-unpack-env -c "sh ${old.src} --extract unpacked"
> 	'';
> 	});
> ```
> 
> Unfortunately I get a build error due to the `linux-6.9-dev/lib/modules.`
> 
> ```
> rror: builder for '/nix/store/ny4hpr1736dpvfqkhcbh4d85jrbsyfdj-vmware-modules-workstation-17.5.1-unstable-2024-01-12-6.9.drv' failed with exit code 2;
>        last 10 log lines:
>        >   BTF [M] /build/source/vmmon-only/vmmon.ko
>        > Skipping BTF generation for /build/source/vmmon-only/vmmon.ko due to unavailability of vmlinux
>        > make[2]: Leaving directory '/nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/build'
>        > make -C $PWD SRCROOT=$PWD/. \
>        >   MODULEBUILDDIR= postbuild
>        > make[2]: Entering directory '/build/source/vmmon-only'
>        > make[2]: 'postbuild' is up to date.
>        > make[2]: Leaving directory '/build/source/vmmon-only'
>        > cp -f vmmon.ko ./../vmmon.o
>        > make[1]: Leaving directory '/build/source/vmmon-only'
>        For full logs, run 'nix log /nix/store/ny4hpr1736dpvfqkhcbh4d85jrbsyfdj-vmware-modules-workstation-17.5.1-unstable-2024-01-12-6.9.drv'.
> error: 1 dependencies of derivation '/nix/store/gfcbzcw13wzc9jgnbhz4ny1dwhjv3k2x-linux-6.9-modules.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/mm19xvlpn1vwvga9n7xxwcwsvmiicxdi-system-path.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/1hm0ymnbmsbwrf1vj2bj1j8a1axi9dgk-nixos-system-sfs-24.05.20240516.bf446f0.drv' failed to build
> ```
> 
> ```
> In file included from /nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/source/include/linux/s>
>                  from /nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/source/include/linux/s>
>                  from /build/source/vmnet-only/bridge.c:25:
> /build/source/vmnet-only/bridge.c: In function 'VNetBridgeReceiveFromVNet':
> /build/source/vmnet-only/vmnetInt.h:44:39: error: 'dev_base_lock' undeclared (first use in this function); did you mean >
>    44 | #define dev_lock_list()    read_lock(&dev_base_lock)
>       |                                       ^~~~~~~~~~~~~
> /nix/store/7j5krfzkiw31vkkv1jy13lpfzkiryn5s-linux-6.9-dev/lib/modules/6.9.0/source/include/linux/rwlock.h:56:48: note: i>
>    56 | #define read_lock(lock)         _raw_read_lock(lock)
>       |                                                ^~~~
> /build/source/vmnet-only/bridge.c:587:4: note: in expansion of macro 'dev_lock_list'
>   587 |    dev_lock_list();
>       |    ^~~~~~~~~~~~~
> ```
> 
> I have updated my kernel to `6.9.0.` Which kernel / vmware combination are you currently using?

I'm using kernel 6.6.30 + VMware 17.5.1. I used to use the latest kernel, but switched to LTS because of frequent problems with VMware kernel modules.

Btw in Your overlay this `${vmware-unpack-env}/bin/vmware-unpack-env -c "sh ${old.src} --extract unpacked"` shouldn't work, because `old.src` is the previous version of the source (the one with non-existing url). For this to work You have to have something like `new.src`and `prev.vmware-workstation.overrideAttrs (new: old: {` above. Or You can use recursive set and have `prev.vmware-workstation.overrideAttrs (old: rec {` and in unpackPhase: `${vmware-unpack-env}/bin/vmware-unpack-env -c "sh ${src} --extract unpacked"`
