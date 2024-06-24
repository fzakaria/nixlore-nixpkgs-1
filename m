From: "michaelfranzl" <michaelfranzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd NSS module not working (nscd, nsncd, libnss, libc)
Date: Mon, 24 Jun 2024 17:04:17 +0000
Message-ID: <322022.c2187026665@nixpkgs.nixlore.dev>
In-Reply-To: <322022@nixpkgs.nixlore.dev>
References: <322022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322022#issuecomment-2187026665
X-GitHub-Login: michaelfranzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jchv The following flake declares a system that exhibits the issue:
```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";
    nixos-generators = {
      url = "github:nix-community/nixos-generators";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = { self, nixpkgs, nixos-generators, ... }: {
    packages.x86_64-linux = {
      default = nixos-generators.nixosGenerate {
        system = "x86_64-linux";
        format = "qcow";
        modules = [
          ({ ... }: { nix.registry.nixpkgs.flake = nixpkgs; })
          ({
            lib,
            pkgs,
            ...
          }: {
            services.sshd.enable = true;
            system.stateVersion = lib.version;
            users.users.root.password = "root";
            services.openssh.settings.PermitRootLogin = lib.mkOverride 999 "yes";
            services.getty.autologinUser = lib.mkOverride 999 "root";
            services.resolved.enable = true;
            virtualisation = {
              libvirtd = {
                enable = true;
                nss = {
                  enable = true;
                  enableGuest = true;
                };
              };
            };
          })
        ];
      };
    };
  };
}
```
I can't attach `flake.lock`, so here quoted for full reproducibility:
```json
{
  "nodes": {
    "nixlib": {
      "locked": {
        "lastModified": 1712450863,
        "narHash": "sha256-K6IkdtMtq9xktmYPj0uaYc8NsIqHuaAoRBaMgu9Fvrw=",
        "owner": "nix-community",
        "repo": "nixpkgs.lib",
        "rev": "3c62b6a12571c9a7f65ab037173ee153d539905f",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "repo": "nixpkgs.lib",
        "type": "github"
      }
    },
    "nixos-generators": {
      "inputs": {
        "nixlib": "nixlib",
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1718025593,
        "narHash": "sha256-WZ1gdKq/9u1Ns/oXuNsDm+W0salonVA0VY1amw8urJ4=",
        "owner": "nix-community",
        "repo": "nixos-generators",
        "rev": "35c20ba421dfa5059e20e0ef2343c875372bdcf3",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "repo": "nixos-generators",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1719145550,
        "narHash": "sha256-K0i/coxxTEl30tgt4oALaylQfxqbotTSNb1/+g+mKMQ=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "e4509b3a560c87a8d4cb6f9992b8915abf9e36d8",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-24.05",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixos-generators": "nixos-generators",
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
On the host, build the image and start the VM:
```sh
nix build
cp result/nixos.qcow2 .
export LIBVIRT_DEFAULT_URI=qemu:///system
virt-install --disk ./nixos.qcow2 --os-variant=debian11 --name nsstest --import --noautoconsole
```
In the VM:
```sh
# stub the VM IP address to resolve
cat <<EOF > /var/lib/libvirt/dnsmasq/virbr0.macs
[
  {
    "domain": "debian11",
    "macs": [
      "52:54:00:60:dc:fe"
    ]
  }
]
EOF

cat <<EOF > /var/lib/libvirt/dnsmasq/virbr0.status
[
  {
    "ip-address": "192.168.122.8",
    "mac-address": "52:54:00:60:dc:fe",
    "hostname": "debian11",
    "expiry-time": 1819155914
  }
]
EOF

getent hosts debian11 # this should get the IP address out of the plain text file in /var/lib/libvirt/dnsmasq
# no result, exit code 2
```
