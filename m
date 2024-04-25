From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset` should have a way to filter directories
Date: Thu, 25 Apr 2024 06:32:57 +0000
Message-ID: <271307.c2076467040@nixpkgs.nixlore.dev>
In-Reply-To: <271307@nixpkgs.nixlore.dev>
References: <271307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-2076467040
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My initial take is:

- that feels like a slightly less natural way to express something conceptually quite simple. If i showed that to my less-nix-savvy colleagues they would probably roll their eyes at me. But its growing on me a bit the more i think about it.
- i worry about how such composition would perform (especially since in my cases I have a few more directories than just `bin`). Each traversal through the monorepo I work in takes multiple seconds. I really want to avoid multiple traversals

> However, we can actually have a more efficient implementation of withinDirectories, because file sets can represent entire directories being included without recursing into them.

Just to clarify, you mean some other implementation than the one you demonstrated? That makes sense, though I can't quite picture what that faster impl would look like. I need to mull this over a bit.
