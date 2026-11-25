From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tayga: introduce RFC42 settings option
Date: Wed, 25 Nov 2026 07:28:35 +0000
Message-ID: <591242.rc4691686989@nixpkgs.nixlore.dev>
In-Reply-To: <591242.patch.afb481bead82@nixpkgs.nixlore.dev>
References: <591242@nixpkgs.nixlore.dev> <591242.patch.afb481bead82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591242#discussion_r4691686989
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125072835.9vHrVdLmSZ4outC55UdYuBQRUJaER71dRNWDkyFtUd0@z>

> diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
> @@ -12,24 +12,26 @@ let
> [...]
> -    ${optionalString (cfg.ipv6.address != null) "ipv6-addr ${cfg.ipv6.address}"}
> -
> -    prefix ${strAddr cfg.ipv6.pool}
> -    dynamic-pool ${strAddr cfg.ipv4.pool}
> -    data-dir ${cfg.dataDir}
> -
> -    ${concatStringsSep "\n" (mapAttrsToList (ipv4: ipv6: "map " + ipv4 + " " + ipv6) cfg.mappings)}
> +  renderValue =

I think you could use one of the `pkgs.formats`. Try something like this:
```nix
with import <nixpkgs> { };

let

  taygaConf = pkgs.formats.keyValue {
    listsAsDuplicateKeys = true;
    mkKeyValue = lib.generators.mkKeyValueDefault {
      mkValueString =
        v:
        if v == true then
          "yes"
        else if v == false then
          "no"
        else
          lib.generators.mkValueStringDefault { } v;
    } " ";
  };

in

taygaConf.generate "tayga.conf" {
  tun-device = "nat64";
  ipv4-addr = "192.168.255.1";
  wkpf-strict = false;
  map = [
    "192.168.5.42 2001:db8:1:4444::1"
    "192.168.5.43 2001:db8:1:4444::2"
    "192.168.255.2 2001:db8:1:569::143"
  ];
}
```
