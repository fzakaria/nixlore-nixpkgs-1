From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Wed, 02 Apr 2025 22:55:36 +0000
Message-ID: <327982.c2773910065@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2773910065
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sorixelle Awesome work! This looks much more likely to be upstreamable compared to the previous iterations.

> I think we need to make it not reliant on surfer the cli and more reliant for repoduciabilty issues nix which means applying patches to source which is located `src/**/*.patch` since surfer is impure which means it could cause issues in the future.

It's been a long while since I looked at Surfer, but looking at Ruby's derivation, I find it unlikely that Surfer would apply patches in such a way where the source drv is unreproducible. (Then there's the question of if Zen added any build time impurities, but we've patched the stock Firefox ones out with `buildMozillaMach`, so the likelihood of there being many Zen-specific ones is low.)
