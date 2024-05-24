From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Fri, 24 May 2024 14:34:09 +0000
Message-ID: <314248.r2077101115@nixpkgs.nixlore.dev>
In-Reply-To: <314248@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#pullrequestreview-2077101115
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested against upstream dictionary (as of 2024-05-24). See instructions below.
```bash
git clone https://github.com/utuhiro78/merge-ut-dictionaries
cd merge-ut-dictionaries/src
# save below diff as enable_all.patch
git apply enable_all.patch
# ruby and wget should be on path, utf-8 locale
bash make.sh
sed -i "s|1843|1847|g" mozcdic-ut.txt
md5sum mozcdic-ut.txt
```
```diff
diff --git a/src/make.sh b/src/make.sh
index a5689a1..ef881ed 100644
--- a/src/make.sh
+++ b/src/make.sh
@@ -3,13 +3,13 @@
 # Author: UTUMI Hirosi (utuhiro78 at yahoo dot co dot jp)
 # License: Apache License, Version 2.0
 
-#alt_cannadic="true"
-#edict="true"
+alt_cannadic="true"
+edict="true"
 jawiki="true"
-#neologd="true"
+neologd="true"
 personal_names="true"
 place_names="true"
-#skk_jisyo="true"
+skk_jisyo="true"
 sudachidict="true"
 
 rm -f mozcdic-ut.txt
```
```text
5a2d917e7185d8f196d4ea5fab9a0e65  mozcdic-ut.txt
```
```text
5a2d917e7185d8f196d4ea5fab9a0e65  /nix/store/fpcb9rkppagaav45ry8ab5zqsfmlmch7-merge-ut-dictionaries-0-unstable-2024-05-18/mozcdic-ut.txt
```
Result of `nixpkgs-review pr 314248` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  8 packages built:

- emacsPackages.ac-mozc
- emacsPackages.mozc
- emacsPackages.mozc-cand-posframe
- emacsPackages.mozc-im
- emacsPackages.mozc-popup
- emacsPackages.mozc-temp
- ibus-engines.mozc
- ibus-engines.mozc-ut

Did not test that `ibus-engines.mozc-ut` actually picked up the dictionary but in my experience if the dictionary is correct the IME should be fine.

Reviewed-by: stephen-huan <stephen-huan@users.noreply.github.com>
