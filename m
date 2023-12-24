From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: filter more options when listening has quic
Date: Sun, 24 Dec 2023 02:19:51 +0000
Message-ID: <270270.c1868415828@nixpkgs.nixlore.dev>
In-Reply-To: <270270@nixpkgs.nixlore.dev>
References: <270270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270270#issuecomment-1868415828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those options are filtered out. If you take a look in the nginx config, you should end up just with quic.

```
nix-repl> inCompatibleParameters = [ "accept_filter" "backlog" "deferred" "fastopen" "http2" "proxy_protocol" "so_keepalive" "ssl" ]
nix-repl> isCompatibleParameter = param: !(lib.any (p: lib.hasPrefix p param) inCompatibleParameters)
lib.filter isCompatibleParameter [ "deferred" "quic" "ssl" ]
[ "quic" ]
```
