From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailutils: 3.18 -> 3.19, clean up
Date: Sat, 14 Jun 2025 12:44:28 +0000
Message-ID: <416667.rc2146928017@nixpkgs.nixlore.dev>
In-Reply-To: <416667.rc2146923796@nixpkgs.nixlore.dev>
References: <416667@nixpkgs.nixlore.dev> <416667.rc2146923796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416667#discussion_r2146928017
X-GitHub-Login: SFrijters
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

Since these affect only the checkPhase I assumed that a passing test suite would be enough verification (tests are disabled completely on Darwin anyway).

I know that `sed -i '/AT_TESTED/d' libmu_scm/tests/testsuite.at` has been fixed by https://cgit.git.savannah.gnu.org/cgit/mailutils.git/commit/?id=f5a0204d8663b7a583e551647ffbf95b081d39e3  (and I can add that to the commit message), and I just tried removing the rest to see what would happen. Those workarounds have been added in https://github.com/NixOS/nixpkgs/commit/1ec5b7f1d370a15c9a4db20e4c3802e8e7eb7d18 in 2017 (!) so I don't think it's unreasonable to assume they are safe to remove if the test suite passes.
