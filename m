From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Sat, 23 Dec 2023 07:26:14 +0000
Message-ID: <275484.c1868229680@nixpkgs.nixlore.dev>
In-Reply-To: <275484@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#issuecomment-1868229680
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds thanks, update PR. Need to correct a comment in a commit?

> I'd lOve a follow-up PR that introduces an option like `services.nginx.virtualHosts.<name>.extraLocationConfig`, whose content is added to all `services.nginx.virtualHosts.<name>.locations.*.extraConfig`. Then the `add_header Alt-Svc 'h3=":$server_port"; ma=86400';` could safely be added there.

I'm currently using this variant:
```
let
  nginxCommonHeaders = lib.optionalString config.services.nginx.virtualHosts.${cfg.settings.server.DOMAIN}.forceSSL ''
    add_header Strict-Transport-Security 'max-age=63072000; includeSubDomains';
  '' + lib.optionalString (config.services.nginx.virtualHosts.${cfg.settings.server.DOMAIN}.quic && config.services.nginx.virtualHosts.${cfg.settings.server.DOMAIN}.http3) ''
    add_header Alt-Svc 'h3=":$server_port"; ma=604800';
  '';
...
      virtualHosts."${cfg.settings.server.DOMAIN}" = {
        locations."/" = {
          tryFiles = "$uri @gitea";
          priority = 1100;

          extraConfig = ''
            add_header Cache-Control 'public, max-age=604800, must-revalidate';
          '' + nginxCommonHeaders;
        };
...
```
