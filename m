From: "Florz" <Florz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretalx: nginx.enable causes error "HTTP 403: CSRF" on all login attempts under /<eventname>/login/
Date: Sat, 07 Jun 2025 23:42:54 +0000
Message-ID: <414776.c2953230188@nixpkgs.nixlore.dev>
In-Reply-To: <414776@nixpkgs.nixlore.dev>
References: <414776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414776#issuecomment-2953230188
X-GitHub-Login: Florz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested it locally via `http://talks.lan.domain1.com/<eventname>/login` (local hostname also set under "Custom domain" for this test) and I could not reproduce the problem. So it seems to be something caused by my setup with the additional reverse proxy.
On the other hand Firefox did not even want to access the site via http and I had to use a different browser. (probably due to HSTS)

The proxy protocol sounds interesting but I can't test it right now. It seems that this requires significant changes to my reverse proxy config. I think I will stick with my workaround for now.

For my usecase with an SSH based reverse port forwarding from the service VM to a reverse proxy, my workaround now looks like this:
```
  services.nginx.virtualHosts.${config.services.pretalx.nginx.domain} = {
    # prevent access from the local network so that the faked HTTPS scheme does not introduce a security risk
    listen = [
      {
        addr = "127.0.0.1";
        port = 80;
        # proxyProtocol = true; # TODO
      }
      {
        addr = "[::1]";
        port = 80;
        # proxyProtocol = true; # TODO
      }
    ];
    locations."/" = {
      recommendedProxySettings = false;
      extraConfig = ''
        proxy_set_header        Host $host;
        proxy_set_header        X-Real-IP $remote_addr;
        proxy_set_header        X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header        X-Forwarded-Proto https;
        proxy_set_header        X-Forwarded-Scheme https;
        proxy_set_header        X-Forwarded-Host $host;
        proxy_set_header        X-Forwarded-Server $host;
      '';
    };
  };
```
