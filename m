From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: rewrite assert statements with debug info
Date: Wed, 02 Oct 2024 15:31:35 +0000
Message-ID: <345948.c2388981518@nixpkgs.nixlore.dev>
In-Reply-To: <345948@nixpkgs.nixlore.dev>
References: <345948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345948#issuecomment-2388981518
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's cursed when pytest does it

Ok, but at least they've figured it out and they're maintaining the "cursed" solution for everyone.

Why not integrate pytest's assertions?

------

> ```diff
> --- a/nixos/tests/mihomo.nix
> -    machine.succeed("curl --fail http://localhost:9090") == '{"hello":"clash"}'
> ```

That did nothing except run curl and sacrifice an arbitrary boolean to the Sacred Void of Python Statements.

So something ought to be done to make this kind of thing easier and more consistent.
Ideally a linter would find this problem.
