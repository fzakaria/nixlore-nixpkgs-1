From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Wed, 20 Mar 2024 14:12:07 +0000
Message-ID: <264126.c2009671172@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2009671172
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to see 10.3 hot off the press, as I no longer have to backport a lot of package fixes — I'll rebase and share my local changes in a day or two.

I've gotten Giac 1.9.0-93 to compile (and fixed the Sage bugs), but test cases are "failing" (expressions are symbolically equivalent but not literally so; presumably not a bug introduced by the update to C++17) and Giac completely fails to work from within Sage. I'm sure Sage expects a decently older version of Giac, so I'll try on an older version at some point.

Linker errors are still present: I suspect this Darwin-specific behaviour in [`sage-env`](https://github.com/sagemath/sage/blob/ccc11b6285ce0ee89dbbc3a7645d3b1af5db7534/src/bin/sage-env#L383-L392) is to blame, and will investigate further.
