From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-04-07
Date: Thu, 11 Apr 2024 12:09:39 +0000
Message-ID: <302489.rc1560924757@nixpkgs.nixlore.dev>
In-Reply-To: <302489.patch.e9c656afe4cf@nixpkgs.nixlore.dev>
References: <302489@nixpkgs.nixlore.dev> <302489.patch.e9c656afe4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302489#discussion_r1560924757
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/llvm/default.nix b/pkgs/development/compilers/llvm/git/llvm/default.nix
> @@ -183,41 +183,6 @@ stdenv.mkDerivation (rec {
> [...]
> -    # TODO(@rrbutani): fix/follow-up
> -    substituteInPlace unittests/TargetParser/Host.cpp \
> -      --replace "getMacOSHostVersion" "DISABLED_getMacOSHostVersion"
> -
> -    # This test fails with a `dysmutil` crash; have not yet dug into what's
> -    # going on here (TODO(@rrbutani)).
> -    rm test/tools/dsymutil/ARM/obfuscated.test
>    '' + ''

Lines 186 to 216 should stay, while the obfuscated test was indeed gone in https://github.com/llvm/llvm-project/commit/32a6e9d66945c28a9cae476b6d2eb803ca2ab098.
