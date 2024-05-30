From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: 0.2.0 -> 0.2.1
Date: Thu, 30 May 2024 11:59:54 +0000
Message-ID: <315310.c2139400790@nixpkgs.nixlore.dev>
In-Reply-To: <315310@nixpkgs.nixlore.dev>
References: <315310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315310#issuecomment-2139400790
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Now would indeed be a good time for refactors. What exactly do you have in mind?
> 
> In relation to [#298926 (comment)](https://github.com/NixOS/nixpkgs/issues/298926#issuecomment-2135097739), I was thinking of making `flavor` and `accent` accessible as an override instead. Here's my current draft https://github.com/isabelroses/nixpkgs/blob/ctp-standards/pkgs/by-name/ca/catppuccin-cursors/package.nix, if you would like to see what I have in mind.

Some standardization would be nice. Thanks for working on that!

My concern with overrides is that only the default flavor and accent(s) will make it to Nixpkgs' binary cache. If users override the package, Nix will have to build it from scratch. Currently, `catppuccin-cursors` is a split package, so each flavor-accent combination has its own output and will be cached — the disadvantage is that there needs to be a dummy `out` output (a quirk with `mkDerivation`).

Personally, I'm fine with either approach since I build my configuration in CI, but if there are many catppuccin packages that are built from source and require overriding, the build times could add up for a user.
