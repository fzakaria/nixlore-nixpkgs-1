From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Wed, 26 Jun 2024 08:07:41 +0000
Message-ID: <322593.c2191078617@nixpkgs.nixlore.dev>
In-Reply-To: <322593@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#issuecomment-2191078617
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to run commands as `openstack loadbalancer ...`.

Here is my shell.nix :
```nix

let
  pkgs = import <nixpkgs> {};
in pkgs.mkShell {
  packages = [
    (pkgs.python3.withPackages (python-pkgs: [
      # select Python packages here
      python-pkgs.python-openstackclient
      (pkgs.callPackage ./pkgs/development/python-modules/python-octaviaclient/default.nix)
    ]))
  ];
}
```
```shell
➜ openstack loadbalancer
openstack: 'loadbalancer' is not an openstack command. See 'openstack --help'.

```
What am I doing wrong here ?
