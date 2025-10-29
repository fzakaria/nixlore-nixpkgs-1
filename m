From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP on network bridges
Date: Wed, 29 Oct 2025 00:05:58 +0000
Message-ID: <355450.c3459119420@nixpkgs.nixlore.dev>
In-Reply-To: <355450@nixpkgs.nixlore.dev>
References: <355450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355450#issuecomment-3459119420
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did have that in combination and :/

my complete config (click to see here)
```nix
{ ... }:
{
  networking = {
    # Disable automatic DHCP on all interfaces
    useDHCP = false;
    dhcpcd = {
      persistent = true;
      denyInterfaces = [
        "enp5s0"
        "enp3s0f0"
        "enp3s0f1"
      ];
      allowInterfaces = [ "bridge" ];
    };
    # Enable DHCP on the bridge
    interfaces."bridge".useDHCP = true;

    bridges = {
      "bridge" = {
        interfaces = [
          "enp5s0" # RJ45 (1Gb/s)
          "enp3s0f0" # SFP+ (10Gb/s)
          "enp3s0f1" # SFP+ (10Gb/s)
        ];
        rstp = true;
      };
    };
  };
}

```
