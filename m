From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sat, 07 Sep 2024 23:52:02 +0000
Message-ID: <264126.c2336484340@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2336484340
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I tested using 74b34d69ee14 per the Hydra reproduce script, with `maxima.override { lisp-compiler = ecl.override { threadSupport = false; useBoehmgc = true; }; }` (expression is slightly different as I built the top level derivation instead of through Sage). It might be difficult to reproduce this locally if the Heisenbug only appears under load.

Unfortunately I need another 5 days until I can give this proper attention; this issue doesn't _seem_ to be a regression caused by this PR, but if these commits need to be reverted, so be it. Additional support should not come at the expense of breaking existing packages.
