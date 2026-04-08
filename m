From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Wed, 08 Apr 2026 00:17:08 +0000
Message-ID: <293498.c4202969193@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#issuecomment-4202969193
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to give a heads up that https://github.com/NixOS/nixpkgs/pull/507136 moved `darwin` to a `by-name` hierarchy. The packages in `all-packages.nix` that were in `os-specific/darwin` were moved out. The only exception is the `darwinMinVersionHook`, which I left alone for now.

For something like this that’s not a derivation, it can still go in the top-level of the `os-specific/darwin` folder (like `mkAppleDerivation`). Being purely `by-name` is not currently being enforced by nixpkgs-vet.
