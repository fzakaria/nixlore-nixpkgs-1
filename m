From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Wed, 26 Mar 2025 19:04:38 +0000
Message-ID: <392841.c2755482904@nixpkgs.nixlore.dev>
In-Reply-To: <392841@nixpkgs.nixlore.dev>
References: <392841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392841#issuecomment-2755482904
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to authenticate the download issue or any workarounds to make the build work?

With a broadcom account, download the currently 17.6.1 vmware bundle file

Obtain the downloaded file's hash and add it to the nix store (edit the path here and run it)
```sh
nix hash to-sri --type sha256 $(nix-prefetch-url --type sha256 file:///home/your-user/Downloads/VMware-Workstation-17.6.1-24319023.x86_64.bundle.tar)
```

Add this to your config, update the hash that you got before and rebuild:
```nix
nixpkgs.overlays = [
  (
    final: prev:
    let
      finalAttrs = final.vmware-workstation;
      baseUrl = "https://softwareupdate.vmware.com/cds/vmw-desktop/ws/${finalAttrs.version}/${finalAttrs.build}/linux";
      vmware-unpack-env = prev.buildFHSEnv {
        pname = "vmware-unpack-env";
        inherit (finalAttrs) version;
        targetPkgs = pkgs: [ pkgs.zlib ];
      };
    in
    {
      vmware-workstation = prev.vmware-workstation.overrideAttrs rec {
        src = prev.requireFile rec {
          name = "VMware-Workstation-${finalAttrs.version}-${finalAttrs.build}.x86_64.bundle.tar";
          url = "${baseUrl}/core/${name}";
          hash = "sha256-FzcS/koLJTXiUWH5H1Au0Eiz8VAH8mboidkQeDLRPmQ=";
        };
        unpackPhase =''
          tar -xf ${src}
          ${vmware-unpack-env}/bin/vmware-unpack-env -c "sh VMware-Workstation-17.6.1-24319023.x86_64.bundle --extract unpacked"
        '';
      };
    }
  )
];
```

You may get a message that "Unfortunately, we cannot download file VMware-Workstation-17.6.1-24319023.x86_64.bundle.tar automatically.", follow the instructions in the error message, essentially run the following then rebuild again:
```sh
nix-store --add-fixed sha256 VMware-Workstation-17.6.1-24319023.x86_64.bundle.tar
```

In theory this should work for 17.6.1, newer versions probably require more tweaking. However I haven't tested it with an actual vmware file

Edit: updated the nix config because the previous didn't work
