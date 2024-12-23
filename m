From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: fix FileHashes
Date: Mon, 23 Dec 2024 20:39:57 +0000
Message-ID: <367241.c2560272286@nixpkgs.nixlore.dev>
In-Reply-To: <367241@nixpkgs.nixlore.dev>
References: <367241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367241#issuecomment-2560272286
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can also compare against a cache produced by `nix copy`. The FileHash values should match the ones produced by the new code here.

I tried to do this test and came up with different values.

```
$ nix-build --expr 'with import ./. { }; mkBinaryCache { rootPaths = [ hello ]; }'
/nix/store/g5csyyk10d3gm1m582kjvx70sjlgakq9-binary-cache
$ nix copy --to file://$(pwd)/store .#hello
$ diff -U4 store/ result/ | rg FileHash -C 3
-URL: nar/0whg3dcai04z67vqch00g1m143lxxsy75a72iy5pqnid2xllkrvg.nar.xz
+URL: nar/1yp757rqhb9hl2ybramls9cx6l8dd6wkfr26qap23cw9y6sy9pah.nar.xz
 Compression: xz
-FileHash: sha256:0whg3dcai04z67vqch00g1m143lxxsy75a72iy5pqnid2xllkrvg
-FileSize: 89784
+FileHash: sha256:1yp757rqhb9hl2ybramls9cx6l8dd6wkfr26qap23cw9y6sy9pah
+FileSize: 89792
 NarHash: sha256:075bvhf3s3i2zjgazih88gfbk0a0da6pgnalbssxqzn41bg0sj4g
 NarSize: 361104
--
-URL: nar/1yrzsy4666fm1ghkpjlf5qfrq4sjiakddjzxlws5bz7lih92diy6.nar.xz
+URL: nar/1xyr053rzz4x8xlk7jq68hxzdfnvjrsz7a0agdq9pp9yd39xf43j.nar.xz
 Compression: xz
-FileHash: sha256:1yrzsy4666fm1ghkpjlf5qfrq4sjiakddjzxlws5bz7lih92diy6
-FileSize: 6540540
+FileHash: sha256:1xyr053rzz4x8xlk7jq68hxzdfnvjrsz7a0agdq9pp9yd39xf43j
+FileSize: 6576184
 NarHash: sha256:0q2wlyxzxrh9pszr8bqk3avdq5vfdihn3bcfkjhjnj1zmjxp0awk
 NarSize: 30279464
--
-URL: nar/1386bzhbdwk63v0jl8qdmqgjz62xxib8i7f08c03f6rvy0dvmpws.nar.xz
+URL: nar/1x6f6b3sy63px28vrkb4aj7ravg9lnhxxnvcabhkj8lsynmavzrl.nar.xz
 Compression: xz
-FileHash: sha256:1386bzhbdwk63v0jl8qdmqgjz62xxib8i7f08c03f6rvy0dvmpws
-FileSize: 52484
+FileHash: sha256:1x6f6b3sy63px28vrkb4aj7ravg9lnhxxnvcabhkj8lsynmavzrl
+FileSize: 52492
 NarHash: sha256:10rwhm2wj7r054b8yq5i66zh3pz5zvaxw691zznyrrk49jhr89qm
 NarSize: 234680
--
-URL: nar/05wlgdfa54n8fgyjscnr0r8bafmmcmc94h4xqwbdxibi9f0sxaj5.nar.xz
+URL: nar/1gcgwgbw9wq5z0kmh99abj4qzcpjr18mpn7yf1rac2mwg6nfgn6d.nar.xz
 Compression: xz
-FileHash: sha256:05wlgdfa54n8fgyjscnr0r8bafmmcmc94h4xqwbdxibi9f0sxaj5
-FileSize: 73960
+FileHash: sha256:1gcgwgbw9wq5z0kmh99abj4qzcpjr18mpn7yf1rac2mwg6nfgn6d
+FileSize: 73968
 NarHash: sha256:0ysyzr56jyavf6xcybywjs3s5742b9kbvqq644khbak7d5y3fjnk
 NarSize: 201856
--
-URL: nar/1qnh3ylryig5h6xp2w8arkhpiizqcxqdak4319inhp33dk6mfb33.nar.xz
+URL: nar/09d0ls7464m536jyq7a9w4c31rshh74vk4i26mq4ldj97g3144wa.nar.xz
 Compression: xz
-FileHash: sha256:1qnh3ylryig5h6xp2w8arkhpiizqcxqdak4319inhp33dk6mfb33
-FileSize: 464448
+FileHash: sha256:09d0ls7464m536jyq7a9w4c31rshh74vk4i26mq4ldj97g3144wa
+FileSize: 464456
 NarHash: sha256:13hvjqhj7ahy5yb4xij2v9xhbgyicp95d2fchgxi37zldpdp1zxf
 NarSize: 2070240
```

The `.narinfo` filename hashes were the same, though.
