From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Wed, 30 Oct 2024 17:24:14 +0000
Message-ID: <348588.c2447875097@nixpkgs.nixlore.dev>
In-Reply-To: <348588@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#issuecomment-2447875097
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally tons of times

```shell
nix-build -A nixosTests.swapspace; for i in {1..100}; do echo $i > run; nix-build -A nixosTests.swapspace --check || break; done
```

It is not flaky anymore on my x86_64-linux. And runs on aarch64-linux, So it is good to go.

-----
The test can be improved later.

I've tried for a while to simplify the test but it was getting killed randomly due to oom (very flaky).
So if someone is able to write a better/leaner test, I think it can follow in a later PR.

Requesting review again @r-vdp @Luflosi @Pandapip1
