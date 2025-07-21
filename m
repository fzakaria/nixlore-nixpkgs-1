From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make update script shebangs independent of the current working directory
Date: Mon, 21 Jul 2025 11:17:22 +0000
Message-ID: <425551.c3096258334@nixpkgs.nixlore.dev>
In-Reply-To: <425551@nixpkgs.nixlore.dev>
References: <425551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425551#issuecomment-3096258334
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `-E` expression above looks like a rather complicated convention

Well, it's just a simple expression that defines a shell for the current checked-out revision of nixpkgs. Nothing complicated at all? 

> [the ossified abomination that is `-p`](https://github.com/NixOS/nix/blob/7e184bbc29d172e4c61ec21297b6fc2b342211c7/src/nix-build/nix-build.cc#L337-L345).

Wow, TIL, that's really really hacky...

Anyway, wrt that PR you made, I think the idea of a `passthru.devShell` could be applied already, just with `mkShell`. That way we could do `nix-shell -A mypkg.devShell` right? Or is that also extremely impure?
