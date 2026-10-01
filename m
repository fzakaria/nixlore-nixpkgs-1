From: "sbrow" <sbrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/Technitium_DNS_Server:_=E2=80=9Caccess_denied?= =?utf-8?q?=E2=80=9D_at_/var/lib/technitium-dns-server?=
Date: Thu, 01 Oct 2026 20:15:56 +0000
Message-ID: <416320.c5939729120@nixpkgs.nixlore.dev>
In-Reply-To: <416320@nixpkgs.nixlore.dev>
References: <416320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416320#issuecomment-5939729120
X-GitHub-Login: sbrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alemonmk It is a brand new installation. The only way I could get it to work was by following the advice here (Completely overriding the default systemd service). https://discourse.nixos.org/t/technitium-dns-fails-with-access-denied-at-var-lib/64672/4

```nix
# my current nix config for the service
{ lib, ... }: {
  # https://github.com/NixOS/nixpkgs/issues/416320
  systemd.services.technitium-dns-server.serviceConfig = {
    DynamicUser = true;

    StateDirectory = lib.mkForce "technitium";
    LogsDirectory = lib.mkForce "technitium";
    CacheDirectory = lib.mkForce "technitium";

    WorkingDirectory = "/var/lib/technitium"; # lib.mkForce null;
    ReadWritePaths = "/var/lib/technitium /var/log/technitium /var/cache/technitium";

    BindPaths = lib.mkForce null;
  };

  services.technitium-dns-server = {
    enable = true;
    openFirewall = true;

    firewallTCPPorts = [
      # Default
      53
      5380
      53443

      # extra
      # 443
      853
    ];

    firewallUDPPorts = [
      53
    ];
  };

  # Client Settings
  # TODO: Disable when other clients use it.
  networking.nameservers = [
    "10.0.0.X"
    "192.168.8.X"
    "127.0.0.1"
  ];

  # If using dhcpcd:
  networking.dhcpcd.extraConfig = "nohook resolv.conf";
  # If using NetworkManager:
  # networkmanager.dns = "none";
}
```
