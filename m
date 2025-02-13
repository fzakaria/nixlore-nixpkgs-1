From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.tests.modules: create nix-unit test scaffolding
Date: Thu, 13 Feb 2025 06:53:21 +0000
Message-ID: <381342.c2655686832@nixpkgs.nixlore.dev>
In-Reply-To: <381342@nixpkgs.nixlore.dev>
References: <381342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381342#issuecomment-2655686832
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed a commit with all tests translated. While doing so i didn't change any of the tests although there where about 10 that had minor discrepancies in the regex behavior. We can see that translation is relatively trivial and that the result is absolutely identical. Despite we lack the ability for now to test against different nix versions.

```shell-session
/nixpkgs/lib/tests/modules/ > time nix-unit tests.nix > /dev/null
warning: unknown setting 'allowed-users'
warning: unknown setting 'trusted-users'
warning: `--gc-roots-dir' not specified
trace: { a = "one"; b = "two"; class = { just = "data"; }; meta = "meta"; }
nix-unit tests.nix > /dev/null  0,12s user 0,02s system 94% cpu 0,152 total
/nixpkgs/lib/tests/modules/ > time sh ../modules.sh
====== module tests ======
262 Pass
0 Fail
sh ../modules.sh  4,77s user 2,32s system 104% cpu 6,822 total
```

Pros:
- Debugging is easy (thus writing tests is easy)
- Organizing tests is easy.
- Speed: execution time is very fast
- [Utility](https://nix-community.github.io/nix-unit/coverage.html) to provide coverage feedback exists
- Simple: Eval test are plain nix. No bash wrapper required.

Cons: 
- Uses a static nix version currently
- Code becomes longer

Maybe we can find a suitable way of providing nix-unit with more than one nix version.
Q: Which versions do we need to support ?
