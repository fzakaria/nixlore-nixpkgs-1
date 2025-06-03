From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Tue, 03 Jun 2025 08:47:45 +0000
Message-ID: <411530.rc2123163675@nixpkgs.nixlore.dev>
In-Reply-To: <411530.rc2121799314@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev> <411530.rc2121799314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#discussion_r2123163675
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/encrypted-dns-server.nix b/nixos/tests/encrypted-dns-server.nix
> @@ -0,0 +1,35 @@
> [...]
> +        services.encrypted-dns-server = {
> +          enable = true;
> +          settings = {
> +            state_file = "/var/lib/encrypted-dns-server/encrypted-dns.state";
> +            listen_addrs = [
> +              {
> +                local = "127.0.0.1:${toString dnscryptServicePort}";
> +                external = "127.0.0.1:${toString dnscryptServicePort}";

thats the core of the product, to have a /local/ recursive resolver (unbound, pdns, knot, ... ) and run the encrypted=dns-server as proxy to provide this local resolver as external service

the example on localhost was just thought as test-case, not for production, but maybe 0.0.0.0 is indeed a better example
