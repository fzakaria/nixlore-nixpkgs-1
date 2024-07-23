From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove .envrc
Date: Tue, 23 Jul 2024 22:00:32 +0000
Message-ID: <325793.c2246387289@nixpkgs.nixlore.dev>
In-Reply-To: <325793@nixpkgs.nixlore.dev>
References: <325793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325793#issuecomment-2246387289
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd argue that this is only an issue with direnv-nix, because direnv generally checks the file for modifications and asks you for re-approval. Only when sourcing stuff from elsewhere (as is done in direnv-nix by default) causes the attack vector you describe.
>
> Since I already advocated for upstream fixes to problems earlier, the mitigation would be to allow to track external files as part of the direnv source for modifications. As prior art, we already have the `watch_file` builtin which at least reloads the shell on modification, we'd need something similar but with the approval baked in. This would still require upholding the invariant that no source code outside of these files gets sources, but which sounds like an acceptable tradeoff to me.

Yes. However I don’t think it would be feasible to prompt people for reapproval every time any file involved in the building of a Haskell project like `nixfmt-rfc-style` changes, regardless.

I lean more and more towards going with this PR and only shipping an `.envrc.recommended` after learning about situations like @toonn’s. However, even in that case, my security concerns in https://github.com/NixOS/nixpkgs/pull/325793#issuecomment-2227492940 apply to anyone who takes that recommendation. Therefore, regardless of the outcome of this PR, I strongly recommend doing the following:

1. Ship a `nixpkgs-dev-shell` package in Nixpkgs with the shell environment currently in `shell.nix`; backport it to 24.05 and keep it (and `nixfmt-rfc-style`) in sync across release branches.

2. Remove `shell.nix` so that people aren’t tempted to run it from a potentially‐malicious branch. Don’t export it in `flake.nix`’s `devShells` for the same reason. Document `nix-shell '<nixpkgs>' -A nixpkgs-dev-shell` instead. (Perhaps it could even install a convenience binary to start the shell, so that people can put it in their `environment.systemPackages` if they want.)

3. Make `.envrc{,.recommended}` do `use flake nixpkgs#nixpkgs-dev-shell` / `use nix '<nixpkgs>' -A nixpkgs-dev-shell`. This will use the system Nixpkgs, which is implicitly trusted, and avoid any risk from having a malicious branch checked out. As a bonus, it’ll still be possible to use the development environment even when working on `staging` branches that rebuild the world and would make direnv terribly annoying at present.
