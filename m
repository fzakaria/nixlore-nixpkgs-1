From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-gamble: init at 2.9.0
Date: Tue, 13 Aug 2024 13:53:21 +0000
Message-ID: <332592.c2286316208@nixpkgs.nixlore.dev>
In-Reply-To: <332592@nixpkgs.nixlore.dev>
References: <332592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332592#issuecomment-2286316208
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Import From Derivation](https://nixos.org/manual/nix/unstable/language/import-from-derivation) (IFD) is disallowed in Nixpkgs for performance reasons.
A nix build is split into two phases, evaluation and build. Evaluation is where the nix code is parsed and turned into derivation files, and the build executes in those derivation files and realize or substitute them into store paths.
The problem with IFD is that the evaluation runs into a stop when trying to import more nix code from the store, and has to build that store path before being able to continue the evaluation.
Not only is this conceptually a blocking operation, but the cppnix runtime is very poorly optimized to schedule between and evaluations and builds.
[Hydra](https://github.com/NixOS/hydra) regularily evaluate the entire nixpkgs package set, and sequential builds during evaluation would increase evaluation times to the points where it become impractical.
