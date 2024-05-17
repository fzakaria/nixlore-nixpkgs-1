From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Fri, 17 May 2024 20:34:12 +0000
Message-ID: <310121.c2118349018@nixpkgs.nixlore.dev>
In-Reply-To: <310121@nixpkgs.nixlore.dev>
References: <310121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310121#issuecomment-2118349018
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the new overlay in a more compact and polished form: 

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
      vmware-tools =
      let
        version = "12.3.5";
        build = "22544099";
        file = system: "vmware-tools-${system}-${version}-${build}.x86_64.component";
        hashes = {
          linux = "sha256-VHFc2g9Bpz7RaJDTB+MXZ2VKe6YfcM1Y2qcqL75mOgw=";
          linuxPreGlibc25 = "sha256-ubxS82tyY/biGSBPvPFsggKLYRXUMVJU9dqNfILa7OY=";
          netware = "sha256-Fs+R4RTgbV+SlFuz7DO/NXdqfMMXf05eSmIfD8AWjvI=";
          solaris = "sha256-HajtvDG/iPUmi7clO2wkSQRMWsOI/rLFHVDlw/vL4wI=";
          winPre2k = "sha256-lX4uvJRFSUIzm6cxCCuZwrsgPuRE2Wr1+GYFY0Qk8Tw=";
          winPreVista = "sha256-xA3UvxIS7u435T0LsyMTCHFUZL9dkTXuekXexOWkXRc=";
          windows = "sha256-/UrzEQTBhmuQODnNoNPQD4pI4MNCxordb/FxVPS3A9o=";
        };
        srcs = map (system:
          "${self.fetchzip {
            url = urlBase + "packages/${file system}.tar";
            hash = hashes.${system};
            stripRoot=false;
          }}/${file system}"
        ) (builtins.attrNames hashes);
      in
        lib.concatMapStringsSep " " (src: "--install-component ${src}") srcs;
    in ''
      ${vmware-unpack-env}/bin/vmware-unpack-env -c "sh ${vself.src} ${vmware-tools} --extract unpacked"
    '';
  });
})
```
