From: "TRPB" <TRPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Option to allow containers to bind to specific interfaces
Date: Sun, 21 Jul 2024 02:56:45 +0000
Message-ID: <328812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328812
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the following option in `containers..forwardPorts`:
```
    forwardPorts = [
      {
        containerPort = 80;
        hostPort = 8080;
        protocol = "tcp";
        interfaces = [
          "lo"
        ];
      }

```
A list of interfaces can be specified so that different services can listen on IP addresses.

In addition, it allows the loopback interface to be bound

## Description of changes

Feedback is welcome, this is my first time doing anything in the nix language that isn't just defining data structures for system configuration so no doubt there are better ways to achieve what I've done here.

The current containers implementation has a few limitations when it comes to port forwarding:

- You cannot bind ports on different interfaces on the host, it's (nearly) all or nothing
- The loopback interface cannot be bound

The last one is a little surprising. Tools like docker make us used to being able to access a container via `127.0.0.1:80` or whatever.

There are quite a few times when I'd like to access a container locally but not expose it to the rest of the network. For example a web development machine. While the firewall can do this, why bind the port only to have the firewall block access to it?

Alternatively, a machine with a public and local interface on the network, I can differentiate between internet facing services and local only services.

## Implementation

There is a new `interfaces` option in `forwardPorts` when declaring a container.

Example:
```
  containers.web = {
    autoStart = true;
    privateNetwork = true;
    config = ./lemp.nix;
    extraFlags = [ "--U ];

    hostAddress = "192.168.100.10";
    localAddress = "192.168.100.11";

    bindMounts = {
      "/app" = {
        hostPath = "/tmp";
        isReadOnly = true;
      };
    };

    forwardPorts = [
      {
        containerPort = 80;
        hostPort = 8080;
        protocol = "tcp";
        interfaces = [
          "lo"
        ];
      }
    ];
  };
```
### Implementation choices

Nspawn's port options are very limited. This implementation skips it and manually configures port forwarding from the host to the container.

Interface names were chosen over IP addresses as IPs can change. For example, running a service on a machine on the local network and accessing it via the hostname is not uncommon. By using interface it doesn't matter if the IP changes `machinename:port` will still work to other machines on the network if the host IP changes.

I'm using `socat` to handle the forwarding. It may be possible to do this with IP tables but regardless what I tried I could not get forwarding to work on the loopback address. Though I'm no iptables expert. Similar issue [described here](https://serverfault.com/questions/665739/forwarding-a-port-on-the-loopback-interface-to-a-remote-ip-port)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/328812
base-commit: 93d0d593bd41009fda4ae79500e83ca63f55cbd3
