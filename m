From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkd: Cannot define a netdev (or network, etc) across multiple NixOS modules
Date: Thu, 06 Feb 2025 08:40:26 +0000
Message-ID: <375960.c2639166912@nixpkgs.nixlore.dev>
In-Reply-To: <375960@nixpkgs.nixlore.dev>
References: <375960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375960#issuecomment-2639166912
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also running into this, but in an even simpler way: simply by defining the data in a separate nix file and trying to reference it:
```nix
# in local.nix
{
vlan2 = {
  iface = "vlan2";
  id = 2;
  routes = [
    {
      Gateway = "10.4.0.2";
      Table = "my-table";
    }
  ];
}
}
  
## in my config
let 
  vlan = import ./local.nix

in
{
  systemd.network.networks = {
    "30-vlan2" = {
      matchConfig.Name = "vlan2";
      vlan = vlan.vlan2.id;
      routes = lib.optional (vlan.vlan2 ? routes)  vlan.vlan2.routes;
    };
  };
}
```

Results in:

```
error: A definition for option `systemd.network.networks."30-vlan2".routes."[definition 1-entry 1]"' is not of type `attribute set of (systemd option)'. Definition values:
 - In `..some config file..nix':
           [
             {
               Gateway = "10.4.0.2";
               Table = "my-table";
             }
           ...
```
