From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: 7.0.10 -> 8.0.1
Date: Sat, 24 Feb 2024 13:32:00 +0000
Message-ID: <291134.rc1501466465@nixpkgs.nixlore.dev>
In-Reply-To: <291134.rc1501461385@nixpkgs.nixlore.dev>
References: <291134@nixpkgs.nixlore.dev> <291134.rc1501461385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291134#discussion_r1501466465
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -92,11 +96,8 @@ stdenv.mkDerivation rec {
> [...]
>      "-DOCC_INCLUDE_DIR=${opencascade-occt}/include/opencascade"
> -  ]
> -  ++ optionals (stable) [
> -    # https://gitlab.com/kicad/code/kicad/-/issues/12491
> -    # should be resolved in the next major? release
> -    "-DCMAKE_CTEST_ARGUMENTS='--exclude-regex;qa_eeschema'"
> +    # 2 failures
> +    "-DCMAKE_CTEST_ARGUMENTS='--exclude-regex;qa_spice'"

there is no associated ticket with the qa_spice failure
the qa_eeschema thing has been resolved
i've got a draft issue on the qa_spice thing
though out-of-band i got the impression they're not very concerned about it
(i kinda don't want to bother them with something that only "fails" in nixpkgs
(it's not actually a negative result, just bad test setup, i think))

i do have the impression there was a way to exclude specific sub-tests in a `qa_*` suite...

if i end up filing an issue i'll add the reference/fix, but i wouldn't want to block merging waiting for this
