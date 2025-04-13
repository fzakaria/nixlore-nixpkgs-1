From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: defaults are mostly ignored
Date: Sun, 13 Apr 2025 00:05:21 +0000
Message-ID: <396949.c2799226729@nixpkgs.nixlore.dev>
In-Reply-To: <396949@nixpkgs.nixlore.dev>
References: <396949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396949#issuecomment-2799226729
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising this and the example case. What you've done should work and it is how I configured acme DNS on my own setup, however I think I know what is wrong with your actual configuration.

I wasn't able to reproduce this problem with either your sample case or my own variations of it. I tried on nixpkgs f9ebe33a928b5d529c895202263a5ce46bdf12f7 (aka nixos-24.11), f675531bc7e6657c10a18b565cfebd8aa9e24c14 and 73cf49b8ad837ade2de76f87eb53fc85ed5d4680

There is some [logic in the nginx module](https://github.com/nixos/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/default.nix#L1637) (and httpd actually) which, for certs configured through the `enableACME` option of a virtual host, will nudge them to use the vhost's [`acmeRoot`](https://search.xn--nschtos-n2a.de/?query=services.nginx.virtualHosts.%3Cname%3E.acmeRoot&option_scope=11&option=services.nginx.virtualHosts.%3Cname%3E.acmeRoot&scope=NixOS) instead. If you want one of these certs to use the acme defaults, then you must set `acmeRoot` to null as mentioned in its description.


Can you try setting [`acmeRoot`](https://search.xn--nschtos-n2a.de/?query=services.nginx.virtualHosts.%3Cname%3E.acmeRoot&option_scope=11&option=services.nginx.virtualHosts.%3Cname%3E.acmeRoot&scope=NixOS) to null wherever you have [`enableACME = true;`](https://search.xn--nschtos-n2a.de/?query=services.nginx.virtualHosts.%3Cname%3E.enableACME&option_scope=11&option=services.nginx.virtualHosts.%3Cname%3E.acmeRoot&scope=NixOS)? If this isn't the problem then I might need to see more snippets of your config, in particular the rest of your nginx configuration.

(Edit: Reword as acmeRoot is non-null by default)
