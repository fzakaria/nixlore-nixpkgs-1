From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Fri, 04 Apr 2025 08:03:42 +0000
Message-ID: <392841.c2777875962@nixpkgs.nixlore.dev>
In-Reply-To: <392841@nixpkgs.nixlore.dev>
References: <392841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392841#issuecomment-2777875962
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Combining what I said in the last 2 comments, you can make it work automatically by adding this into your config:
```nix
  nixpkgs.overlays = [
    (
      final: prev:
      let
        finalAttrs = final.vmware-workstation;
        version = "17.6.1";
        build = "24319023";
        baseUrl = "https://web.archive.org/web/20241105192443if_/https://softwareupdate.vmware.com/cds/vmw-desktop/ws/${version}/${build}/linux";
        vmware-unpack-env = prev.buildFHSEnv {
          pname = "vmware-unpack-env";
          inherit version;
          targetPkgs = pkgs: [ pkgs.zlib ];
        };
      in
      {
        vmware-workstation = prev.vmware-workstation.overrideAttrs {
          src =
            prev.fetchzip {
              url = "${baseUrl}/core/VMware-Workstation-${version}-${build}.x86_64.bundle.tar";
              hash = "sha256-VzfiIawBDz0f1w3eynivW41Pn4SqvYf/8o9q14hln4s=";
              stripRoot = false;
            }
            + "/VMware-Workstation-${version}-${build}.x86_64.bundle";
          unpackPhase = ''
            ${vmware-unpack-env}/bin/vmware-unpack-env -c "sh ${finalAttrs.src} --extract unpacked"
          '';
        };
      }
    )
  ];
```

Do note that as this pins vmware workstation to the last publicly downloadable version using the internet archive, it [may not work with newer kernels](https://github.com/NixOS/nixpkgs/pull/393795#discussion_r2021708943) so you need to pin it (and pin vmware-modules) in the future.
