From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailutils: 3.18 -> 3.19, clean up
Date: Sun, 15 Jun 2025 09:24:04 +0000
Message-ID: <416667.rc2147504092@nixpkgs.nixlore.dev>
In-Reply-To: <416667.rc2146923796@nixpkgs.nixlore.dev>
References: <416667@nixpkgs.nixlore.dev> <416667.rc2146923796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416667#discussion_r2147504092
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailutils/package.nix b/pkgs/by-name/ma/mailutils/package.nix
> @@ -108,23 +112,10 @@ stdenv.mkDerivation rec {
> [...]
> -    sed -i '/AT_TESTED/d' libmu_scm/tests/testsuite.at
> -    # Provide libraries for mhn.
> -    export LD_LIBRARY_PATH=$(pwd)/lib/.libs
> -  '';
>  
> -  postCheck = ''
> -    unset LD_LIBRARY_PATH
> -  '';

> Since these affect only the checkPhase I assumed that a passing test suite would be enough verification (tests are disabled completely on Darwin anyway).

I asked because sometimes we have test failures that only appear on certain architectures, certain OSes, certain CPUs, etc.  It's worth at least checking the original commit to see if the commit message or PR mentions in what situations the workarounds were added, so we can avoid reintroducing a failure, and indeed this is one of those cases — [one of the workarounds was required for one person, but not another](https://github.com/NixOS/nixpkgs/pull/27595#issuecomment-317652963), so it needs evaluation to see if the underlying issue has been solved.
