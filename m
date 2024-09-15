From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.9 -> 0.3.10
Date: Sun, 15 Sep 2024 17:40:45 +0000
Message-ID: <326867.c2351694386@nixpkgs.nixlore.dev>
In-Reply-To: <326867@nixpkgs.nixlore.dev>
References: <326867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326867#issuecomment-2351694386
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've narrowed down the issue to this cuda lib derivation missing from the final configuration.

https://github.com/NixOS/nixpkgs/blob/345c263f2f53a3710abe117f28a5cb86d0ba4059/pkgs/by-name/ol/ollama/package.nix#L122

I don't build ollama-cuda on the host I run ollama on, so it must be missing from the final ollama derivation. It's also an incus (lxc) container with the GPU passed in, but I suspect that the build location is the problem here. If this is the case, then I would expect others may experience this if/when they GC.
