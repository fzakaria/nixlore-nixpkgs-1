From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Generate documentation for language specific libraries in nixpkgs manual
Date: Wed, 09 Jun 2021 14:18:01 +0000
Message-ID: <126375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126375
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some ecosystems in nixpkgs have their own specific library with a set of helper functions. Ones that I know of are `coqPackages` and `haskellPackages`. It would be nice if we could have their documentation generated and added to the nixpkgs manual as well.

As far as I can see it the following items would be required to make this possible:

* [ ] Patch `nixdoc` to allow specifying the prefix in an alternative way: Instead of `lib.${category}`, we'd need to be able to specify `haskell.lib` or `coqPackages.lib`
* [ ] Allow alternative lib source locations in `doc/doc-support/lib-function-docs.nix`
* [ ] Make `doc/doc-support/lib-function-locations.nix` understand the alternative locations
* [ ] Decide where to include the documentation — *in* the language specific section would be nice, but this does not seem to be possible easily since our markdown based setup for those sections doesn't allow inclusions of sub sections (?!). Alternatively we can use the default lib section where `lib.*` is documented currently.

cc @tazjin (nixdoc) @ryantm (mmdoc) @NixOS/haskell @CohenCyril (Coq extra-lib)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126375
