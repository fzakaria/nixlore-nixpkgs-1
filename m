From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Tue, 19 Dec 2023 19:48:57 +0000
Message-ID: <275484.c1863381721@nixpkgs.nixlore.dev>
In-Reply-To: <275484@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#issuecomment-1863381721
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I came across a situation where the web server produces duplicate headers.
And Nginx developers recommend specifying the `Alt-Svc` header in the location block.
Now I'm trying to use this variant:
```
  '' + lib.optionalString config.services.nginx.virtualHosts.${cfg.settings.server.DOMAIN}.forceSSL ''
    add_header Strict-Transport-Security 'max-age=63072000; includeSubDomains';
  '' + lib.optionalString (config.services.nginx.virtualHosts.${cfg.settings.server.DOMAIN}.http3 && config.services.nginx.virtualHosts.${cfg.settings.server.DOMAIN}.quic) ''
    add_header Alt-Svc 'h3=":$server_port"; ma=86400';
  '';
```
