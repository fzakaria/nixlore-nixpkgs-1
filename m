From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: do not resolve Flake
Date: Mon, 07 Jul 2025 16:27:41 +0000
Message-ID: <422971.c3045829918@nixpkgs.nixlore.dev>
In-Reply-To: <422971@nixpkgs.nixlore.dev>
References: <422971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422971#issuecomment-3045829918
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this is making a bad idea worse but what about `.resolvedUrl` from `nix flake metadata --json`?

I am not sure how much people actually care about having `nixos-rebuild repl` and `nixos-rebuild switch` to have the same behavior (that AFAIK is the only reason we resolve Flake). `nixos-rebuild` used to call `nix flake metadata --json` (see https://github.com/NixOS/nixpkgs/pull/153515), but since this was problematic it was removed and nobody seemed to care.

So IMO, I prefer for us to restore the previous behavior for now. This is by far the part of the `nixos-rebuild` that generated most bug reports. If there is a clear necessity for restoring the resolve Flake functionality we can restore later.
