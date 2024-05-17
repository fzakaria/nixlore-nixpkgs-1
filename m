From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Fri, 17 May 2024 18:59:36 +0000
Message-ID: <310121.c2118212346@nixpkgs.nixlore.dev>
In-Reply-To: <310121@nixpkgs.nixlore.dev>
References: <310121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310121#issuecomment-2118212346
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to create an overlay that uses the version provided at softwareupdate.vmware.com. It certainly doesn't look as nice as the previous one, but does the job. It turned out that a proper update to unpackPhase is enough and other phases don't need any changes. Plus You can use this to fetch VMware 17.5.2.
```
(self: super: {
  vmware-workstation = super.vmware-workstation.overrideAttrs (vself: vsuper:
  let
    urlBase = "https://softwareupdate.vmware.com/cds/vmw-desktop/ws/${vself.version}/${vself.build}/linux/";
    file = "VMware-Workstation-${vself.version}-${vself.build}.x86_64.bundle";
  in {
    src = "${self.fetchzip {
      url = urlBase + "core/${file}.tar";
      hash = "sha256-nYkqZ7w3AYdw2YvQNATIYeJpqUwmkLE6jzyQlhGKyEs=";
      stripRoot=false;
    }}/${file}";
    unpackPhase =
    let
      vmware-unpack-env = self.buildFHSEnv {
        name = "vmware-unpack-env";
        targetPkgs = pkgs: [ self.zlib ];
      };
      components = [
        {
          name = "linux";
          hash = "sha256-VHFc2g9Bpz7RaJDTB+MXZ2VKe6YfcM1Y2qcqL75mOgw=";
        }
        {
          name = "linuxPreGlibc25";
          hash = "sha256-ubxS82tyY/biGSBPvPFsggKLYRXUMVJU9dqNfILa7OY=";
        }
        {
          name = "netware";
          hash = "sha256-Fs+R4RTgbV+SlFuz7DO/NXdqfMMXf05eSmIfD8AWjvI=";
        }
        {
          name = "solaris";
          hash = "sha256-HajtvDG/iPUmi7clO2wkSQRMWsOI/rLFHVDlw/vL4wI=";
        }
        {
          name = "winPre2k";
          hash = "sha256-lX4uvJRFSUIzm6cxCCuZwrsgPuRE2Wr1+GYFY0Qk8Tw=";
        }
        {
          name = "winPreVista";
          hash = "sha256-xA3UvxIS7u435T0LsyMTCHFUZL9dkTXuekXexOWkXRc=";
        }
        {
          name = "windows";
          hash = "sha256-/UrzEQTBhmuQODnNoNPQD4pI4MNCxordb/FxVPS3A9o=";
        }
      ];
      componentSrcs = map (component:
      let
        version = "12.3.5";
        build = "22544099";
        file = "vmware-tools-${component.name}-${version}-${build}.x86_64.component";
      in
        "${self.fetchzip {
          url = urlBase + "packages/${file}.tar";
          inherit (component) hash;
          stripRoot=false;
        }}/${file}"
      ) components;
      installComponents = lib.concatMapStringsSep " " (src: "--install-component ${src}") componentSrcs;
    in ''
      ${vmware-unpack-env}/bin/vmware-unpack-env -c "sh ${vself.src} ${installComponents} --extract unpacked"
    '';
  });
})
```
