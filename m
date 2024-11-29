From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't preserve ownership information in `defaultUnpack` hook
Date: Fri, 29 Nov 2024 11:15:49 +0000
Message-ID: <359873.c2507602803@nixpkgs.nixlore.dev>
In-Reply-To: <359873@nixpkgs.nixlore.dev>
References: <359873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359873#issuecomment-2507602803
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain your use-case for this change? Are you actually creating build sandboxes on NFS or do you need this for manually running `unpackPhase` while working on certain packages?

My entire nix store is on nfs. So whenever I run nix build and something doesn't hit the cache, defaultUnpack might be called which results in this. Usually it's due to running home-manager with overrides or extra derivations of my own
