From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghidra: Exec parameter in .desktop entry
Date: Mon, 23 Jun 2025 14:40:39 +0000
Message-ID: <419265.c2996765248@nixpkgs.nixlore.dev>
In-Reply-To: <419265@nixpkgs.nixlore.dev>
References: <419265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419265#issuecomment-2996765248
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the desktop is created [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/ghidra/build.nix#L100) and indeed it sets exec to just "ghidra". However, looking at all the other uses of `makeDesktopItem`, I found the vast majority of users worked similar to us, with only a very small number setting the full path. So it's unclear to me whether switching to a full path is preferable - having guidance from the nixpkgs maintainers would be nice.

I can look into making this a full path, there's a nice example [here](https://github.com/NixOS/nixpkgs/blob/4ebefdeb70104a25e66cdbee4df44164208c2c71/pkgs/games/scummvm/games.nix#L5)
