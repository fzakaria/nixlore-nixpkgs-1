From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune: Add --display=short build flag
Date: Sat, 17 Feb 2024 16:10:53 +0000
Message-ID: <289351.c1950245720@nixpkgs.nixlore.dev>
In-Reply-To: <289351@nixpkgs.nixlore.dev>
References: <289351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289351#issuecomment-1950245720
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC `--display short` will only output after a build step has completed anyway, so even if your build is hanging it won't be faithful to the actual file that coq is stuck on. What vbgl said is a good idea, you can override the options that nix passes to Dune. Probably best to do this only for your derivation however if you want to make use of caching.

There are a few other solutions to understanding why a build is stalling.

1. You can add a set timeout in the CI and afterwards inspect the _build/log that dune generates. This should be available in the artifacts for the failed nix derivation, nix will probably even tell you where to find them if it was interrupted (I can't recall though). That log will contain all the information about the commands that Dune was able to run, but not the command that was running during the interrupt.
2. Instead of building the project itself via nix, you can use nix only for the dependencies and have a more elaborate build setup for the project. There you can pass whatever options you want, including `--display` and you could even ask Dune to dump a flamegraph of the build at the end so you can inspect the bottlenecks.
3. Building locally, you can inspect the currently running processes. Basically, look for `coqc`. If you can somehow replicate such a monitor in the CI that might be useful.

The problem I am seeing is that for most OCaml and Coq projects, having a silent Dune is not a problem, and generally is preferred, since it makes log inspection easier. Therefore it seems like overreach to change this option for everybody given that this is an issue with your CI.
