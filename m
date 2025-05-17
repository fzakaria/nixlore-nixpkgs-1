From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: unconditional systemd-journald-audit.socket
Date: Sat, 17 May 2025 18:22:53 +0000
Message-ID: <408085.c2888525435@nixpkgs.nixlore.dev>
In-Reply-To: <408085@nixpkgs.nixlore.dev>
References: <408085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408085#issuecomment-2888525435
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reproducer

```nix
# flake.nix
{
  inputs.nixpkgs = {};

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem
      {
        system = builtins.currentSystem;
        modules =
        [
          "${nixpkgs}/nixos/modules/virtualisation/lxc-container.nix"
          ({ lib, pkgs, ... }:
          {
            # improve build caching for the PoC
            documentation.nixos.enable = lib.mkForce false;
          })
        ];
      };
    };
}
```

## Before

```console
% cat $(noglob nix build --impure --print-build-logs --print-out-paths -v --show-trace .#nixosConfigurations.test.config.system.build.toplevel --override-input nixpkgs github:NixOS/nixpkgs/4a38acefd66efefa0a09beab27c9a4cafb3ffd73)/etc/systemd/system/systemd-journald-audit.socket
[Unit]

[Socket]




[Install]
WantedBy=systemd-journald.service sockets.target
```

## After

```console
% cat $(noglob nix build --impure --print-build-logs --print-out-paths -v --show-trace .#nixosConfigurations.test.config.system.build.toplevel --override-input nixpkgs github:NixOS/nixpkgs/refs/pull/408085/head)/etc/systemd/system/systemd-journald-audit.socket
#  SPDX-License-Identifier: LGPL-2.1-or-later
#
#  This file is part of systemd.
#
#  systemd is free software; you can redistribute it and/or modify it
#  under the terms of the GNU Lesser General Public License as published by
#  the Free Software Foundation; either version 2.1 of the License, or
#  (at your option) any later version.

[Unit]
Description=Journal Audit Socket
Documentation=man:systemd-journald.service(8) man:journald.conf(5)
DefaultDependencies=no
Before=sockets.target
ConditionSecurity=audit
ConditionCapability=CAP_AUDIT_READ

[Socket]
Service=systemd-journald.service
ReceiveBuffer=128M
ListenNetlink=audit 1
PassCredentials=yes

[Install]
WantedBy=sockets.target
WantedBy=systemd-journald.service
```
