From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible: How to install additional python modules to be used by Ansible (or: Ansible cannot find the kubernetes module on the installed python)?
Date: Wed, 02 Jul 2025 12:40:12 +0000
Message-ID: <375350.c3027725815@nixpkgs.nixlore.dev>
In-Reply-To: <375350@nixpkgs.nixlore.dev>
References: <375350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375350#issuecomment-3027725815
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried to override attributes for ansible like the following?

```nix
(ansible.overrideAttrs (attrs: {
      propagatedBuildInputs = attrs.propagatedBuildInputs ++ (with python3Packages; [ passlib ]);
    })) azure-cli
```
found in https://github.com/lilyinstarlight/foosteros/blob/bdfcbca5a0b0124f8519b57217891efb6508f124/config/azure.nix#L5-L7

FYI: `propagatedBuildInputs` was renamed to `dependencies`. Current state in NixOS 25.05: https://github.com/NixOS/nixpkgs/blob/b43c397f6c213918d6cfe6e3550abfe79b5d1c51/pkgs/development/python-modules/ansible/default.nix#L47
