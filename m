From: "akegalj" <akegalj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.AppSqitch: 1.4.0 -> 1.4.1
Date: Sat, 26 Oct 2024 15:25:53 +0000
Message-ID: <351171.rc1817870254@nixpkgs.nixlore.dev>
In-Reply-To: <351171.rc1817082604@nixpkgs.nixlore.dev>
References: <351171@nixpkgs.nixlore.dev> <351171.rc1817082604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351171#discussion_r1817870254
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

With that patch "required" prerequisites are gone. There are now "recommends":
```
patching ./t/firebird.t...
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Checking prerequisites...
  recommends:
    *  Class::XSAccessor is not installed
    *  Template is not installed
    *  Type::Tiny::XS is not installed

```
but my assumption is that these don't have to be added. Not sure what that even means, dependency to be recommended :|
