From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testers.testEqualContents: use diffoscope instead of diffing find output
Date: Thu, 18 Jul 2024 19:25:35 +0000
Message-ID: <328208.rc1683371044@nixpkgs.nixlore.dev>
In-Reply-To: <328208.patch.b40d043d5a2a@nixpkgs.nixlore.dev>
References: <328208@nixpkgs.nixlore.dev> <328208.patch.b40d043d5a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328208#discussion_r1683371044
X-GitHub-Login: roberth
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

```suggestion
          grep -F -- "Contents must be equal, but were not!" "$log/testBuildFailure.log"
          grep -E -- '\+\+\+ .*-expected/b/c' "$log/testBuildFailure.log"
          grep -E -- '--- .*-actual/b/c' "$log/testBuildFailure.log"
          grep -F -- "-ACTUAL" "$log/testBuildFailure.log"
          grep -F -- "+EXPECTED" "$log/testBuildFailure.log"
```

Aren't we in `set -e` mode, `errexit`?
