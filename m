From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vmware unlocker NixOS for configuration.nix
Date: Sun, 01 Sep 2024 03:37:29 +0000
Message-ID: <338728.c2323148664@nixpkgs.nixlore.dev>
In-Reply-To: <338728@nixpkgs.nixlore.dev>
References: <338728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338728#issuecomment-2323148664
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the moment, I think this would be the way to do an overlay in `configuration.nix`:

```nix
{ config, pkgs, lib, ... }:
let
  sysVersion = "23.05";

  vmwareWorkstationOverlay = self: super: {
    vmware-workstation = super.vmware-workstation.override {
      enableMacOSGuests = true;
    };
  };
in
{
  nixpkgs.overlays = [ vmwareWorkstationOverlay ];
```
