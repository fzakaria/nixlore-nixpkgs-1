From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: fix cross-compilation
Date: Sat, 28 Jun 2025 11:52:59 +0000
Message-ID: <419322.c3015205402@nixpkgs.nixlore.dev>
In-Reply-To: <419322@nixpkgs.nixlore.dev>
References: <419322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419322#issuecomment-3015205402
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, turn out that Nix automatically sets env variables for all binutils binaries, so there is no need to manually set them.

> when the buildPlatform can natively execute the hostPlatform then the "emulator" just `exec`'s its command. it's a fine thing to do.

Good to know, thanks!

> for this specific case, you can use `replaceVars`, like [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pulsectl/default.nix#L25)

Nice, I like that more than  `export` statements.
