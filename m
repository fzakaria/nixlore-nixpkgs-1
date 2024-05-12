From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Sun, 12 May 2024 13:27:20 +0000
Message-ID: <308157.c2106246850@nixpkgs.nixlore.dev>
In-Reply-To: <308157@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#issuecomment-2106246850
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs-review output (LGTM) :
```nix
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/kenshin/.cache/nixpkgs-review/pr-308157-7/nixpkgs nixpkgs-overlays=/tmp/tmpq91akokq -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
9 packages updated:
exaile gramps python3.11-bsddb3 python3.11-pymilter python3.11-scrapy-deltafetch python3.12-bsddb3 python3.12-pymilter python3.12-scrapy-deltafetch spf-engine

$ nix build --nix-path nixpkgs=/home/kenshin/.cache/nixpkgs-review/pr-308157-7/nixpkgs nixpkgs-overlays=/tmp/tmpq91akokq --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/kenshin/.cache/nixpkgs-review/pr-308157-7/build.nix
error: builder for '/nix/store/4b0yac479mdwca75ggwa4d276r1xhzwc-python3.12-pymilter-1.0.5.drv' failed with exit code 1;
       last 10 log lines:
       >     self.assertEquals(cache['temp@bar.com'],'testing')
       >     ^^^^^^^^^^^^^^^^^
       > AttributeError: 'AddrCacheTestCase' object has no attribute 'assertEquals'. Did you mean: 'assertEqual'?
       >
       > ----------------------------------------------------------------------
       > Ran 27 tests in 0.357s
       >
       > FAILED (errors=6, expected failures=1)
       > Test failed: <unittest.runner.TextTestResult run=27 errors=6 failures=0>
       > error: Test failed: <unittest.runner.TextTestResult run=27 errors=6 failures=0>
       For full logs, run 'nix log /nix/store/4b0yac479mdwca75ggwa4d276r1xhzwc-python3.12-pymilter-1.0.5.drv'.
error: 1 dependencies of derivation '/nix/store/x91p0xxgylixarbp6vdqdjqavg8fpqd3-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/308157

2 packages failed to build:
python312Packages.pymilter python312Packages.pymilter.dist

15 packages built:
exaile gramps gramps.dist python311Packages.bsddb3 python311Packages.bsddb3.dist python311Packages.pymilter python311Packages.pymilter.dist python311Packages.scrapy-deltafetch python311Packages.scrapy-deltafetch.dist python312Packages.bsddb3 python312Packages.bsddb3.dist python312Packages.scrapy-deltafetch python312Packages.scrapy-deltafetch.dist spf-engine spf-engine.dist
```
