From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passthru.updateScript standardization
Date: Tue, 28 Nov 2023 22:12:23 +0000
Message-ID: <295028.c1988792218@nixpkgs.nixlore.dev>
In-Reply-To: <295028@nixpkgs.nixlore.dev>
References: <295028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295028#issuecomment-1988792218
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vaguely remember we discussed this topic in this repo but cannot find it now. **Edit:** I only found https://github.com/nixpkgs-architecture/issues/issues/17#issuecomment-1477098934

---

I think there are three distinct subjects here (although there is some overlap):

1. Expression-level tooling
    - `common-updater-scripts`, especially `update-source-version`
    - shell scripts from `*Updater` (e.g. `gitUpdater`, `unstableGitUpdater`)
    - `nix-update`
    - random shell scripts specific to packages
2. `updateScript` protocol
    - de facto standard, spearheaded by Rok, now [documented](https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript) in the Nixpkgs manual
    - compared to previous protocols like `updateWalker`, it does not try to encode policy, just points to an opaque script to run
    - Nixpkgs contains various helpers for creating those
      - `*Updater` family
      - `gnome.updateScript`
      - `_experimental-update-script-combinators`
      - `nix-update-script` using `nix-update`
3. update runners
    - `maintainers/scripts/update.nix` – the official runner for `updateScript` protocol
    - `nix-update` – both low and high level tool, includes some baked-in policies
    - nixpkgs-update – also high-level, run by bot

> maintainers/scripts/update.nix calls passthru.updateScript, but is  underdocumented

The documentation is part of its help page (displayed when run without arguments). I have been thinking about folding it into the Python script for better UX of the argument handling.


> How do we handle multiple packages that need to be updated together (i.e package sets)?

For GNOME, we use the `predicate` mode of `update.nix` but the predicate is currently ugly due to lack of tags.

I also want to implement update ordering (e.g. topological order in the dependency relation for packages that update together and require bumping of dependency, and reverse order for minimizing rebuilds when traversing the branch).
