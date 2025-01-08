From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Wed, 08 Jan 2025 18:27:34 +0000
Message-ID: <371337.rc1907618432@nixpkgs.nixlore.dev>
In-Reply-To: <371337.rc1904505321@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev> <371337.rc1904505321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#discussion_r1907618432
X-GitHub-Login: MattSturgeon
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

> Unfortunately, `setup.sh` will run arbitrary code from the "wrapped" derivation - primarily `postHook` and `userHook`. These may well have side effects [...]

Gotcha, makes sense. I've removed sourceing the setup script. Instead, I'm passing in the ordered `outputs` list from the drv-args using `replaceVars` and `toShellVars`.

> Should've been a test case.

Added. I can verify the test fails when sourcing `setup`.
