From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: init at 5.0.9
Date: Fri, 20 Sep 2024 02:37:17 +0000
Message-ID: <340706.c2362592002@nixpkgs.nixlore.dev>
In-Reply-To: <340706@nixpkgs.nixlore.dev>
References: <340706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340706#issuecomment-2362592002
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@poperigby That's super weird. It's hard to diagnose if it's not reproducible.

I did a quick dive into pnpm.fetchDeps, though. It turns out that it uses [proxy environment variables](https://github.com/NixOS/nixpkgs/blob/e88358265511d3a73b30dc6e4c15579844b35280/pkgs/development/tools/pnpm/fetch-deps/default.nix#L49C9-L49C16) and [several native dependencies](https://github.com/NixOS/nixpkgs/blob/e88358265511d3a73b30dc6e4c15579844b35280/pkgs/development/tools/pnpm/fetch-deps/default.nix#L41-L47) when calculating the hash. Are you using proxies or have an overlay on these packages? That's my best guess.
