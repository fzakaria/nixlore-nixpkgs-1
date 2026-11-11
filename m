From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.zig-mode: replace program
Date: Wed, 11 Nov 2026 00:01:26 +0000
Message-ID: <343470.c6782745771@nixpkgs.nixlore.dev>
In-Reply-To: <343470@nixpkgs.nixlore.dev>
References: <343470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343470#issuecomment-6782745771
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intention for introducing this was the expectation that if you do any kind of Zig development were you would need zig-mode, then you would have the Zig compiler also available in your store. So yes, while the closure size of this emacs package gets gigantic, the actual disk usage would not change at all.

I can accept that with Zig being a `0.x` project and constantly introducing breaking changes people cannot always be on the latest version. But in general when you do any work in a programming language the `pkgs.<compile>` would be available and this MR just preconfigures that for you.

> in the case of Nix, be better left to something like shell.nix.

Just be aware that if you run `nix-shell` in `M-x comint` for example, that the zig-mode will not pick this version up, so without configuring zig-mode or installing the compiler on the PATH this package will be broken.

But I dont cling to this, we can remove it.
