From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mobilizon: update nginx config, mobilizon: fix media proxy
Date: Fri, 24 Jan 2025 12:16:55 +0000
Message-ID: <374273.c2612390808@nixpkgs.nixlore.dev>
In-Reply-To: <374273@nixpkgs.nixlore.dev>
References: <374273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374273#issuecomment-2612390808
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've been running this on rheinneckar.events for a few days now and have discovered two issues:

1. The upstream nginx config does not work to proxy websockets, I have fixed this in this PR by adding `proxyWebsockets = true;` to the `/` location
2. Upstream has a HTTP/1.1 protocol violation in their media proxy, which sets `Content-Length` for chunked responses. This is [not allowed](https://serverfault.com/a/542536) and rejected by recent nginx versions (1.24+). This is also fixed in this PR as a patch that I will eventually try to get into upstream Mobilizon.
