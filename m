From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] KiCad: enable caching 3D models on hydra; assorted cleanup
Date: Sat, 24 Feb 2024 13:17:34 +0000
Message-ID: <290338.c1962362146@nixpkgs.nixlore.dev>
In-Reply-To: <290338@nixpkgs.nixlore.dev>
References: <290338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290338#issuecomment-1962362146
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've split some of this up into separate branches
i think the priority atm is getting the updates in
the `fetchZip` change is fairly easily to use after all the other things here
the `nix-prefetch` change turns out to interfere with bootstrapping the `versions.nix`, but it doesn't really need to be bootstrapped
(i've got one with `hash` locally, don't recall how i actually managed to generate that, but it can be manually written if needed)
(issue there is that `nix-prefetch` invokes `kicad.base.src` which tries to load its `hash` from `versions.nix` which doesn't exist, shouldn't be necessary as `nix-prefetch` blanks `hash` in its usage anyway...)
