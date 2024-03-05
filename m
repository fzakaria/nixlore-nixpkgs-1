From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic `finalAttrs` pattern migration
Date: Tue, 05 Mar 2024 15:11:10 +0000
Message-ID: <293452.c1978996624@nixpkgs.nixlore.dev>
In-Reply-To: <293452@nixpkgs.nixlore.dev>
References: <293452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1978996624
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussed this in the Architecture Team meeting:
- @roberth: Not sure if it's worth doing the tree-wide change, there's likely going to be a better replacement
  - The finalAttrs pattern does fix problems, but not always very useful, might be better on a case-by-case
  - There is some push to use the pattern throughout.
  - Ideally it should also work for language-specific builders, see https://github.com/NixOS/nixpkgs/pull/234651
    - Easy to make a mistake, needs good testing
- @infinisil: Tending towards doing the mass replacement
- @roberth: Also fine with doing it if it can be pulled off without problems
- @roberth: Potential problem with `rev` being set to `finalAttrs.version`: Overriding it reuses the previous source, no error
  - @fgaz: There was a discussion about this [on Matrix](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$MouDPyoYFZQrsWpE_UtqVp8TOBCsko_ibmyHMMM8bTE?via=nixos.org&via=matrix.org&via=nixos.dev)
  - @infinisil: This seems worse than the problems `finalAttrs` fixed
  - @roberth: Original motivation was the passthru tests
  - @infinisil: How about improving the docs to better mention that `src` needs to be overridden
  - @roberth: Could have a more convenient function for overriding the source, something like
    ```nix
    pkgs.hello.overrideAttrs (pkgs.changeSrc {
      # ...
      tag = "v1.2"; # potentially automatically strip v prefix
      hash = "...";
    })
    ```
    
    `pkgs.haskell.lib` has something like that

  - Or maybe the other way around: Deriving the package version from the fetcher.
    
    Fetchers could have a standardised attribute to pass thru the rev/tag version, so the package can reuse.
    
    Change `stdenv.mkDerivation` to use `src.version` as a default.
    
  - @fgaz: Could look into that

> Should I perform the migration in steps or all at once?

- To avoid merge conflicts, doing it in batches only helps when the batches are for packages that don't have open PRs
- Probably doesn't cause too many merge conflict anyways
- Suggestion: Do a smaller batch first (e.g. only ones in `pkgs/by-name`), and then the whole tree if there's no problems

> One big commit or one commit per package?

- @infinisil: One big commit
- Trivial to revert manually

> Do we review all changes or only a sample?

- @infinisil: Review the tooling

> @infinisil you are working on the by-name migration (RFC 140 migration plan #258650). Do you think this could interfere? Should I wait until your migration is complete?

- @infinisil: With automated tooling, it can just be re-run to "resolve" the merge conflicts, so there's no problem doing multiple tree-wide changes
