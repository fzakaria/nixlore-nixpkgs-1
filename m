From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testers.testEqualContents: use diffoscope instead of diffing find output
Date: Thu, 18 Jul 2024 22:24:00 +0000
Message-ID: <328208.rc1683566765@nixpkgs.nixlore.dev>
In-Reply-To: <328208.rc1683371044@nixpkgs.nixlore.dev>
References: <328208@nixpkgs.nixlore.dev> <328208.rc1683371044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328208#discussion_r1683566765
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
> @@ -99,117 +99,116 @@ lib.recurseIntoAttrs {
> [...]
>            set -x
> -          grep -F -- "Contents must be equal but were not" $log/testBuildFailure.log
> -          grep -E -- 'Only in .*-expected: b' $log/testBuildFailure.log
> +          grep -F -- "Contents must be equal, but were not!" "$log/testBuildFailure.log" &&
> +          grep -E -- '\+\+\+ .*-expected/b/c' "$log/testBuildFailure.log" &&
> +          grep -E -- '--- .*-actual/b/c' "$log/testBuildFailure.log" &&
> +          grep -F -- "-ACTUAL" "$log/testBuildFailure.log" &&
> +          grep -F -- "+EXPECTED" "$log/testBuildFailure.log"

>Aren't we in `set -e` mode, `errexit`?

And even `inherit_errexit` from stdenv. Bash is being grumpy. This is either a bug or a known quirk, I’m not really sure—`dash` has the same behavior.

- Case 1, works as expected.
  ```bash
  set -e -u
  shopt -s inherit_errexit

  # Case 1.
  (
  	set -x

  	false

  	# OK, this is not reachable.
  	echo unreachable
  )
  ```
  ```
  + false
  ```

- Case 2 (old test). Never trust errexit when pipes or subshells are involved.
  ```bash
  set -e -u
  shopt -s inherit_errexit

  # Case 2.
  (
  	set -x
  	# optionally, explicitly set errexit
  	# (e.g. dash does not support setting inherit_errexit via shopt)
  	set -e

  	false

  	echo FAIL
  ) || {
  	echo oh no
  }
  ```
  ```
  + set -e
  + false
  + echo FAIL
  FAIL
  ```

- Case 3 (updated test).
  ```bash
  set -e -u
  shopt -s inherit_errexit

  # Case 3.
  (
  	set -x
  	false && echo OK
  ) || {
  	echo fails as expected
  }
  ```
  ```
  + false
  fails as expected
  ```
