From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: GC race condition with --build-host
Date: Sat, 14 Dec 2024 18:39:54 +0000
Message-ID: <365225.c2543307062@nixpkgs.nixlore.dev>
In-Reply-To: <365225@nixpkgs.nixlore.dev>
References: <365225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365225#issuecomment-2543307062
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The reason I didn't do this is because this is slightly tricker than it looks, since we are talking in the remote host we can't use e.g.: Python's `TemporaryDirectory`.
> 
> I completely agree, it is far from trivial! For the local warning, a TemporaryDirectory is still usable, right?

Yes.


> > This is only a problem for non-Flakes, in Flakes we use `nix build ` that doesn't trigger this warning.
> 
> Speaking of that, isn't there a `--no-link` missing here? I just tried `nixos-rebuild-ng build --flake whatever --build-host bob` and it created a `result` in my host home directory.
> https://github.com/NixOS/nixpkgs/blob/c27b1c401ae659d20e4ed5bd6a50d31f7872fdce/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py#L118-L129

I am replicating `nixos-rebuild` here, where it pass `--no-out` only in switch and boot.
