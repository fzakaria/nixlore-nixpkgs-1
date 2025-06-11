From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Wed, 11 Jun 2025 21:18:21 +0000
Message-ID: <413097.c2964318189@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2964318189
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fear we both have been a bit too stubborn to be able to progress this PR, and I want to fix that. What should I do?

* Should I answer more questions?
* Should I try and make it never throw?
* Should I amend the nixos module documentation to require that the `meta` attributes must be "trivially" evaluatable?
* Should we drop this lazy-eval `path -> maintainers` based approach in favor of something that uses `lib.evalModules` to produce an attribute set mapping nixos module paths to maintainers? (may require https://github.com/NixOS/nixpkgs/pull/403839, haven't looked into this yet)
* Should I move it to `maintainers/scripts/`?

The reason I have not been too eager to inline this into `ci/eval/compare/maintainers.nix` is that I try not to get sucked into any more rabbitholes while finishing up my PhD over the next few months (it may not be too long before I force myself to log out from GitHub if my current rate of progress continues. This is why I have not consideered integrating this into CI myself.)

Just to make sure we're on the same page regarding the current state of the PR:

* It adds a new script/nix lambda to `ci/`
    * Works from the shell
    * Works from nix
* It evaluates successfully for all nixos modules listed in `module-list.nix`
* It does not try to block any attempt of evaluating a file not listed in `module-list.nix`
    * This doesn't hinder the caller from filtering the files first.
