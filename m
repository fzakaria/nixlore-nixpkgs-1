From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] doc: autogenerate python interpreter table
Date: Wed, 22 May 2024 09:56:51 +0000
Message-ID: <313408.c2124379610@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408#issuecomment-2124379610
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @djacu wait, how did you get past the Python 2.7 EOL error? We have to evaluate derivations if we want to access `outPath`, and this is where the `allowInsecure` assertion will hit.

Meh, so still there's the point that going through `outPath` is "unreliable": not guaranteed  to work at the level we care here, identifying aliases from an evaluated tree.

Is parsing the nixpkgs AST the only truly general solution to discover aliases? (To be clear, it would be out of scope of this PR, but in the end this is the underlying issue that surfaces when traversing `pkgs` to get aliases).
