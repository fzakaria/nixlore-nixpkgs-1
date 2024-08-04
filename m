From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 04 Aug 2024 01:40:53 +0000
Message-ID: <330589.c2267235889@nixpkgs.nixlore.dev>
In-Reply-To: <330589@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2267235889
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't feel comfortable taking on the complexity of `extendDerivation` & friends vendored into Emacs lib.

I just pushed a new [commit] to stop vendoring https://github.com/NixOS/nixpkgs/pull/234651.  Its commit message is as follows:

> Previously, we vendor PR #234651 because we want to keep the old
behavior of filtering out packageRequires from the arguments we pass
to the underling stdenv.mkDerivation.  Doing so raises the concern
about the complexity of PR #234651.
>
> Considering that passing packageRequires to stdenv.mkDerivation also
works well, we stop filtering it out and stop vendoring PR #234651.
>
> Now, this PR only uses the existing interface of stdenv.mkDerivation.
Even though the name of the build helper is still extendMkDerivation',
it is nothing new and has been used in Nixpkgs, such as
php.buildComposerProject[1].

[1]: https://github.com/NixOS/nixpkgs/blob/f3834de3782b82bfc666abf664f946d0e7d1f116/pkgs/build-support/php/builders/v1/build-composer-project.nix#L108


@adisbladis I would like to know if this commit resolves your concern about complexity. 

Unfortunately, since we pass `packageRequires` to `stdenv.mkDerivation` now, `packageRequires` is added to derivations of almost all elisp packages.  So this PR has to target the staging branch.

[commit]: https://github.com/NixOS/nixpkgs/pull/330589/commits/ea637c0c6406ccd14d52b77aa505647cb3b4ae46
