From: "akegalj" <akegalj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.AppSqitch: 1.4.0 -> 1.4.1
Date: Sat, 26 Oct 2024 11:09:48 +0000
Message-ID: <351171.rc1817781582@nixpkgs.nixlore.dev>
In-Reply-To: <351171.rc1817082604@nixpkgs.nixlore.dev>
References: <351171@nixpkgs.nixlore.dev> <351171.rc1817082604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351171#discussion_r1817781582
X-GitHub-Login: akegalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -992,11 +992,11 @@ with self; {
> [...]
>      src = fetchurl {
> -      url = "mirror://cpan/authors/id/D/DW/DWHEELER/App-Sqitch-v1.4.0.tar.gz";
> -      hash = "sha256-sNs4cDH3dWJmLgA7xV16EComOAtK1/25qKO61XaeUBw=";
> +      url = "mirror://cpan/authors/id/D/DW/DWHEELER/App-Sqitch-v1.4.1.tar.gz";
> +      hash = "sha256-yvMcyPdy46TJ1LP/Oo9oSm61sbPCYfTdwPkKiMNgB8Y=";
>      };
>      buildInputs = [ CaptureTiny TestDeep TestDir TestException TestFile TestFileContents TestMockModule TestMockObject TestNoWarnings TestWarn ];
>      propagatedBuildInputs = [ Clone ConfigGitLike DBI DateTime EncodeLocale HashMerge IOPager IPCRun3 IPCSystemSimple ListMoreUtils PathClass PerlIOutf8_strict PodParser StringFormatter StringShellQuote TemplateTiny Throwable TypeTiny URIdb libintl-perl ];

> Apparently it also needs a dep on `AlgorithmBackoff`:
> 
> ```
> Running phase: buildPhase
> Checking prerequisites...
>   requires:
>     !  Algorithm::Backoff::Exponential is not installed
> ```
> 
> (There's also a`test_requires` on Test-Exit, but doesn't seem to break anything in this case.)

How did you get that info? From CI log? (trying to understand for future PRs)

EDIT: aha, its in `logs/perl538Packages.AppSqitch*`
