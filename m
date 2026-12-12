From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.grain: skip failing test
Date: Sat, 12 Dec 2026 11:07:18 +0000
Message-ID: <600757.c7650460788@nixpkgs.nixlore.dev>
In-Reply-To: <600757@nixpkgs.nixlore.dev>
References: <600757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600757#issuecomment-7650460788
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just patching this one test out may not be enough. The problem is some weird logic with pytest in: https://github.com/google/grain/blob/main/grain/_src/core/pytest.py

Since they may add more tests that should fail in the future... It looks like that's exactly why this is breaking now.

patching that variable to 'True' makes another test fail. 
```
python3.14-grain>       argv = sys.argv
python3.14-grain>       if pytest.RUN_IN_PYTEST:
python3.14-grain>         # All cmdline arguments are for pytest (-v -k"OneTest" etc), drop'em.
python3.14-grain> >       argv = [argv[1]]
python3.14-grain>                 ^^^^^^^
python3.14-grain> E       IndexError: list index out of range
```
