From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretalx: nginx.enable causes error "HTTP 403: CSRF" on all login attempts under /<eventname>/login/
Date: Sat, 07 Jun 2025 17:50:37 +0000
Message-ID: <414776.c2952809780@nixpkgs.nixlore.dev>
In-Reply-To: <414776@nixpkgs.nixlore.dev>
References: <414776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414776#issuecomment-2952809780
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I see it our nginx config lacks an option to set up custom domains, since we cannot infer these from Pretix event settings. More concretely that means we'd need to configure aliases on the virtual host and you'd need to extend your certificate accordingly:
```nix
services.nginx.virtualHosts."talks.example.com" = {
  serverAliases = [
    "talks.example.net"
    "talks.example.org"
  ];
};
```
Given that you can set up arbitrary domains on pretix.com and TLS just works, they are very likely to run something else, and sure enough it is Caddy, which takes care of certificates.
```
* Request completely sent off
< HTTP/1.1 308 Permanent Redirect
< Connection: close
< Location: https://talks.nixcon.org/
< Server: Caddy
< Date: Sat, 07 Jun 2025 17:41:16 GMT
< Content-Length: 0
```
That's not super simple to achieve with nixpkgs, since we rely on nginx for coexistence of different services on a single host, because it is the most popular HTTP server right now.

That being said, NixOS offers the flexibility to bypass our nginx configuration and configure your own to bypass the constraints we have in nixpkgs.
