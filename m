From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Fri, 23 Aug 2024 18:17:58 +0000
Message-ID: <263295.c2307585946@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#issuecomment-2307585946
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backwards compatibility is important but I don't want this to become another `fgrep/egrep` that is deprecated yet never removed.

is perl of all thing an integral part of nixos?
And if there is no dependency on rsync or strace by Nix or NixOS then they shouldn't be included by default, if someone really wants to use rsync or strace or even perl then they will include it in the nix config, that's the point of using NixOS, having a reproducible and tailored to your needs system, isn't it?

I don't think such minor breaking changes are bad because they are VERY TRIVIAL to fix(literally move 3 lines of code) unlike some other changes that make you reimplement what you already did again but in a completely different way that you have to learn.
And if the config just simply won't build because the option is gone then this:
> You'd be responsible for others' data loss because their backup script stopped working, as rsync disappeared.

won't happen.
