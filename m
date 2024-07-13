From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kryptor: init at 4.1.0
Date: Sat, 13 Jul 2024 03:05:30 +0000
Message-ID: <326334.c2226735865@nixpkgs.nixlore.dev>
In-Reply-To: <326334@nixpkgs.nixlore.dev>
References: <326334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326334#issuecomment-2226735865
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > should I use the selfcontained build?
> 
> I don't think we generally want self-contained builds in nixpkgs, since we can handle the runtime dependency using nix. There may be other pros and cons though.

The only benefit for self-contained builds is if you're using nix for CI/CD and want to redistribute your binary as self-contained, but in nixpkgs having self-contained builds actually works against us since we'll end with two copies of the *exact same* runtime in the nix store for no reason.

About using this as a nuget package, I think most people will use the `fetch-deps` script which currently doesn't check for the package being in nixpkgs, so I don't see much of a point to it.
