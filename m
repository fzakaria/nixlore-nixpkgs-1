From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd NSS module not working (nscd, nsncd, libnss, libc)
Date: Tue, 25 Jun 2024 02:01:49 +0000
Message-ID: <322022.c2187787633@nixpkgs.nixlore.dev>
In-Reply-To: <322022@nixpkgs.nixlore.dev>
References: <322022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322022#issuecomment-2187787633
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best workaround I can come up with for now is to manually add the NSS module(s) you want at a higher priority than `resolved`. This may have some negative implications depending on your DNS configuration, but after playing around with things none of my other ideas worked well. (Another idea I had was to have `resolve` appear twice in the `nsswitch.conf` `hosts` list, but I wasn't able to get the desired result, and doing something like that would be a potentially gnarly breaking change, too.)

```nix
{
    system.nssModules = [ config.virtualisation.libvirtd.package ];
    system.nssDatabases.hosts = lib.mkBefore [ "libvirt libvirt_guest" ];
}
```

For the previous reproduction, something like this should work as expected:

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";
    nixos-generators = {
      url = "github:nix-community/nixos-generators";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    { nixpkgs, nixos-generators, ... }:
    {
      packages.x86_64-linux = {
        default = nixos-generators.nixosGenerate {
          system = "x86_64-linux";
          format = "qcow";
          modules = [
            { nix.registry.nixpkgs.flake = nixpkgs; }
            (
              { lib, config, ... }:
              {
                services.sshd.enable = true;
                system.stateVersion = lib.version;
                users.users.root.password = "root";
                services.openssh.settings.PermitRootLogin = lib.mkOverride 999 "yes";
                services.getty.autologinUser = lib.mkOverride 999 "root";
                services.resolved.enable = true;
                system.nssModules = [ config.virtualisation.libvirtd.package ];
                system.nssDatabases.hosts = lib.mkBefore [ "libvirt libvirt_guest" ];
                virtualisation.libvirtd.enable = true;
              }
            )
          ];
        };
      };
    };
}
```

It's unfortunate that there is no "nicer" solution here, but hopefully this at least helps.

I think I have hit a stopping point finally, sorry about sending a bunch of replies.
