From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: change position acmeLocation in nginx configuration
Date: Sun, 31 Dec 2023 20:49:49 +0000
Message-ID: <276260.c1873035504@nixpkgs.nixlore.dev>
In-Reply-To: <276260@nixpkgs.nixlore.dev>
References: <276260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276260#issuecomment-1873035504
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @m1cr0man this is correct nginx configuration in acme test?
> 
> ```
> ...
>   server {
>     listen 0.0.0.0:443 http2 ssl ;
>     listen [::0]:443 http2 ssl ;
>     server_name nginx-http-alias.example.test ;
>     # Rule for legitimate ACME Challenge requests (like /.well-known/acme-challenge/xxxxxxxxx)
>     # We use ^~ here, so that we don't check any regexes (which could
>     # otherwise easily override this intended match accidentally).
>     location ^~ /.well-known/acme-challenge/ {
>       root /var/lib/acme/acme-challenge;
>       auth_basic off;
>     }
>     ssl_certificate /var/lib/acme/nginx-http.example.test/fullchain.pem;
>     ssl_certificate_key /var/lib/acme/nginx-http.example.test/key.pem;
>     ssl_trusted_certificate /var/lib/acme/nginx-http.example.test/chain.pem;
>     location / {
>       root /nix/store/8clmjfsa4pvj62a23b8hgma6x32mk808-docroot;
>     }
>   }
> ...
> ```
> 
> The host `nginx-http-alias.example.test` uses a certificate from the host `nginx-http.example.test`.

Yeah this is correct - it is testing that Subject Alternative Names work for vhosts using the enableACME option. See [here](https://github.com/NixOS/nixpkgs/blob/b41904b92367780fb16813696a6459fad58aa342/nixos/tests/acme.nix#L81)
