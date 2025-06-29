From: "TheCataliasTNT2k" <TheCataliasTNT2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow Nginx w/ ACME certs & only proxyprotocol listeners
Date: Sun, 29 Jun 2025 09:06:18 +0000
Message-ID: <414331.c3016440253@nixpkgs.nixlore.dev>
In-Reply-To: <414331@nixpkgs.nixlore.dev>
References: <414331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414331#issuecomment-3016440253
X-GitHub-Login: TheCataliasTNT2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem:
I have a setup, which requires, that all listeners use proxy_protocol.

My setup is:

```
nginx stream port 443 -> | nginx port 8443 (reverse proxy)
                         | openvpn tcp port 1194
```

Without the use of proxy_protocol, the second nginx does not get the real ip of the client, which is a problem for some services downstream.

I don't know, if this would break the http challenge of acme, because the first nginx provides the proxy frame for the second one.

But in my case, that does not even matter, because I use the DNS challenge anyways. I could block 80 and 443 in my firewall entirely (incoming), acme would still work.

So it would be great, if there would be a way to "override" the assert block.
