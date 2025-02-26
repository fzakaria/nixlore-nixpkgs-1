From: "patcher-ms" <patcher-ms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: move Connection header to have it for http and location blocks
Date: Wed, 26 Feb 2025 23:09:57 +0000
Message-ID: <385322.c2686413733@nixpkgs.nixlore.dev>
In-Reply-To: <385322@nixpkgs.nixlore.dev>
References: <385322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385322#issuecomment-2686413733
X-GitHub-Login: patcher-ms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for picking this up @SuperSandro2000. I was looking into this as well and I had not created the PR yet because I was trying to figure out how this interacts with `proxyWebsockets`.

[When that's enabled](https://github.com/NixOS/nixpkgs/blob/821d827e286ead8eb57b81a0a3157d60ffbd8610/nixos/modules/services/web-servers/nginx/default.nix#L457) it adds (among the other) these two directives:
```
proxy_set_header Upgrade $http_upgrade;
proxy_set_header Connection $connection_upgrade;
```
the latter is clashing with the change in this PR. `recommendedProxyConfig` is added [after the websocket configuration](https://github.com/NixOS/nixpkgs/blob/821d827e286ead8eb57b81a0a3157d60ffbd8610/nixos/modules/services/web-servers/nginx/default.nix#L457) so effectively we're going to have something along the lines of:
```
[ CUT ]
proxy_set_header Upgrade $http_upgrade;
proxy_set_header Connection $connection_upgrade;
[ ... ]
proxy_set_header Connection "";
```

I haven't had a chance to try this out but I am worried it might cause issues.
