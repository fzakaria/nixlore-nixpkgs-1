From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.6.4 -> 2.7.0
Date: Sun, 23 Mar 2025 03:16:56 +0000
Message-ID: <390052.c2745994908@nixpkgs.nixlore.dev>
In-Reply-To: <390052@nixpkgs.nixlore.dev>
References: <390052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390052#issuecomment-2745994908
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect says 102f4b0e09a3e4bd68046253ca058d2c229bb6ec `expat: 2.6.4 -> 2.7.0` broke `perlPackages.XMLParser` tests in `staging` on `x86_64-linux` as:
> 
> ```
> $ nix build --no-link -f. -L perlPackages.XMLParser
> ...
> perl5.40.0-XML-Parser> Test Summary Report
> perl5.40.0-XML-Parser> -------------------
> perl5.40.0-XML-Parser> t/partial.t         (Wstat: 0 Tests: 3 Failed: 1)
> perl5.40.0-XML-Parser>   Failed test:  3
> perl5.40.0-XML-Parser> Files=15, Tests=140,  1 wallclock secs ( 0.04 usr  0.02 sys +  0.44 cusr  0.23 csys =  0.73 CPU)
> perl5.40.0-XML-Parser> Result: FAIL
> perl5.40.0-XML-Parser> Failed 1/15 test programs. 1/140 subtests failed.
> perl5.40.0-XML-Parser> make: *** [Makefile:981: test_dynamic] Error 255
> ```
> 
> https://github.com/cpan-authors/XML-Parser/issues/104

should we revert this pr until the fix comes?
