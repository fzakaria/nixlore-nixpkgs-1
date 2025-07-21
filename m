From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make update script shebangs independent of the current working directory
Date: Mon, 21 Jul 2025 09:35:11 +0000
Message-ID: <425551.c3095921292@nixpkgs.nixlore.dev>
In-Reply-To: <425551@nixpkgs.nixlore.dev>
References: <425551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425551#issuecomment-3095921292
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p` is really bad, and it does not support `strictDeps` or other modern Nixpkgs features.
Nixpkgs should outright reject any use of [the ossified abomination that is `-p`](https://github.com/NixOS/nix/blob/7e184bbc29d172e4c61ec21297b6fc2b342211c7/src/nix-build/nix-build.cc#L337-L345).

Nixpkgs _can_ change over time, because unlike Nix, it can be pinned, and that relaxes its compatibility requirements.

OT: `nix-shell file.nix` and `nix develop` are no better. Plug:
- https://github.com/NixOS/nixpkgs/pull/330822
