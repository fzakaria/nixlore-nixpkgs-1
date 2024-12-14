From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: GC race condition with --build-host
Date: Sat, 14 Dec 2024 18:09:38 +0000
Message-ID: <365225.c2543232142@nixpkgs.nixlore.dev>
In-Reply-To: <365225@nixpkgs.nixlore.dev>
References: <365225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365225#issuecomment-2543232142
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only a problem for non-Flakes, in Flakes we use `nix build ` that doesn't trigger this warning.

> The underlying problem is a race condition: the GC could delete the drv and the realization before you copy/activate them.

The solution here would be to create a `TMPDIR` in the remote host and use `--add-root` to create a temporary root that should be deleted once the `nixos-rebuild` finishes. The reason I didn't do this is because this is slightly tricker than it looks, since we are talking in the remote host we can't use e.g.: Python's `TemporaryDirectory`.
