From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Drop buildLlvmTools from llvm package derivations
Date: Mon, 02 Dec 2024 11:21:17 +0000
Message-ID: <359967.c2511264349@nixpkgs.nixlore.dev>
In-Reply-To: <359967@nixpkgs.nixlore.dev>
References: <359967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359967#issuecomment-2511264349
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you just test `pkgsStatic`? It doesn't look like the non LLVM packages would be able to build `llvm-tblgen` due to a lack of a build->build CC.

> Another option could be to do a build of just tablegen in its own derivation, for a sort of best of both worlds with the tradeoff 🤔, but this would also mean a small amount of repeat building for the things which go into tablegen.

This is probably preferrable. Getting more cross logic out of the build system and into Nix usually makes things more reliable, so I'm a little concerned about the direction we are taking here.
