From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 11 Aug 2026 10:18:50 +0000
Message-ID: <406725.c5251870916@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-5251870916
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks, an update on Meshnet:

You can use the changes in the unmerged [**nordvpn-mesh** branch](https://github.com/different-error/nixpkgs/tree/nordvpn-meshnet). This contains the changes found in the aforementioned PRs #549793 and #547437, along with the changes in my [**pepper** branch](https://github.com/different-error/nordvpn-linux/tree/pepper) for upstream **nordvpn-linux**. NordSecurity/nordvpn-linux#1648 tracks the ongoing discussion with upstream to merge NixOS-relevant features and fixes for Meshnet.

I haven't explored all the features of Meshnet and have only experimented with **fileshare**, which should work.

In the meantime, feel free to use **nordvpn-meshnet** in your flake:

```nix
inputs = {
  # ...
  nordvpn-meshnet.url = "github:different-error/nixpkgs/nordvpn-meshnet";
};
outputs =
{
  self,
  nordvpn-meshnet,
  ...
}:
let
  # ...
  pkgs-nordvpn = import nordvpn-meshnet { inherit system; };
  nordvpnModule = {
    disabledModules = [ "services/networking/nordvpn.nix" ];
    imports = [ "${nordvpn-meshnet}/nixos/modules/services/networking/nordvpn.nix" ];
    nixpkgs.overlays = [
      (_final: _prev: { nordvpn = pkgs-nordvpn.nordvpn; })
    ];
  };
in
  # ...
  nixpkgs-unstable.lib.nixosSystem {
    # ...
    modules = [
      nordvpnModule
      # ...
    ];
  }
```

and note the corresponding new firewall and networking configuration:

```nix
  networking.firewall = {
    enable = true;
  };
  networking.hosts = {
    "1.2.3.4" = [ "peer1" ];
  };
```

No need to set `checkReversePath = "loose";` as that has moved into the module itself (seems like every other VPN on here does this too).

:beers:
