From: "tcurdt" <tcurdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy tls internal not working
Date: Sat, 02 Dec 2023 16:26:08 +0000
Message-ID: <270297.c1837195485@nixpkgs.nixlore.dev>
In-Reply-To: <270297@nixpkgs.nixlore.dev>
References: <270297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270297#issuecomment-1837195485
X-GitHub-Login: tcurdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `certutil` is available via `nss.tools`

```
{ config, pkgs, ... }:
{

  environment.systemPackages = with pkgs; [
    nss.tools
  ];

  services.caddy = {
    enable = true;

    # curl localhost -i -H "Host: example.org"
    # reverse_proxy http://127.0.0.1:8080
    virtualHosts."example.org" = {
      extraConfig = ''
        respond "OK"
        tls internal
      '';
    };
  };

}
```
but this way caddy still doesn't find it.
