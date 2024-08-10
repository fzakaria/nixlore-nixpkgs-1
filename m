From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.cli.escapeShellArg{,s}: Only escape when necessary
Date: Sat, 10 Aug 2024 20:10:18 +0000
Message-ID: <333744.c2282265367@nixpkgs.nixlore.dev>
In-Reply-To: <333744@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744#issuecomment-2282265367
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh this is nice!

I don't think we need a separate function for this actually. While the existing ones have `Shell` in their name, they actually specify bash in the description:

> escapeShellArg: Quote `string` to be used safely within the Bourne shell.

And even if we assume `escapeShellArg` to be POSIX shell specific, it's likely that almost (if not exactly) the same characters need escaping as with bash.
