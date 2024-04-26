From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: fix nginx config generation
Date: Fri, 26 Apr 2024 10:20:49 +0000
Message-ID: <284562.c2079104081@nixpkgs.nixlore.dev>
In-Reply-To: <284562@nixpkgs.nixlore.dev>
References: <284562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284562#issuecomment-2079104081
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think this makes the `recommendedProxySettings` directive ineffective, and then we don't proxy headers like `X-Forwarded-For` or `Host`, which breaks the HTTP signatures (and so most incoming federation actions get rejected).

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/default.nix#L453
```nix
${optionalString (config.proxyPass != null && config.recommendedProxySettings) "include ${recommendedProxyConfig};"}
```

recommendedProxySettings only takes effect if proxyPass is non-null. and recommendedProxyConfig i think is an internal variable not exposed anywhere. maybe we should manually invoke `proxy_set_header Host $host;` et al, or rework the path matching so that we can use stock `proxyPass` again.
