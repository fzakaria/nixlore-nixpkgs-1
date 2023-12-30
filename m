From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: change position acmeLocation in nginx configuration
Date: Sat, 30 Dec 2023 18:48:26 +0000
Message-ID: <276260.c1872582766@nixpkgs.nixlore.dev>
In-Reply-To: <276260@nixpkgs.nixlore.dev>
References: <276260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276260#issuecomment-1872582766
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man this is correct nginx configuration in acme test?
```
...
  server {
    listen 0.0.0.0:443 http2 ssl ;
    listen [::0]:443 http2 ssl ;
    server_name nginx-http-alias.example.test ;
    # Rule for legitimate ACME Challenge requests (like /.well-known/acme-challenge/xxxxxxxxx)
    # We use ^~ here, so that we don't check any regexes (which could
    # otherwise easily override this intended match accidentally).
    location ^~ /.well-known/acme-challenge/ {
      root /var/lib/acme/acme-challenge;
      auth_basic off;
    }
    ssl_certificate /var/lib/acme/nginx-http.example.test/fullchain.pem;
    ssl_certificate_key /var/lib/acme/nginx-http.example.test/key.pem;
    ssl_trusted_certificate /var/lib/acme/nginx-http.example.test/chain.pem;
    location / {
      root /nix/store/8clmjfsa4pvj62a23b8hgma6x32mk808-docroot;
    }
  }
...
```
The host `nginx-http-alias.example.test` uses a certificate from the host `nginx-http.example.test`.
