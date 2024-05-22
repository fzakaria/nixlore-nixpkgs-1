From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: miniflux: Setting `CERT_DOMAIN` breaks stuff
Date: Wed, 22 May 2024 00:00:33 +0000
Message-ID: <291532.c2123613329@nixpkgs.nixlore.dev>
In-Reply-To: <291532@nixpkgs.nixlore.dev>
References: <291532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291532#issuecomment-2123613329
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expectation is to run a service like Miniflux behind a Reverse-Proxy (like nginx, caddy, ...):

```nix
  services.nginx.virtualHosts."feeds.example.com" = {
    enableACME = true;
    forceSSL = true;
    locations."/".proxyPass = "http://127.0.0.1:${config.services.miniflux.config.PORT}}";
  };
```

And if you really want miniflux do ACME for you, then here's what you need:

```nix
systemd.services.miniflux.serviceConfig = {
  AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
  CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
  PrivateUsers = false;
}
```

And with my Security Team hat on:

Relaxing the hardening for odd use-cases like that is something you can do in your own configuration. We should not need to support it.
