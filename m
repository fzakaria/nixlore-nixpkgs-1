From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frigate: Also listen on port 5000
Date: Sat, 04 Jan 2025 17:34:44 +0000
Message-ID: <370762.c2571363698@nixpkgs.nixlore.dev>
In-Reply-To: <370762@nixpkgs.nixlore.dev>
References: <370762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370762#issuecomment-2571363698
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The really weird part is that you get a 403 Forbidden and not a 401 Authorization Required, which I'm not even sure is coming from frigate...

Right on the money. I had a `deny` nginx directive that lived in my frigate config before built-in auth was a thing. I needed to prepend `allow 127.0.0.1` and it works now.

Working config.

```
{ lib, ... }:
let
  srvName = "frigate";
in
{
  # Allow access from self
  services.nginx.virtualHosts.${lib.homelab.getServiceFqdn srvName}.extraConfig =
    "allow 127.0.0.1;";

  disabledModules = [
    "services/video/frigate.nix"
  ];

  imports = [
    ./frigate-370762.nix # Full code of the module from the PR
  ];
}
```
