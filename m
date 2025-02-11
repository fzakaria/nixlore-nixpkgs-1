From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsStatic.haskellPackages: run checks by default
Date: Tue, 11 Feb 2025 12:20:20 +0000
Message-ID: <342094.c2650656092@nixpkgs.nixlore.dev>
In-Reply-To: <342094@nixpkgs.nixlore.dev>
References: <342094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342094#issuecomment-2650656092
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther In the case of `http-types`, this is a bug in the upstream package description neglecting to declare `hspec-discover` a s a `build-tool` necessary for building the test suite – an issue, upstream [has fixed since](https://github.com/Vlix/http-types/commit/daf4357eb6ecf1583b6b62184970057c0c31f79c#diff-8a23b0576ee71e099247b3054ce1f79554e572375ee986507913c2d4c05e41feR49) (unreleased unfortunately).

I suspect that there may be many cases like this where the propagation of `libraryHaskellDepends` causes them to be available in `PATH` anyways. We could try to weed out such cases by setting `strictDeps = true` in `haskellPackages.mkDerivation`, but there may be significant regressions, actually.

I'd assume that `hspec-discover` works fine in cases where the upstream package meta data is okay.
