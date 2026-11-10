From: "kevinboulain" <kevinboulain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.zig-mode: replace program
Date: Tue, 10 Nov 2026 09:57:05 +0000
Message-ID: <343470.c6764372137@nixpkgs.nixlore.dev>
In-Reply-To: <343470@nixpkgs.nixlore.dev>
References: <343470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343470#issuecomment-6764372137
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you help me understand why overriding a `defcustom` is considered good practice? I was wondering why my Emacs closure is so big and pulling `zig-mode` like this:
```nix
emacs.pkgs.withPackages (epkgs: with epkgs; [ zig-mode ])
```
Results in 1.8 GB closure for `zig-mode` only. I'd say it's a bit counterintuitive:
 - The compiler isn't stable and often introduces breakages, people might not want whatever version `pkgs.zig` is for their projects so that's wasted storage and now they need additional configuration when the mode would have picked the appropriate compiler from their path in the first place.
 - I usually expect Emacs packages to be lightweight so a configuration can be shared between machines with different purposes without having to special case (an unused mode is ~free).

**Edit**: In this particular case, it's easy enough to patch out (but I still think it's surprising so many Emacs packages are patched like this, but not the Rust modes for example):
```nix
emacs.pkgs.overrideScope (self: super: { zig-mode = self.nongnuDevelPackages.zig-mode; })).withPackages (epkgs: with epkgs; [ zig-mode ])
```
