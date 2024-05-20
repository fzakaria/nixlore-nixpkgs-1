From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freshrss does not create systemd service
Date: Mon, 20 May 2024 21:57:20 +0000
Message-ID: <313180.c2121281014@nixpkgs.nixlore.dev>
In-Reply-To: <313180@nixpkgs.nixlore.dev>
References: <313180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313180#issuecomment-2121281014
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Freshrss doesn't run as a `freshrss.service` systemd service. It runs under php-fpm.  
The associated systemd service is `phpfpm-freshrss.service`.  
This is then exposed via nginx.  
I believe the default nginx configuration will expose freshrss on port 80, so http://localhost may work for your current configuration.

The [default virtualHost](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/web-apps/freshrss.nix#L179) used by nginx for freshrss is `freshrss`. My guess is you'll need to configure it.

If you want to access freshrss via "http://localhost:8080" you could use a config like:
```nix
services.freshrss = {
  enable = true;
  baseUrl = "http://localhost:8080";
};
services.nginx.virtualHosts.freshrss.listen = [ {addr = "127.0.0.1"; port = 8080;} ];
services.nginx.virtualHosts.freshrss.serverName = "localhost";
```
