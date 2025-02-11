From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: don't add hostname / FQDN entries to `/etc/hosts`
Date: Tue, 11 Feb 2025 14:53:28 +0000
Message-ID: <380987.c2651057540@nixpkgs.nixlore.dev>
In-Reply-To: <380987@nixpkgs.nixlore.dev>
References: <380987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380987#issuecomment-2651057540
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I uncomment the `virtualisation.vlans` line, the test now fails. Previously, it passed regardless. Is this expected?

I wouldn't go as far as to say it's expected, but it makes sense given the way the config and modules work right now.

Options walkthrough
The `qemu-vm` module defines the `networking.primaryIP{,v6}Address` options:

https://github.com/NixOS/nixpkgs/blob/b4744ad4dac6759775c19367afd19ceb6a0a6e49/nixos/modules/virtualisation/qemu-vm.nix#L717-L729

It also drives the `virtualisation.vlans` option by default:

https://github.com/NixOS/nixpkgs/blob/a45fa362d887f4d4a7157d95c28ca9ce2899b70e/nixos/modules/virtualisation/qemu-vm.nix#L616-L618

That's then picked up by the testing framework's network config and converted into a set of `networking.interfaces` attributes:

https://github.com/NixOS/nixpkgs/blob/b4744ad4dac6759775c19367afd19ceb6a0a6e49/nixos/lib/testing/network.nix#L35-L63

Additionally, this let binding is further used to then drive the `primaryIP{,v6}Address` options:

https://github.com/NixOS/nixpkgs/blob/b4744ad4dac6759775c19367afd19ceb6a0a6e49/nixos/lib/testing/network.nix#L81-L87

And, finally, that's used to create an `extraHosts` entry:

https://github.com/NixOS/nixpkgs/blob/b4744ad4dac6759775c19367afd19ceb6a0a6e49/nixos/lib/testing/network.nix#L94-L110

We thus end up with an explicit `extraHosts` setting for the default `vlans = [ 1 ];` configuration...
```nix
nix-repl> nixosTests.alyssais-network.nodes.machine.virtualisation.vlans  
[ 1 ]

nix-repl> nixosTests.alyssais-network.nodes.machine.networking.extraHosts
"192.168.1.1 ahost.adomain ahost\n2001:db8:1::1 ahost.adomain ahost\n\n"
```
...but no such entries when `vlans` is explicitly overridden:
```nix
nix-repl> nixosTests.alyssais-network.nodes.machine.virtualisation.vlans
[ ]

nix-repl> nixosTests.alyssais-network.nodes.machine.networking.extraHosts
"\n"
```
Now, for me there's two major takeaways from this:

- I think that, while convenient for other tests, the way that the NixOS testing framework currently drives many parts of the `networking.*` attributes by default is actively harmful to tests of network-related subsystems. What your example above and [my comment](https://github.com/NixOS/nixpkgs/pull/380987#discussion_r1949846006) shows is that we're often not testing the actual NixOS modules as would be used on a deployed system, but artifacts of the test environment itself.

- Specially, I think that the `qemu-vm.nix` module should not introduce the `networking.primaryIP{,v6}Address` options.

  It actually does seem like a neat concept, and could be used to set up `/etc/hosts` mappings for a machine's primary IPs outside the test environment (similar to the default `hosts` file on Debian systems).

  Having a hybrid of "option defined in the system config, but only in an optional module that's not indexed in search.nixos.org, and only driven and used by the test framework itself" just leads to confusion.

The changes of this PR themselves work as expected: a machine will be unable to resolve its own FQDN when neither an explicit hosts entry, nor appropriate DNS records exists. Whether what the `qemu-vm.nix` module or test infrastructure does makes sense is another question.
