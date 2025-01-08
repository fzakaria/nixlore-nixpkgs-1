From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Wed, 08 Jan 2025 08:26:44 +0000
Message-ID: <371337.rc1906732336@nixpkgs.nixlore.dev>
In-Reply-To: <371337.rc1904505321@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev> <371337.rc1904505321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#discussion_r1906732336
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/expect-failure.sh b/pkgs/build-support/testers/expect-failure.sh
> @@ -35,7 +35,28 @@ echo "testBuildFailure: Original builder produced exit code: $r"
>  # -----------------------------------------
>  # Write the build log to the default output
>  #
> -# # from stdenv setup.sh
> +# # based on stdenv setup.sh

The goal is to keep the general environment as pristine as possible when entering the script, and avoid any side effects.
Unfortunately, `setup.sh` will run arbitrary code from the "wrapped" derivation - primarily `postHook` and `userHook`. These may well have side effects that affect more than the subshell variables.
Construed example:
```nix
postHook = ''
  [[ ! -e poison ]]
  touch poison
'';
```
Should've been a test case.
