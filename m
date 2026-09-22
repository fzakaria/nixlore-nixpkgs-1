From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Tue, 22 Sep 2026 15:20:39 +0000
Message-ID: <387072.c5779130431@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-5779130431
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we advise against <pkg>.override in a NixOS module, how should we inject the SUID/SGID wrapper to a package?

IMO, a separate package that explicitly wraps the binary of the unmodified package provided by the user using `wrapProgram` or similar rather than an extra patch applied somewhere in install or fixup. Or just use the `PATH`. Or have a `...-wrapped` package in `by-name`. There's plenty of better ways to do this (in fact, far too many and we should probably standardize on one at some point).

I'm not opposed to derivations in nixos modules _in general;_ I am however opposed to modifications of existing derivations that make assumptions about its interface, derivations that require nontrivial compute (CPU, memory, disk usage), and derivations that can fail unexpectedly in nixos modules.

> Why?

See the linked comment, although I can even come up with some more ones:

1. It makes the implicit assumption that the derivation being passed has an `.override` interface, which might not be the case (e.g. third-party / non-nixpkgs derivation). If this is a requirement then at a bare minimum it should be listed as a limitation in the relevant option.
2. It can cause latent failures where the hydra build succeeds and the derivation produced by the nixos derivation fails. Again, if this is not going to be marked as an anti-pattern, then at a minimum a nixos test should be made mandatory.
3. It can result in unexpected expensive binary cache misses. Again, nixos tests should be made mandatory if we decide to continue use of this pattern.
4. Where a nixos test is used, it can cause double the disk usage to store both variants of the derivation for the binary cache (assuming that there is at least a small difference that means they can't be hardlinked).
5. Where the override is working around a non-nixos-specific issue, non-nixos users cannot easily benefit from the fix.

I can understand why one _would_ want to use `.override` in a module. But for the reasons above and the fact that in all cases I can think of, alternatives that do not have these same limitations exist; I would suggest that this be considered an anti-pattern.
