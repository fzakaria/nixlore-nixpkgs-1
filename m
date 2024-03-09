From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-nats-exporter: new module
Date: Sat, 09 Mar 2024 07:01:27 +0000
Message-ID: <291321.r1926107483@nixpkgs.nixlore.dev>
In-Reply-To: <291321@nixpkgs.nixlore.dev>
References: <291321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291321#pullrequestreview-1926107483
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works as expected.

```
     networking.firewall.allowedTCPPorts = [
       config.services.prometheus.exporters.nats.port
     ];

    services.prometheus = {
      exporters = {
        nats = {
          enable = true;
          extraFlags = [ "-varz" "-jsz=all" ];
        };
      };
    };
```

Reviewed-by: lblasc <lblasc@users.noreply.github.com>
