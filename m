From: "ozkutuk" <ozkutuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.unbound-generics: Unmark broken
Date: Tue, 24 Dec 2024 12:08:15 +0000
Message-ID: <367503.c2561053374@nixpkgs.nixlore.dev>
In-Reply-To: <367503@nixpkgs.nixlore.dev>
References: <367503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367503#issuecomment-2561053374
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unbound-generics-unify is failing: https://hydra.nixos.org/build/282938583

Is that a problem? I don't know too much about nixpkgs-haskell maintenance, but the way I understand it, running `regenerate-transitive-broken-packages` script removed `unbound-generics-unify` from `transitive-broken.yaml` since it was broken because of `unbound-generics`, but now it is broken for a different reason.

What I did was roughly:
1. remove `unbound-generics` from `broken.yaml`
2. run `regenerate-hackage-packages.sh`
3. run `regenerate-transitive-broken-packages.sh`
4. edit the diffs a bit to remove unrelated changes
