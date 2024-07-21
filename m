From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sun, 21 Jul 2024 22:46:25 +0000
Message-ID: <264126.c2241799243@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2241799243
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Singular docbuilding fails on Darwin because of issues with `/tmp`. As part of building the docs, Singular creates and _does not_ cleanup a specific path in `/tmp`, which causes a collision when the next build tries to write to the same file (Linux doesn't have this issue because better sandboxing). This really ought to be fixed [upstream](https://github.com/Singular/Singular/issues/1137), but for the time being I'll clean up the paths myself in the installPhase.

Turns out the Giac bug has already been fixed in the [Geogebra dev repo](https://github.com/geogebra/giac) (should we switch over to that at some point?).

Sage's Singular doctests are currently failing on `aarch64-darwin`, I'm looking into it. This is the only thing left to address on Darwin, all tests pass when I tested on `x86_64-linux`.
