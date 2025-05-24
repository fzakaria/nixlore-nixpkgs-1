From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: stop passing --with-ld when cross compiling
Date: Sat, 24 May 2025 21:55:22 +0000
Message-ID: <400734.c2907138412@nixpkgs.nixlore.dev>
In-Reply-To: <400734@nixpkgs.nixlore.dev>
References: <400734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400734#issuecomment-2907138412
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says ac2c00e10fe959190bfba685e9615527ef3c12f5 `gcc: stop passing --with-ld when cross compiling` broke `bear` test in `staging` as:

```
$ nix build --no-link -f. -L bear
...
bear> The following tests FAILED:
bear>     1 - bear::func_test (Failed)
```
