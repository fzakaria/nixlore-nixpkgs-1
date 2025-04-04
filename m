From: "FilipeS0usa" <FilipeS0usa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Always failed connecting to zero config Mikrotik routerBoard with Winbox & delay on scanning process
Date: Fri, 04 Apr 2025 17:33:04 +0000
Message-ID: <331175.c2779360556@nixpkgs.nixlore.dev>
In-Reply-To: <331175@nixpkgs.nixlore.dev>
References: <331175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331175#issuecomment-2779360556
X-GitHub-Login: FilipeS0usa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> This issue has been mentioned on **NixOS Discourse**. There might be relevant details there:
> 
> https://discourse.nixos.org/t/cant-scan-mikrotik-router-on-winbox-in-nixos-but-it-success-detect-connect-from-windows-10-vm/49926/1

I did what's on **NixOS Discourse** and it worked for me

```nix
{ config, pkgs, lib, ... }: {

  options = {
    winbox.enable = lib.mkEnableOption "enables winbox";
  };

  config = lib.mkIf config.winbox.enable {
    programs.winbox= {
      enable = true;
      package = pkgs.winbox4;
      openFirewall = true;
    };
    networking.firewall = {
      allowedTCPPorts = [ 80 443 ];
      allowedUDPPortRanges = [
        {
          from = 40000;
          to = 50000;
        }
      ];
    };
  };
}
```

But I have some security concerns about this solution. And why do I need to put this `networking.firewall.*` configuration if I already have the `programs.winbox.openFirewall = true;`? It doesn't make much sense, maybe I will review this in the future and try to find a better solution.
