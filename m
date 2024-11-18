From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Mon, 18 Nov 2024 18:38:59 +0000
Message-ID: <356803.c2483831883@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2483831883
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes. This seems to be the cause:

On https://hydra.nixos.org/build/278393773 it skips the tests:
```
tests/test_resolver_override.py sssssssss....s 
```

but on your build, it tries it:
```
tests/test_resolver_override.py F.............
```
So hydra probably uses a sandbox, or at least limited network access whereas your build has network access.

On a side note, I also don't have sandbox enabled on macOS and my tests get executed and do _not_ fail:

```
dnspython> tests/test_resolver_override.py ..............
```

Does your dns resolver works with IPv6? and do you have IPv6 connectivity?
