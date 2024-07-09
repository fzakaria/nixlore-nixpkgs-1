From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feedback wanted: Enable git by default
Date: Tue, 09 Jul 2024 21:43:45 +0000
Message-ID: <325924.c2218781123@nixpkgs.nixlore.dev>
In-Reply-To: <325924@nixpkgs.nixlore.dev>
References: <325924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325924#issuecomment-2218781123
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It increases the default closure size about 300+MB

Is git really 300+M? Yikes! How much of that is documentation? I guess I could also change the default git package to `gitMinimal`.

EDIT: `gitMinimal` is `49M` on my system. That's more than I expected, but nonetheless 6x smaller.

> Whats your motivation? Why not having a profile in your config to enable it by default for your systems?

When using flakes to manage systems, `git` is required, as `nixos-rebuld --flake` and other flake stuff ignores files not tracked in `git`. Since NixOS seems to be trending towards a more flake-centric model, it makes sense to include this de-facto dependency by default.

> (From https://github.com/NixOS/nixpkgs/pull/325925#issuecomment-2218762603) Is this maybe about flakes requiring git? Than we could make this depended on settings.experimental containing flakes instead.

We could, but what happens when they stop being an experimental feature?
