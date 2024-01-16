From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.extendDerivation: Add derivation attribute
Date: Tue, 16 Jan 2024 23:06:20 +0000
Message-ID: <281161.c1894663627@nixpkgs.nixlore.dev>
In-Reply-To: <281161@nixpkgs.nixlore.dev>
References: <281161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281161#issuecomment-1894663627
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Calling it `derivationPath` and making it just a string because of the uncertainties re [NixOS/nix#9774 (comment)](https://github.com/NixOS/nix/issues/9774#issuecomment-1894409130) is also compelling to me.

> 92

In case of dynamic derivations, `path` is easily constructed, by not taking `outputOf`, but the other attributes would require IFD.
Also appears to be a footgun, because IFD from selecting an attribute next to a non-IFD attr would be surprising, and it'd be triggered by such things as `:p` in the repl, or perhaps even from passing it to the wrong function, such as `traceValSeq`.
All of that is less likely to happen when it's an explicit `builtins.read*` operation.

There isn't any information that we should provide here by default, except for the sort of "thunk's closure" that's a DerivingPath - so just the path.



> For the structured derivation there is also 92 concerns: since the derivation might be an output of another derivation, arguably the structured `derivation` could be

I don't think 92 packages should have a `derivation` attribute, because they'd have to pick between the drv-generating derivation or the(?) root of the generated derivation graph. This would be arbitrary, so the name `derivation` is not descriptive and should not be used. Similarly, a package with a separate derivation for `doc` has two top level derivations. Picking the one that isn't for `doc` seems justifiable, but still one of your outputs would be second-class. Multi-derivation packages shouldn't define `derivation` either.

Previously I've thought it's fine, but maybe we should not even ask from expressions to keep derivation paths anywhere. We can work with outputs all the time, and call `builtins.derivationOf` on an output if we want to use the `.drv` for one of a few reasons. The new CLI can have `--apply builtins.derivationOf`, as well as `^..`.

The only objection against `builtins.derivationOf` I can think of is encapsulation. A package can't choose to hide its derivations by not exposing `drvPath`. I'm not convinced though. I don't think it outweighs the burden on users to maintain a shadow set of attributes that they don't really care about. Wasn't the string context invented so that users don't have to bother with derivations all the time?

I'm not convinced that either `.derivationPath` or any attribute like it is still a good idea.
