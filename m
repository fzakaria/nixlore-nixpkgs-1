From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildFlutterApplication: prevent conflicting app directories
Date: Sat, 12 Oct 2024 01:33:44 +0000
Message-ID: <345404.c2408291196@nixpkgs.nixlore.dev>
In-Reply-To: <345404@nixpkgs.nixlore.dev>
References: <345404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345404#issuecomment-2408291196
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may be nicer to not include the version in the path. 

For whatever reason, I was thinking adding the version would let people have multiple versions of a package in their environment lol.

> That way, if people need to write scripts or make links or anything without evaluating any Nix, those paths will be stable across updates.

Wouldn't people just reference `$out/bin/${meta.mainProgram}` (`lib.getExec`)?

> I also wonder if there's a more standard path to use than `/app`? Maybe something traditionally in `/usr/local` (`libexec`?) or `/opt`?

`libexec` probably is better.
