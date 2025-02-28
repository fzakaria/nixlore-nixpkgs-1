From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Fri, 28 Feb 2025 07:22:11 +0000
Message-ID: <340136.c2689919889@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-2689919889
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it seems like the strategy is to disable Nginx in order to serve the response via the lego server, with that server taking over port 443. I think this can be avoided in proxy servers like Nginx by recognizing the `acme-tls` ALPN protocol and conditionally proxying the request to the lego server on a different port -- no need to disable nginx (just restart after the cert is changed). I don't have the exact config, but something like this could potentially work:

```nginx
stream {
  map $ssl_preread_alpn_protocols $backend {
    ~\bacme-tls/1\b acme-alpn-01;
    default https-server;
  }

  # ...
  # Just need to `proxy_pass localhost:port` if $backend is acme-alpn-01,
  # otherwise serve HTTPS like normal.
}
```
