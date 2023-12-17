From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add DHCP option for systemd-initrd networking
Date: Sun, 17 Dec 2023 14:38:28 +0000
Message-ID: <274997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274997
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is useful to have an option for enabling DHCP with systemd-initrd networking.  This is already done for stage2 if `networking.useDHCP` and `networking.useNetworkd` are both enabled.

Something equivalent to
```nix
{
  boot.initrd.systemd = {
    enable = true;
    network = {
      enable = true;
      # taken from
      # nixos/modules/tasks/network-interfaces-systemd.nix
      networks = {
        "99-ethernet-default-dhcp" = {
          matchConfig.Name = [ "en*" "eth*" ];
          DHCP = "yes";
          networkConfig.IPv6PrivacyExtensions = "kernel";
        };
        "99-wireless-client-dhcp" = {
          matchConfig.WLANInterfaceType = "station";
          DHCP = "yes";
          networkConfig.IPv6PrivacyExtensions = "kernel";
          dhcpV4Config.RouteMetric = 1025;
          ipv6AcceptRAConfig.RouteMetric = 1025;
        };
      };
    };
  };
}
```

@ElvishJerricco

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274997
