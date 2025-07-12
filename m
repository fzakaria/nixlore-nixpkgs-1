From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getExe, writeTextFile, makeScriptWriter: allow `lib.getExe` to return the store path of bare scripts
Date: Sat, 12 Jul 2025 11:19:59 +0000
Message-ID: <424558.c3065090391@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558#issuecomment-3065090391
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is just a case of a type error we shouldn't paper over.

Ok, I can see that perspective, but that leaves me with a different problem. There's no way to detect this circumstance and do something intelligent with it at eval time short of IFD. Nothing informs you when a derivation is a bare executable in the nix store vs a directory with a `bin/foo` in it.

This closely ties to the reason `meta.mainProgram` and `lib.getExe` exist in the first place, and while you might not want to paper over the type difference by default, I would at least argue the type difference should be *detectable*. (So, in my motivating example, `flake-parts` can decide to make this work intelligently.)
