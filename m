From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 05 Jun 2025 18:55:44 +0000
Message-ID: <361571.c2945710813@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2945710813
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That much for an adblocker? Hold my beer. :)

## With own resolver

```nix
{ ... }:
{
  services.bind = {
    enable = true;
    listenOn = [ ];
    listenOnIpv6 = [ ];
    extraOptions = "listen-on port 553 { any; };";
  };

  services.dnsmasq = {
    enable = true;
    resolveLocalQueries = false;
    settings = {
      no-hosts = true;
      no-resolv = true;
      no-poll = true;
      server = [ "127.0.0.1#553" ];

      addn-hosts = (fetchGit {
        url = "https://github.com/StevenBlack/hosts.git";
      }) + "/hosts";
    };
  };

  networking.firewall = {
    allowedTCPPorts = [ 53 ];
    allowedUDPPorts = [ 53 ];
  };
}
```

## With external resolver

```nix
{ ... }:
{
  services.dnsmasq = {
    enable = true;
    resolveLocalQueries = false;
    settings = {
      no-hosts = true;
      no-resolv = true;
      no-poll = true;
      server = [ "9.9.9.9" ];

      addn-hosts = (fetchGit {
        url = "https://github.com/StevenBlack/hosts.git";
      }) + "/hosts";
    };
  };

  networking.firewall = {
    allowedTCPPorts = [ 53 ];
    allowedUDPPorts = [ 53 ];
  };
}
```
