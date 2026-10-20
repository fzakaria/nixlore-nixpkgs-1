From: "almounah" <almounah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: issues connecting to VPN regardless of protocal.
Date: Tue, 20 Oct 2026 22:58:28 +0000
Message-ID: <425431.c6303663358@nixpkgs.nixlore.dev>
In-Reply-To: <425431@nixpkgs.nixlore.dev>
References: <425431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425431#issuecomment-6303663358
X-GitHub-Login: almounah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

For me what worked was adding myself to the networkmanager group.

These system packages:
```
...
    proton-vpn-cli
    wireguard-tools
    proton-vpn
    openvpn
    python313Packages.proton-core
    python313Packages.proton-vpn-api-core
    python313Packages.proton-vpn-local-agent
    python313Packages.pycairo
    python313Packages.pygobject3
    python313Packages.pyxdg
...
```
And this configuration.nix
```
  networking.networkmanager.plugins = with pkgs; [
    networkmanager-fortisslvpn
    networkmanager-iodine
    networkmanager-l2tp
    networkmanager-openconnect
    networkmanager-openvpn
    networkmanager-sstp
    networkmanager-vpnc
    networkmanager-strongswan
  ];
  users.users.almounah = {
    isNormalUser = true;
    extraGroups = [ 
      "networkmanager"    # <<=================================== This here 
      "wheel"
    ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

```
Full conf in [https://codeberg.org/almounah/nixos-config](https://codeberg.org/almounah/nixos-config)

I can connect with the CLI.
