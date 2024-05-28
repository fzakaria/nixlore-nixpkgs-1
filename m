From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 16:29:09 +0000
Message-ID: <315149.c2135672501@nixpkgs.nixlore.dev>
In-Reply-To: <315149@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#issuecomment-2135672501
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ln -s "${steamFontsDir}" "$out/share/fonts"`

I don't like this.

I think the most basic consensus we can reach is that the directory structure within the software package should be consistent with the root directory structure of other FHS distributions. That is, only the `share/fonts` directory in the package should be installed to `/usr/share/fonts` in other FHS distributions, also should we build FHS environment as this.

Then, the problem is that, if there's other packages, for example, a tex font chosen to install it in `/usr/share/tex/fonts`, and Steam only read fonts from the FHS's `/usr/share/fonts`, the tex font will take no effect.

But, **it is the Steam that they choose to only search in `/usr/share/fonts`** but not others like `/usr/share/tex/fonts`, it's by design but not an issue that we should fix. Although I don't know the reason, but I don't think it's a good idea to force Steam to read fonts from where the Steam don't expect anymore. If there's any user really need to do this, they could re-pack it to make it follows the directory structure of FHS. If there's a font should be installed in `/usr/share/fonts` in other FHS distributions, but not put itself in `share/fonts` in nixpkgs' package, then we should to update the nixpkgs' package.

An obvious problem with forcing all fonts to be mounted to `/usr/share/fonts` is that since we have passed the system fonts by default, if a user turns on `fonts.enableGhostscriptFonts`, these fonts will also be forced to be mounted. What will happen is unpredictable. We already know that Steam will not respect system-level fontconfig configurations, and many users do not write their own user-level fontconfig configurations. Steam will follow rules in this case that we do not yet know. Selecting fonts also includes fonts that Steam originally did not want to select. If we think Steam should search for fonts everywhere anyway, this should be an upstream issue.
