From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't copy nginx/httpd vhost options to service modules using nginx
Date: Tue, 21 May 2024 15:02:21 +0000
Message-ID: <313412.c2122841438@nixpkgs.nixlore.dev>
In-Reply-To: <313412@nixpkgs.nixlore.dev>
References: <313412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313412#issuecomment-2122841438
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with this proposal. The current approach of exposing numerous options under services.X.nginx can indeed be confusing, especially for new users. I have experienced this confusion myself when searching for options while discovering NixOS.

However, we would need strict rules to get a clear documentation. Otherwise, we could end up with users writing a hardcoded `virtualHosts`:
```nix
services.nextcloud.enable = true;
services.nginx.virtualHosts.nextcloud = {}; // ...
```
This would obviously break if upstream changed the name of the virtual host.

---

On a broader scale, this pattern can be found very often within nixpkgs. Be it with nginx, redis, postgres... Each module can enable them and wrap their options or not.

Modules have no strict rules about what they can do or not. Why do some of them enable nginx/postgres/... for the user, whereas others require the user to enable these services themself? Usually, this comes down to the module requiring a specific config, but this is not always the case.

Ultimately, I'm wondering if we should require (through automation?) the documentation of each module to mention the other modules it configures. Something like 
> The `nextcloud` module configures `nginx` and `redis`. To modify default settings, use `services.nginx.virtualHosts.${config.services.nextcloud.hostName}` and `services.redis.servers.${config.services.nextcloud.hostName}`.

---

PS: out of curiosity @Ma27, any reason for pinging me, or did you just pick a random maintainer?
