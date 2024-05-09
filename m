From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Thu, 09 May 2024 17:37:44 +0000
Message-ID: <308157.c2103123888@nixpkgs.nixlore.dev>
In-Reply-To: <308157@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#issuecomment-2103123888
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs-review output :
```nix
15 packages updated:
exaile gramps python3.11-bsddb3 python3.11-pymilter python3.11-scrapy python3.11-scrapy-deltafetch python3.11-scrapy-fake-useragent python3.11-scrapy-splash python3.12-bsddb3 python3.12-pymilter python3.12-scrapy python3.12-scrapy-deltafetch python3.12-scrapy-fake-useragent python3.12-scrapy-splash spf-engine

$ nix build --nix-path nixpkgs=/home/kenshin/.cache/nixpkgs-review/pr-308157-2/nixpkgs nixpkgs-overlays=/tmp/tmp8eanl8uh --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/kenshin/.cache/nixpkgs-review/pr-308157-2/build.nix
error: builder for '/nix/store/alzdy7cp83cgbfgwbndnykfyr1yg57z7-python3.12-pymilter-1.0.5.drv' failed with exit code 1;
       last 10 log lines:
       >     self.assertEquals(cache['temp@bar.com'],'testing')
       >     ^^^^^^^^^^^^^^^^^
       > AttributeError: 'AddrCacheTestCase' object has no attribute 'assertEquals'. Did you mean: 'assertEqual'?
       >
       > ----------------------------------------------------------------------
       > Ran 27 tests in 0.380s
       >
       > FAILED (errors=6, expected failures=1)
       > Test failed: <unittest.runner.TextTestResult run=27 errors=6 failures=0>
       > error: Test failed: <unittest.runner.TextTestResult run=27 errors=6 failures=0>
       For full logs, run 'nix log /nix/store/alzdy7cp83cgbfgwbndnykfyr1yg57z7-python3.12-pymilter-1.0.5.drv'.
error: 1 dependencies of derivation '/nix/store/dgmmcx51ilwydpxky4bnba2kiv8h9ni8-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/308157

2 packages failed to build:
python312Packages.pymilter python312Packages.pymilter.dist

27 packages built:
exaile gramps gramps.dist python311Packages.bsddb3 python311Packages.bsddb3.dist python311Packages.pymilter python311Packages.pymilter.dist python311Packages.scrapy python311Packages.scrapy-deltafetch python311Packages.scrapy-deltafetch.dist python311Packages.scrapy-fake-useragent python311Packages.scrapy-fake-useragent.dist python311Packages.scrapy-splash python311Packages.scrapy-splash.dist python311Packages.scrapy.dist python312Packages.bsddb3 python312Packages.bsddb3.dist python312Packages.scrapy python312Packages.scrapy-deltafetch python312Packages.scrapy-deltafetch.dist python312Packages.scrapy-fake-useragent python312Packages.scrapy-fake-useragent.dist python312Packages.scrapy-splash python312Packages.scrapy-splash.dist python312Packages.scrapy.dist spf-engine spf-engine.dist
```
