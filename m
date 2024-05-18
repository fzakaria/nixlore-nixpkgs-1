From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgsStatic.perl): Patch Perl to avoid duplicate symbols with musl
Date: Sat, 18 May 2024 16:04:40 +0000
Message-ID: <299623.c2118867500@nixpkgs.nixlore.dev>
In-Reply-To: <299623@nixpkgs.nixlore.dev>
References: <299623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299623#issuecomment-2118867500
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That command does segfault on my machine, but ~~if I launch a shell `nix shell -ivL github:NixOS/nixpkgs/63d7ba59d7d67d07b60729c2fb3b2f6653ebc345#pkgsStatic.perl` then it's fine~~ nevermind that's from `/run/current-system`. To eliminate variables (literally): `env -i /nix/store/41nylr1jx656aki1xhw5x44fp4c36l8s-perl-static-x86_64-unknown-linux-musl-5.38.2/bin/perl -V` segfaults, `env -i .../perl -v` does not. It seems to function as an interpreter though.
