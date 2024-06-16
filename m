From: "0x42697262" <0x42697262@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Sun, 16 Jun 2024 17:30:36 +0000
Message-ID: <310121.c2171780224@nixpkgs.nixlore.dev>
In-Reply-To: <310121@nixpkgs.nixlore.dev>
References: <310121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310121#issuecomment-2171780224
X-GitHub-Login: 0x42697262
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is the new overlay in a more compact and polished form:
> 
> ```
> (self: super: {
>   vmware-workstation = super.vmware-workstation.overrideAttrs (vself: vsuper:
>   let
>     urlBase = "https://softwareupdate.vmware.com/cds/vmw-desktop/ws/${vself.version}/${vself.build}/linux/";
>     file = "VMware-Workstation-${vself.version}-${vself.build}.x86_64.bundle";
>   in {
>     src = "${self.fetchzip {
>       url = urlBase + "core/${file}.tar";
>       hash = "sha256-nYkqZ7w3AYdw2YvQNATIYeJpqUwmkLE6jzyQlhGKyEs=";
>       stripRoot=false;
>     }}/${file}";
>     unpackPhase =
>     let
>       vmware-unpack-env = self.buildFHSEnv {
>         name = "vmware-unpack-env";
>         targetPkgs = pkgs: [ self.zlib ];
>       };
>       vmware-tools =
>       let
>         version = "12.3.5";
>         build = "22544099";
>         file = system: "vmware-tools-${system}-${version}-${build}.x86_64.component";
>         hashes = {
>           linux = "sha256-VHFc2g9Bpz7RaJDTB+MXZ2VKe6YfcM1Y2qcqL75mOgw=";
>           linuxPreGlibc25 = "sha256-ubxS82tyY/biGSBPvPFsggKLYRXUMVJU9dqNfILa7OY=";
>           netware = "sha256-Fs+R4RTgbV+SlFuz7DO/NXdqfMMXf05eSmIfD8AWjvI=";
>           solaris = "sha256-HajtvDG/iPUmi7clO2wkSQRMWsOI/rLFHVDlw/vL4wI=";
>           winPre2k = "sha256-lX4uvJRFSUIzm6cxCCuZwrsgPuRE2Wr1+GYFY0Qk8Tw=";
>           winPreVista = "sha256-xA3UvxIS7u435T0LsyMTCHFUZL9dkTXuekXexOWkXRc=";
>           windows = "sha256-/UrzEQTBhmuQODnNoNPQD4pI4MNCxordb/FxVPS3A9o=";
>         };
>         srcs = map (system:
>           "${self.fetchzip {
>             url = urlBase + "packages/${file system}.tar";
>             hash = hashes.${system};
>             stripRoot=false;
>           }}/${file system}"
>         ) (builtins.attrNames hashes);
>       in
>         lib.concatMapStringsSep " " (src: "--install-component ${src}") srcs;
>     in ''
>       ${vmware-unpack-env}/bin/vmware-unpack-env -c "sh ${vself.src} ${vmware-tools} --extract unpacked"
>     '';
>   });
> })
> ```

This fails for me since the [CDS Repository](https://softwareupdate.vmware.com/cds/vmw-desktop/ws/17.5.2/23775571/linux/packages/) has updated to 12.4.0 and no longer uses 12.3.5 along with its hash values.

I made a new update for the overlays as of June 17, 2024 UTC+8:

```
  nixpkgs.overlays = [
    (self: super: {
      vmware-workstation = super.vmware-workstation.overrideAttrs (vself: vsuper:
        let
          urlBase = "https://softwareupdate.vmware.com/cds/vmw-desktop/ws/${vself.version}/${vself.build}/linux/";
          file = "VMware-Workstation-${vself.version}-${vself.build}.x86_64.bundle";
        in
        {
          src = "${self.fetchzip {
      url = urlBase + "core/${file}.tar";
      hash = "sha256-5PZZpXN/V687TXjqeTm8MEays4/QTf02jVfdpi9C7GI=";
      stripRoot=false;
    }}/${file}";
          unpackPhase =
            let
              vmware-unpack-env = self.buildFHSEnv {
                name = "vmware-unpack-env";
                targetPkgs = pkgs: [ self.zlib ];
              };
              vmware-tools =
                let
                  version = "12.4.0";
                  build = "23259341";
                  file = system: "vmware-tools-${system}-${version}-${build}.x86_64.component";
                  hashes = {
                    linux = "sha256-vT08mR6cCXZjiQgb9jy+MaqYzS0hFbNUM7xGAHIJ8Ao=";
                    linuxPreGlibc25 = "sha256-BodN1lxuhxyLlxIQSlVhGKItJ10VPlti/sEyxcRF2SA=";
                    netware = "sha256-o/S4wAYLR782Fn20fTQ871+rzsa1twnAxb9laV16XIk=";
                    solaris = "sha256-3LdFoI4TD5zxlohDGR3DRGbF6jwDZAoSMEpHWU4vSGU=";
                    winPre2k = "sha256-+QcvWfY3aCDxUwAfSuj7Wf9sxIO+ztWBrRolMim8Dfw=";
                    winPreVista = "sha256-3NgO/GdRFTpKNo45TMet0msjzxduuoF4nVLtnOUTHUA=";
                    windows = "sha256-2F7UPjNvtibmWAJxpB8IOnol12aMOGMy+403WeCTXw8=";
                  };
                  srcs = map
                    (system:
                      "${self.fetchzip {
            url = urlBase + "packages/${file system}.tar";
            hash = hashes.${system};
            stripRoot=false;
          }}/${file system}"
                    )
                    (builtins.attrNames hashes);
                in
                lib.concatMapStringsSep " " (src: "--install-component ${src}") srcs;
            in
            ''
              ${vmware-unpack-env}/bin/vmware-unpack-env -c "sh ${vself.src} ${vmware-tools} --extract unpacked"
            '';
        });
    })
  ];
```

Although I still haven't fixed the issue regarding this:

```
error: builder for '/nix/store/5k9zmzy7zvjr5vddw5ii9kdi21974kgv-vmware-modules-workstation-17.5.1-unstable-2024-01-12-6.9.4.drv' failed with exit code 2;
       last 10 log lines:
       >   BTF [M] /build/source/vmmon-only/vmmon.ko
       > Skipping BTF generation for /build/source/vmmon-only/vmmon.ko due to unavailability of vmlinux
       > make[2]: Leaving directory '/nix/store/0k0kvgf5q8snyi93yzw02vhrjhhkwbrg-linux-6.9.4-dev/lib/modules/6.9.4/build'
       > make -C $PWD SRCROOT=$PWD/. \
       >   MODULEBUILDDIR= postbuild
       > make[2]: Entering directory '/build/source/vmmon-only'
       > make[2]: 'postbuild' is up to date.
       > make[2]: Leaving directory '/build/source/vmmon-only'
       > cp -f vmmon.ko ./../vmmon.o
       > make[1]: Leaving directory '/build/source/vmmon-only'
       For full logs, run 'nix log /nix/store/5k9zmzy7zvjr5vddw5ii9kdi21974kgv-vmware-modules-workstation-17.5.1-unstable-2024-01-12-6.9.4.drv'.
error: 1 dependencies of derivation '/nix/store/9kdwl4jjfpnrk52dkkpkp8x92wljyd1n-linux-6.9.4-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6ay4rcmgcd2220mk4nwk7x61lym3wvim-nixos-system-AtomicBird-24.11.20240613.e9ee548.drv' failed to build
```

It might be the kernel itself. I might really need to downgrade or wait for VMWare's update.

I have this lines together with the overlay though:

```
virtualisation.vmware.host = {
  enable = true;
};

```
