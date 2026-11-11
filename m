From: "kevinboulain" <kevinboulain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.zig-mode: replace program
Date: Wed, 11 Nov 2026 09:25:40 +0000
Message-ID: <343470.c6792135958@nixpkgs.nixlore.dev>
In-Reply-To: <343470@nixpkgs.nixlore.dev>
References: <343470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343470#issuecomment-6792135958
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So yes, while the closure size of this emacs package gets gigantic, the actual disk usage would not change at all. I can accept that with Zig being a 0.x project and constantly introducing breaking changes people cannot always be on the latest version. But in general when you do any work in a programming language the pkgs.<compile> would be available and this MR just preconfigures that for you.

It's not always true, for example `pkgs.zig` wasn't immediately set to `pkgs.zig_0_17` in #569523 (so the the Zig referenced in `zig-mode` would have stayed on 0.16 for a while). We might say it's a peculiarity of an unstable compiler but the mismatch can happen for any development environment: I'd say Emacs is more likely installed system/user-wide and development dependencies project-wide (which can either lag behind or be on the bleeding edge as the project requires).

> Just be aware that if you run nix-shell in M-x comint for example

Sadly that's where a generalization can't be made: some people prefer a single long running instance so per-project settings might need more user configuration (like Emacs having to integrate with direnv) but in my particular case, `shell.nix` was meant as a `flake.nix` or `shell.nix` that I enter manually or via direnv, per project (and in the case of Zig, I've had local patches) and I start Emacs from there.
