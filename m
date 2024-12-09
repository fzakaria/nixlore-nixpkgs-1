From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Mon, 09 Dec 2024 13:59:05 +0000
Message-ID: <361461.c2528037083@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#issuecomment-2528037083
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the full code that I'm testing with that got the above infinite recursion, which is already using `no-zfs` profile:
```
# nix build --show-trace .#nixosConfigurations.exampleIso.config.system.build.isoImage
{
  description = "Bcachefs enabled installation media";
  inputs.nixos.url = "github:MakiseKurisu/nixpkgs/bcachefs-base";
  outputs = { self, nixos }: {
    nixosConfigurations = {
      exampleIso = nixos.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          "${nixos}/nixos/modules/installer/cd-dvd/installation-cd-minimal-new-kernel-no-zfs.nix"
          ({ lib, pkgs, ... }: {
            # Might be required as a workaround for bug
            # https://github.com/NixOS/nixpkgs/issues/32279
            environment.systemPackages = [ pkgs.keyutils ];
            # boot.supportedFilesystems = [ "bcachefs" ];
            # boot.kernelPackages = pkgs.linuxPackages_latest;
          })
        ];
      };
    };
  };
}
```
Either way I don't think this is related to ZFS, but I'm also not sure how to fix this infinite recursion issue.
