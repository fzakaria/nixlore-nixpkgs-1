From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: add Guix home support
Date: Wed, 20 Dec 2023 13:54:46 +0000
Message-ID: <274192.c1864516383@nixpkgs.nixlore.dev>
In-Reply-To: <274192@nixpkgs.nixlore.dev>
References: <274192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274192#issuecomment-1864516383
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn’t `guix home reconfigure` create `.guix-home` itself? Why do it again here?

It's to make sure profiles are set up correctly which is a bonus for NixOS systems with ephemeral home/root filesystem.
 
> Will this affect users who don’t use Guix Home? It’s optional, and it seems like the current implementation will fail to create a symlink if the user has never run `guix home`, but I’m not sure

It shouldn't affect non-Guix Home users. All of the profiles here are created (in `/var/guix/profiles/per-user/$USER`) from running certain Guix scripts (such as `$HOME/.guix-profile` from `guix package --install/--remove`, `$XDG_CONFIG_HOME/guix/current` from `guix pull`). The activation script only links them. When you haven't run `guix package --install/--remove` once, there shouldn't be `.guix-profile` in your current boot and in the next. Same situation with `guix home reconfigure`.
