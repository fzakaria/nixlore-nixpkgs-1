From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add configureNginx option
Date: Sat, 12 Apr 2025 17:19:33 +0000
Message-ID: <385637.c2798914026@nixpkgs.nixlore.dev>
In-Reply-To: <385637@nixpkgs.nixlore.dev>
References: <385637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385637#issuecomment-2798914026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not entirely convinced why we should have this option. Please elaborate why this is necessary.

That's easy to explain: You don't want to copy the following snippet around:

```nix
{
  enable = true;
  upstreams.paperless.servers."http://${cfg.address}:${toString cfg.port}" = { };
  virtualHosts.${cfg.domain} = {
    forceSSL = lib.mkDefault true;
    locations = {
      "/".proxyPass = "http://paperless";
      "/static/" = {
        root = config.services.paperless.package;
        extraConfig = ''
          rewrite ^/(.*)$ /lib/paperless-ngx/$1 break;
        '';
      };
      "/ws/status" = {
        proxyPass = "http://paperless";
        proxyWebsockets = true;
      };
    };
  };
}
```
