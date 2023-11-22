From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium/Electron applications can no longer find libGL/etc.
Date: Wed, 22 Nov 2023 16:23:34 +0000
Message-ID: <269104.c1823086034@nixpkgs.nixlore.dev>
In-Reply-To: <269104@nixpkgs.nixlore.dev>
References: <269104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269104#issuecomment-1823086034
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare runpaths before (good) / after (bad):
```
git diff --no-index \
    <(eval nix shell nixpkgs#binutils --command objdump -x $(tail -n1 $(nix build '.?ref=77d52cd#chromium' --print-out-paths)/bin/chromium | cut -d ' ' -f 2) | grep 'RUNPATH' | cut -c24- | tr ':' '\n') \
    <(eval nix shell nixpkgs#binutils --command objdump -x $(tail -n1 $(nix build '.?ref=2c0a4f4#chromium' --print-out-paths)/bin/chromium | cut -d ' ' -f 2) | grep 'RUNPATH' | cut -c24- | tr ':' '\n')
```
(To reproduce, run inside nixpkgs. Also, make sure you've already got the builds cached...)
```diff
diff --git a/proc/self/fd/11 b/proc/self/fd/12
--- a/proc/self/fd/11
+++ b/proc/self/fd/12
@@ -1,20 +1,20 @@
 /nix/store/hfdqivgjr86fimxs44khhr7ai2kqk893-libGL-1.6.0/lib
-/nix/store/yxsp86xbpkriax121nc6c0qzjgbw71c1-vulkan-loader-1.3.261/lib
+/nix/store/mfk94r1dqa1hlf03dj9rsds1m0d8rqvs-vulkan-loader-1.3.261/lib
 /nix/store/zrq9b75k3sv0l45n66rz72c4h03i1dbw-glib-2.76.4/lib
 /nix/store/is5mp6j3wpzmblbk272xnfd57x5x2n9r-nspr-4.35/lib
 /nix/store/qjjf4gyp78kv1zhbygpjxhjy2awwv7m2-nss-3.90/lib64
-/nix/store/k5j6vpppzrvk810k2w8wlc580prc5vi4-at-spi2-core-2.48.3/lib
+/nix/store/6kxda5iqcnq6gcapnrwskx5w0m8cif88-at-spi2-core-2.48.3/lib
 /nix/store/qdwkcdm1mb2dnh96cigd2vma2x5gxyfm-libdrm-2.4.116/lib
 /nix/store/7yq59rdhqbcb9m1mj84dnq2bmhbajvpl-dbus-1.14.10-lib/lib
 /nix/store/a46nf6mzygm6nv8dkis6mybm8363inhc-libpng-apng-1.6.40/lib
 /nix/store/j3z2nnqhzjxkyf27y5f9w06j0cs09c4y-libwebp-1.3.2/lib
-/nix/store/1ln0k3virilh6f30gy5g26hpxy9dcc5z-libxkbcommon-1.5.0/lib
-/nix/store/7wxw1dkd6pn6wd5zidd8096m6fknacrg-mesa-23.1.9/lib
+/nix/store/ld7wn802h9fx495xspzma6dh1m5inq1d-libxkbcommon-1.5.0/lib
+/nix/store/alwkcxqmg3lh0284jbiip3gfb028qqsm-mesa-23.1.9/lib
 /nix/store/y27p4hb1b19adypnygwl01ns4pxrhy5j-libffi-3.4.4/lib64
-/nix/store/2dn1nkq2j96673y94ja1n325n1xqzwbh-cairo-1.16.0/lib
-/nix/store/0xy54x90g2661i3qpjaipsjjjlvpmc85-pango-1.50.14/lib
-/nix/store/h49dmaqwynix9d971m3bfi3k7q3nvrxr-libpulseaudio-16.1/lib
-/nix/store/97x91lsyrar1apcnjgjp45g5gqcgggll-flac-1.4.3/lib
+/nix/store/0gsrklv7d9vl64iq415q8hl4vnfaklj9-cairo-1.18.0/lib
+/nix/store/p2l5axk9a78y120nc50nl4q6cf26vw4y-pango-1.50.14/lib
+/nix/store/qgwbl7wr6f5581pfiphlszx9mic8c2k4-libpulseaudio-16.1/lib
+/nix/store/w03yx4hly35fhcsrl24y6biffbyvy3xd-flac-1.4.3/lib
 /nix/store/iwrnmngwmr4vdb9frzlycy45fim96aic-libxslt-1.1.38/lib
 /nix/store/4zb4ivz3y2sx8xvjbv1wwqzrsbcp3jai-expat-2.5.0/lib
 /nix/store/fx79hsdrhwy61yv2yr370k5zyhzqjay4-libjpeg-turbo-2.1.5.1/lib
```
Seems odd that `vulkan-loader` and `mesa` paths changed. Surely, those did not need to be rebuilt between these two commits? Still, nothing looks _too_ off. Everything that's expected to be there seems to be there. So I guess the next thing I need to figure out is how exactly `/var/run/opengl-driver` actually works inside NixOS because it's obviously not in the runpath.
