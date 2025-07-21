From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make update script shebangs independent of the current working directory
Date: Mon, 21 Jul 2025 11:35:06 +0000
Message-ID: <425551.c3096321184@nixpkgs.nixlore.dev>
In-Reply-To: <425551@nixpkgs.nixlore.dev>
References: <425551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425551#issuecomment-3096321184
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you could do that, and/or make `updateScript` a derivation; that'd have a similar effect.
I would like to reserve `.devShell` for these new shell runner derivations though, if that's ok?
`nix-shell -A mypkg.devShell` is only as impure as the things `default.nix` does. In case of Nixpkgs that does involve things like loading homedir overlays, fwiw, as does `[~/nixpkgs]$ nix-build -A hello`.
