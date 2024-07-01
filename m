From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests-stdenv-gcc-stageCompare: cleanup
Date: Mon, 01 Jul 2024 21:41:33 +0000
Message-ID: <316011.c2201120840@nixpkgs.nixlore.dev>
In-Reply-To: <316011@nixpkgs.nixlore.dev>
References: <316011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316011#issuecomment-2201120840
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks fine.

My suggestion would be to remove `stageCompare` and corresponding `checksum` handling completely as it does not do what `gcc`'s own `do-compare` does.

`gcc`'s `do-compare` validates identity generated code between stage1 built with default value of `-fchecking` / `-g` (usually `-fchecking=0 -g2`) and `-fchecking=1 -gtoggle` (usually `-fchecking=1 -g0`). This finds real code generator bugs, like recent https://gcc.gnu.org/PR112107, https://gcc.gnu.org/PR112379, https://gcc.gnu.org/PR113445.

Side note: `NIX_OUTPATH_USED_AS_RANDOM_SEED = cc.out;` is needed to make the seed of built `cc` identical to seed of builder `cc` to make them closer. Otherwise they will be different as the default is `randSeed=${NIX_OUTPATH_USED_AS_RANDOM_SEED:-$out}`. I agree this seeding should probably not be `$out`-dependent. I personally use the patch below (and a few others) locally to make binary outputs more stable across minor `gcc` changes:

```diff
--- a/pkgs/build-support/setup-hooks/reproducible-builds.sh
+++ b/pkgs/build-support/setup-hooks/reproducible-builds.sh
@@ -8,2 +8,3 @@ NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE:-} -frandom-seed=$(
     randomseed="${outbase:0:10}"
+    randomseed=not-random-at-all
     echo $randomseed
```
