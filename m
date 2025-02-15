From: "ghthor" <ghthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tabbyml/tabby: cannot build with CUDA enabled
Date: Sat, 15 Feb 2025 18:38:02 +0000
Message-ID: <380441.c2661039975@nixpkgs.nixlore.dev>
In-Reply-To: <380441@nixpkgs.nixlore.dev>
References: <380441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380441#issuecomment-2661039975
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason we can't use the default llama-cpp package and need to create an overidden version of llama-cpp is that tabby itself makes no assertion (or at least versions back) which acceleration is used by llama-cpp. Thus if you had multiple types available (as I do) there is no way to force a specific acceleration used, other then building a llama-cpp that only has that type of acceleration enabled.

I haven't upgraded my system, but looking at the PRs that have been merged to the tabby package, I assume I'll find some bugs when I try to use the new package on my system with it's assortment of different GPUs.

I think that at some point the package stopped even using the overriden llamacpp package, based on these lines it is just getting a symlink to the regular llama-cpp package, so I know that I'll need to fix that on my system otherwise llama-cpp will pick random GPUs instead of the CUDA card.

https://github.com/qxrein/nixpkgs/blob/0080181fc63c5eab6767fbca18a41390620325da/pkgs/by-name/ta/tabby/package.nix#L167
