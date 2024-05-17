From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Fri, 17 May 2024 08:33:47 +0000
Message-ID: <310121.c2117031207@nixpkgs.nixlore.dev>
In-Reply-To: <310121@nixpkgs.nixlore.dev>
References: <310121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310121#issuecomment-2117031207
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is something wrong with that downloaded file. It is half the size it should be, after extraction. I was successful with the file downloaded from Techspot https://www.techspot.com/downloads/downloadnow/189/?evp=f14a48a23bc560f5fbe81b8d83387b41&file=10774 but not with the file download you are using. Discussion here: https://discourse.nixos.org/t/how-to-install-a-package-that-was-manually-downloaded/45132/16

The version at https://softwareupdate.vmware.com/cds/vmw-desktop/ws/17.5.1/23298084/linux/ is split between core and packages (installed separately — like VMware Tools) and Nixpkgs uses the full version (which has all these packages within the Workstation bundle), like it used to be provided at https://download3.vmware.com/software/WKST-1751-LX/VMware-Workstation-Full-17.5.1-23298084.x86_64.bundle. The only way to get it now officially is through broadcom (https://support.broadcom.com/group/ecx/downloads), which requires logging in and providing address data. However, You can get it from unofficial source and even host it Yourself on GitHub.

For example: this overlay of mine makes VMware Workstation install correctly, fetching it from my GitHub, where I posted the binary of the currently used version. Notice that the orignal source (in my overlay it would be vsuper.src) cannot appear in the overlay, as it leads to error — if it appeared nix would try to access the original url, which doesn't exist. The source also appears in unpackPhase so it has to be redefined with the new value.

```
(self: super: {
  vmware-workstation = super.vmware-workstation.overrideAttrs (vself: vsuper: {
    src = self.fetchurl {
      url = "https://github.com/kulczwoj/vmware-workstation/releases/download/v${builtins.head (lib.splitString "." vself.version)}.0/VMware-Workstation-Full-${vself.version}-${vself.build}.x86_64.bundle";
      sha256 = "sha256-qmC3zvKoes77z3x6UkLHsJ17kQrL1a/rxe9mF+UMdJY=";
    };
    unpackPhase =
    let
      vmware-unpack-env = self.buildFHSEnv {
        name = "vmware-unpack-env";
        targetPkgs = pkgs: [ self.zlib ];
      };
    in ''
      ${vmware-unpack-env}/bin/vmware-unpack-env -c "sh ${vself.src} --extract unpacked"
    '';
  });
})
```

To use the version provided at softwareupdate.vmware.com one would have to completely rewrite the scripts in other build phases. Plus to manage the .tar format, one can use fetchzip (with stripRoot = false) in src `src = self.fetchzip {url = ...; sha256 = ...; stripRoot = false;}` and then point to the .bundle file in unpackPhase: `"sh ${vself.src}/VMware-Workstation-${vself.version}-${vself.build}.x86_64.bundle --extract unpacked"`, or even in src: `src = "${self.fetchzip {...}}/VMware-Workstation-${vself.version}-${vself.build}.x86_64.bundle"`
