From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fpdf2: init at 2.7.6
Date: Fri, 01 Dec 2023 00:13:16 +0000
Message-ID: <271076.c1835010575@nixpkgs.nixlore.dev>
In-Reply-To: <271076@nixpkgs.nixlore.dev>
References: <271076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271076#issuecomment-1835010575
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> That's informative! Thanks!
> Would you mind if I use your version

Yeah, for sure, go ahead

> ## I have a few questions:
> 
> - Is this for disabling filesystem tests?
> ```nix
>   postPatch = ''
>     substituteInPlace setup.cfg \
>       --replace "--cov=fpdf --cov-report=xml" ""
>   '';
> ```

This disables the need to have `pytest-cov` in our dependencies (as we don't need coverage info of the tests)
Speaking of: I forgot to take out `pytest-cov` from the top of the file...

> - is `disabledTestPaths` for disabling whole test files and/or directories with test files and is `disabledTests` for specific test functions only?

Yup, thats right

> - and did you manually check each test to determine which tests are pure?

I went by the error messages pytest gave me during checkPhase (this is also how I got the packages for nativeCheckInputs)

I also did some searching in the code on GitHub, but I can't be sure I got everything. Please do check whether those disabled tests are also broken for you too.
You can never be 100% sure that everything is "pure", but if it works for a few people and OfBorg, you can be pretty sure, you got it 99% right
