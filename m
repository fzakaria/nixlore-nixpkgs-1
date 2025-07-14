From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Mon, 14 Jul 2025 20:38:48 +0000
Message-ID: <420575.c3070906960@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-3070906960
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk 
> My two cents: @Princemachiavelli do I understand correctly that you want this because `bombom` only reads store paths but not expressions? Because there are at least two more approaches that will achieve the original goal:

Yes, at a high level this is the issue. My main argument for this PR's solution is it's simplicity and minimal impact on Nix/Nixpkgs. I think both of your proposed approaches have a lot of interesting use-cases but, given their complexity, they should be implemented as part of a larger project to improve many parts of Nix/Nixpkgs.

> 1. Change Nix to put sidecar information into store objects that doesn't affect the store path

This is a proposed feature in upstream Nix (https://github.com/NixOS/nix/issues/10780). While this is an interesting solution, it presents some obvious issues. If CPE (or any metadata) is incorrect and must be updated, how would we "force" an update of a store path if we are excluding this data from the input-addressing function? The "actual" problem trying to be solved here is avoiding rebuilds due to metadata changes. However, one could argue that the same issue occurs due to minor changes to the `fixupPhase` or `checkPhase`. The fact that the expensive buildPhase is coupled with cheap post-processing steps is a much larger problem to carving out a new Nix feature just for this single use case seems like a lot of work for little gain. IMO I'd rather advocate for efficient per-phase derivations to allow for granular build caching.

> 2. Do everything at the expression level (i.e. "a package is files with metadata") and improve eval performance in Nix and type safety in Nixpkgs, as well as add tooling to make that nice.

I'm not 100% sure I'm following but I could imagine a solution that operates on the expression layer. Let me know if this tracks what you are thinking. I could see `mkDerivation` returning a second `meta` attribute-derivation for each orginial `output`. When this `meta` derivation is built, the `meta` information is preserved and the `buildInputs`, `nativeBuildInputs`, etc. are replaced with the `meta` equivelent of each. The actual buildPhase would just be building a tree structure of the all the `meta` fields. 

However, I feel that correctly accounting for stringContext and identifying run-time vs build-time dependencies would become very complicated.  Even correctly implemented, it would "require" access to the Nix source code and original expression - it would *never* allow for computing the SBOM of an arbitrary store path. The association of store path and Nix expression would have to be tracked outside Nix as well. This would severely limit integration into existing security, CVE scanning, etc. software.
