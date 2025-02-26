From: "z0w13" <z0w13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmuxPlugins.catppuccin: resulting derivation is older version than version specified in nixpkgs-unstable
Date: Wed, 26 Feb 2025 15:24:55 +0000
Message-ID: <385119.c2685400977@nixpkgs.nixlore.dev>
In-Reply-To: <385119@nixpkgs.nixlore.dev>
References: <385119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385119#issuecomment-2685400977
X-GitHub-Login: z0w13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming that the binary cache does the caching based on the hash, so as a result systems never tried to rebuild the package if they have a binary cache enabled, which is my main theory considering:

> Running the repro on my system with nix build --option substitute false .#catppuccin dus give me a hash mismatch so I assume one of my substituters is caching it incorrectly somehow?

So with the `hash` not being updated last time, even though the `rev` did, it never got rebuilt for the cache
