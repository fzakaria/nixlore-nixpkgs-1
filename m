From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive.tlcontrib: init
Date: Mon, 01 Apr 2024 13:47:37 +0000
Message-ID: <300695.patch.5a94d06acc29@nixpkgs.nixlore.dev>
In-Reply-To: <300695@nixpkgs.nixlore.dev>
References: <300695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300695/commits/5a94d06acc29ada736cc4e85b0fb864c33a42126
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/texlive.section.md   |    2 +-
 pkgs/test/texlive/default.nix                 |    6 +
 .../typesetting/tex/texlive/UPGRADING.md      |   16 +-
 .../tools/typesetting/tex/texlive/default.nix |   41 +-
 .../typesetting/tex/texlive/fixed-hashes.nix  |   85 +-
 pkgs/tools/typesetting/tex/texlive/tl2nix.sed |    4 +-
 .../tex/texlive/tlcontrib-overrides.nix       |   40 +
 .../typesetting/tex/texlive/tlcontrib.nix     | 1034 +++++++++++++++++
 .../tex/texlive/tlpdb-overrides.nix           |   10 +-
 9 files changed, 1225 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/tools/typesetting/tex/texlive/tlcontrib-overrides.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive/tlcontrib.nix

diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index b6fb1099a4a4..0c46a7ba4de2 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -26,7 +26,7 @@ Release 23.11 ships with a new interface that will eventually replace `texlive.c
   ])
   ```
 
-- All packages distributed by TeX Live, which contains most of CTAN, are available and can be found under `texlive.pkgs`:
+- All packages distributed by TeX Live, which contains most of CTAN, and by [tlcontrib](https://contrib.texlive.info/) are available and can be found under `texlive.pkgs`:
   ```ShellSession
   $ nix repl
   nix-repl> :l <nixpkgs>
diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
index e363b5776e89..07b452eae8aa 100644
--- a/pkgs/test/texlive/default.nix
+++ b/pkgs/test/texlive/default.nix
@@ -36,6 +36,12 @@ rec {
     diff -u "''${nixpkgsTlpdbNix}" "''${tlpdbNix}" | tee "$out/tlpdb.nix.patch"
   '';
 
+  tlcontribNix = tlpdbNix.overrideAttrs {
+    name = "texlive-test-tlcontrib-nix";
+    nixpkgsTlpdbNix = ../../tools/typesetting/tex/texlive/tlcontrib.nix;
+    tlpdbNix = texlive.tlcontrib.nix;
+  };
+
   # test two completely different font discovery mechanisms, both of which were once broken:
   #  - lualatex uses its own luaotfload script (#220228)
   #  - xelatex uses fontconfig (#228196)
diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
index 91bc1c6f49fa..f841fba6636e 100644
--- a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
+++ b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
@@ -43,6 +43,16 @@ Finally, replace `tlpdb.nix` with the generated file. Note that if the
 The test `pkgs.tests.texlive.tlpdbNix` verifies that the file `tlpdb.nix`
 in Nixpkgs matches the one that generated from `texlive.tlpdb.xz`.
 
+### Upgrade package information from tlcontrib package database
+*After* `tlpdb.nix` has been upgraded, update `texlive.tlcontrib.xz.hash` to
+match the new hash of `texlive.tlpdb.nix` in the tlcontrib repository, run
+
+```bash
+nix-build ../../../../.. -A texlive.tlcontrib.nix --no-out-link
+```
+
+and copy the result in `tlcontrib.nix`.
+
 ### Build packages locally and generate fix hashes
 
 To prevent unnecessary rebuilds, texlive packages are built as fixed-output
@@ -52,15 +62,17 @@ Updating the list of fixed hashes requires a local build of all new packages,
 which is a resource-intensive process. First build the hashes for the new
 packages. Consider tweaking the `-j` option to maximise core usage.
 
+You must allow the unfree packages in tlcontrib for this step to work.
+
 ```bash
-nix-build generate-fixed-hashes.nix -A newHashes -j 8
+NIXPKGS_ALLOW_UNFREE=1 nix-build generate-fixed-hashes.nix -A newHashes -j 8
 ```
 
 Then build the Nix expression containing all the hashes, old and new. This step
 cannot be parallelized because it relies on 'import from derivation'.
 
 ```bash
-nix-build generate-fixed-hashes.nix -A fixedHashesNix
+NIXPKGS_ALLOW_UNFREE=1 nix-build generate-fixed-hashes.nix -A fixedHashesNix
 ```
 
 Finally, copy the result to `fixed-hashes.nix`.
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index e84f89cdd6af..000896d4ce78 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -30,17 +30,25 @@ let
 
   tlpdbVersion = tlpdb."00texlive.config";
 
+  tlcontrib = lib.mapAttrs (_: p: p // { mirrors = tlcontribMirrors; }) (import ./tlcontrib.nix);
+
   # the set of TeX Live packages, collections, and schemes; using upstream naming
   overriddenTlpdb = let
     overrides = import ./tlpdb-overrides.nix {
       inherit
-        stdenv lib bin tlpdb tlpdbxz tl
+        stdenv lib bin tlpdb tlpdbxz tlcontrib tlcontribxz tl
         installShellFiles
         coreutils findutils gawk getopt ghostscript_headless gnugrep
         gnumake gnupg gnused gzip html-tidy ncurses perl python3 ruby zip;
     };
   in overrides tlpdb;
 
+  overriddenTlcontrib = let
+    overrides = import ./tlcontrib-overrides.nix {
+      inherit lib;
+    };
+  in overrides tlcontrib;
+
   version = {
     # day of the snapshot being taken
     year = "2024";
@@ -74,6 +82,11 @@ let
     "https://texlive.info/tlnet-archive/${year}/${month}/${day}/tlnet"
   ];
 
+  tlcontribMirrors = with version; [
+    "https://mirror.ctan.org/systems/texlive/tlcontrib"
+    "https://contrib.texlive.info/${toString texliveYear}"
+  ];
+
   tlpdbxz = fetchurl {
     urls = map (up: "${up}/tlpkg/texlive.tlpdb.xz")
       # use last mirror for daily snapshots as texlive.tlpdb.xz changes every day
@@ -90,6 +103,18 @@ let
     xzcat "$tlpdbxz" | sed -rn -f "$tl2nix" | uniq > "$out"
   '';
 
+  tlcontribxz = fetchurl {
+    # use last mirror as CTAN texlive.tlpdb.xz keeps track of upstream releases
+    # TODO make this less hacky
+    url = "${lib.last tlcontribMirrors}/tlpkg/texlive.tlpdb.xz";
+    hash = "sha256-cDkhOIZR6WcJX4boS7Mv0bxJT63r2LjE4JHT7GWJQDw=";
+  };
+
+  tlcontribNix = tlpdbNix.overrideAttrs {
+    name = "tlcontrib.nix";
+    tlpdbxz = tlcontribxz;
+  };
+
   # map: name -> fixed-output hash
   fixedHashes = lib.optionalAttrs useFixedHashes (import ./fixed-hashes.nix);
 
@@ -99,11 +124,14 @@ let
   };
 
   tl = lib.mapAttrs (pname: { revision, extraRevision ? "", ... }@args:
-    buildTeXLivePackage (args
+    buildTeXLivePackage (
       # NOTE: the fixed naming scheme must match generate-fixed-hashes.nix
-      // { inherit mirrors pname; fixedHashes = fixedHashes."${pname}-${toString revision}${extraRevision}" or { }; }
+      { inherit mirrors pname; fixedHashes = fixedHashes."${pname}-${toString revision}${extraRevision}" or { }; }
+      // args
       // lib.optionalAttrs (args ? deps) { deps = map (n: tl.${n}) (args.deps or [ ]); })
-  ) overriddenTlpdb;
+  )
+  # put tlcontrib first just in case it masks TL packages (it shouldn't)
+  (overriddenTlcontrib // overriddenTlpdb);
 
   # function for creating a working environment
   buildTeXEnv = import ./build-tex-env.nix {
@@ -219,6 +247,11 @@ in
       xz = tlpdbxz;
     };
 
+    tlcontrib = {
+      nix = tlcontribNix;
+      xz = tlcontribxz;
+    };
+
     bin = assert assertions; bin // {
       # for backward compatibility
       latexindent = tl.latexindent;
diff --git a/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
index 33f4bf942bfa..1ef8044f26ed 100644
--- a/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
+++ b/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
@@ -27,9 +27,15 @@ accsupp-53052={run="156yax2q84naj394xzr8m7hfyl1j7pziw8d6rzkrjjgxs9p9az1j";doc="1
 achemso-69638={run="16si3krcn64nz383y2cpv77fka9xlc5bb568inr3xi0sckwnvd6f";doc="1n7kznrriac60pn7wnlnpm82fxj07gbnrxf7zfv4f8b9vj2x706v";source="1h07bjmbnkk0sr60qd5ml6j78g5hbzvw0pwin2npsd2fxx8q8hfa";};
 acmart-69721={run="1b47751cahm4cphlxa0vnvax69zrxcj1c5i8bmx61s183l7gvw18";doc="0757g2yzqikgfb997m8wd0w9rcqaar872qi7gz3j3sp0dayg6c3w";source="09ly6vm7kjqqqqqk00n843h6pns8bv57za7g95yz0x9s4jqdk774";};
 acmconf-15878={run="17l1kcwv6wk5p752lmanlx0bmh2py4hfxranapgbdrhjpis4jm9i";doc="1vyhkwqg0v3pxjnlwzwnmiffh6b3d9nrwnpaqjm24j9d2sc6cxcx";source="1n8cf6n2fdb88xmnj2m5r3cjz3jlp9n7bn1yr717fsp2ks81pr3f";};
+acmtrans-13={run="0saljj35agprvcfxbhqcadc8xbykigpcs50s0yyrrpra867gyqm2";doc="11vlw58hc5p73a3psadi9rcp9g68bnj582hrms497nmgjlmg2lz9";};
 acro-62925={run="1hzavaicandq6sqz3sy8hj5n3kvkbic34p8id2mslizcw3rmlhhz";doc="05iwf21y45l61fsask04pphxzzjn7h1al8n2wv59jkxyh8vy8dbv";};
+acroflex-38={run="0r0adr1l2ar4a8426w9f31rrj9pvfn2miik2mkfxylmhq6dm0z88";doc="1200awnag0zx7id6qyicfm1vlhjw4bnx1zfbmq2kxlvs6hrvrcz3";source="0dmbcsrxy0ijgrqyvbvfcx4bzfpxsfp2nxwjcgdg2mp1kr9yg6a9";};
+acromemory-280={run="0y2dms6hsy4cp04q0r1pn6gp3bzgws8j76nry4kjkx0dbsfnqnqc";doc="0qvsb45c8l03sxi24ffgjc57z8hnssnkkcl5fnrzwxi2qjg8n2c5";source="13j9lijvrnxp3ipdsk7bhcd0s7qqs464dccyinkf1d6ji21gkqda";};
 acronym-54758={run="1gq7j83gjzlfbnrnz1cl0lihpdalsn6ww6hqxdfxikm28vynk88g";doc="0zscjwg22s81awq27lhqs14davwbhf5y4zsl9dsq2135rppmmyvv";source="16dds23mj3ha1b64fxz2dnxk7wsrcmhpmpz0zgqda46vaab9qiw9";};
+acrosort-278={run="0iigrxv5ip69xg7gplqs4gp0agyh8p1vb6i3klrvdl2ndq2psq1l";doc="08pbmshrzq7h92wbbhl9q8pmi8zrxrn26jacii2s54xfmxjf1b7z";source="15aa8dy2wrkd8x3fmygswvim0pr3wpq908g4vz3kh59pk0mi3nxa";};
 acroterm-61719={run="0snnpamdf0qqqf3nabl2f4pnabpjxjn949s44lb8wb4lifndyj8d";doc="1ybgfy3x0a3dz5p2gac2w4ai2yc84i28vi6x0bq61ff3v74iqdhc";source="1gja9j0a0v22qqdqy5f3ivrwablrz550gp7nf20054cirjzgr6f2";};
+acrotex-330={run="0fk9h1agvc13j9x1p4i1h2abl7jjw8gbrll2418n5k3l31164vl6";doc="0fb0h0y1xpgp8g7lrb866z4gkp4aw852405xii23wzhkiqmvpyl8";source="1nd5njzbdnwj29w8qczvr79fbv9d1943xwvc8yf9wg9a24lwg7kz";};
+acrotex-js-335={run="0p6rf81295yi3fw54v1bjv7c73rvr2g7n6d9prwg9nrh69ixzs6m";doc="0vy4i8c2v1kyfk9hlhfn3yjk6l5jy67hm1z2xch7viyyp238j6k3";source="0bxaq2w89vrscc29lml39cyhspnnawpxr6pda40jqc4lx38aiahc";};
 active-conf-15878={run="1chi30gbr7xjcs7y3p2y8vfg6hany4wbacdm4drha9pa9m5sxqgw";doc="1css89hbdg8zgl7zf2x7vfgbl90x7bjvf0c0m0akjk8fzx936g7k";source="0anxqifjlf96z4vvr031v26s73d1a1sgjp8xv9xxv0kia4l7048n";};
 actuarialangle-67201={run="1cb333pky7vq83gfriza8afy17ag9lm81zr2f3nbjz4vrk7sidqd";doc="0bwyj15r2bf3bqc7y0dbz03bwccwlh9ygcv1frnq6bc758rfksb1";source="169m5msyy0braf61jz721isba94fx5wxinzfsr2yz9hs6ic62dg7";};
 actuarialsymbol-67201={run="0g8vm5wynrlj0764w7l9wfx2zw6ir0hik8nv8djlc96qlp8cm80r";doc="1kqfn2c7rws75yk01962nx2ra94vfh2j8rnfqk7qkip45x7ya172";source="02s6fiv0i0a1jzx4jkbv18rbmnld4gzhv2dfa1gijvzwzr1rpvp2";};
@@ -44,12 +50,21 @@ adhocfilelist-29349={run="08fnrvnbrp7534b56hn8w0nm8pbgjli62v34mkalp4qkfb559kh7";
 adigraph-70427={run="19wzsa84y7a5jbgbyj69frfqd0ahi9ha7sszppsr5bmh88gbnfby";doc="0rr6sbb34d9nd1ni86s5mll5bjx0hinwm52gqiqrwqwkr068djcn";};
 adjmulticol-63320={run="0wjqjg46gbf44f2x0xf58b3f9bxfkrh21m85mh1xsd5pxdy116fl";doc="01r00mf8skd54xgzqjicl4djjzgnf5fdw5hcbf9p5ixx1zw1jq7l";source="1zyq1r0y3amkqch1lif0dygif0sgwhypscqdsqml6ik2ziv2alzi";};
 adjustbox-64967={run="03fqxxhpc41zkj8g7dwd4p3vs9c0qg95c6bdwwgvn3xkaqn6amjm";doc="11mldsmmp1mcd5kya8bh2zmkgl01ysswcia1lips3vjfiqjp8vp8";source="0qzjxslq3bni6iancxix471sl6455syp1pglnn7xa5lxlfl43ccs";};
+adobecaslon-52={run="0sp3x5fqac6iqjmp4fhvr6k8s2qw5rzxlv4c6dvfdbskwdpr6kgk";doc="0w9dbzbb2sx2n71jhy9ng8ysm7kihcr8v16v7zwgkw8838bkhpx4";source="0irwhjdgbi1p4y2vs761vws17gppb5g6v7f0lc6j9hdqzxhb82bz";};
 adobemapping-66552={run="1yvf74mlmxmnq9m0wvda9xcna8xnn382bbrzizzjm5w7bk8c4g98";};
 adrconv-46817={run="1wx9a00jky9v8xmjhrjlhbl3kcdxh1n9yybpsr74g2vw4bwdyr70";doc="1ny594a3dvx3jba0lf72kjny60ix6hnnw8gj479ccfj3gw2wv0mp";source="1cndbrbw5hss1qi7z9mgymqrcmvlhj8hxw16qjjzch85xw1nrwzg";};
 adtrees-51618={run="1j38apxxk3klabxrm9kpdf6zbmiqb17is5yqgg1a4576n8paqg4y";doc="1851rqb9gs1wf8wl8f7pqbnxgpikzxzw1n5mg5w0kcwd889g17yc";};
 advdate-20538={run="0wgr84y3k10g6622sm11c4m4wxj73vpklf5i5gnp14yamwi19cn8";doc="0hyq7kn10ajqabmz2r363wfpdi71a9zkv6yr30s9lda0vy5vz4k8";};
 advice-69283={run="0p76w2fj14908vfajmsjjv4kh7d77vyd7x24zylgil07p2s1i86d";doc="13hngcgkihzmam4fc4clkb49a4mzy0ip6vxx06b4gykzq8pdvkkh";source="06bfcx1pv400zk5lyz9i8pg4i8kax370jby6s9p10p91wym2p67d";};
 ae-15878={run="1nbhlv1qp7z8j9bhfrljmpjlcrl346z1r7f4hdxijdql0wxs6a8z";doc="1qgq32xw5micjri99zmznmq8gsli6y9fqdi2l7sv530ri9i7kgxk";source="1ljkgb4qj0wa6yxddx4w8w15z0nw5vnyh0cpzc4vwkc0m03xbrm4";};
+aeb-minitoc-242={run="11wfl695zqf2661dzi06p07qbrqs8384rj693rv7xn64zjdjmyg6";doc="1yjwndyh0091a52n5n37415d17yhsy0clrz1m95q0jx7mkhf5b5f";source="1xvq7glvk0lny6z8p73fmzsvbzacnz09s1bfh2cvqqi869r5w7zy";};
+aeb-mlink-286={run="0dcyvdr84zh17k474vmibhdng06c9xx0jr9h9ycprywc4wmvgqjm";doc="0xblynyx6bwz7r72fl1nsq46z2a12fr4anrc3j091r1m7q2jni6d";source="1riclwhw1hlbmgdbabk730c74alc2yc9vl6gwzbnwqyyqd55dnbf";};
+aeb-mobile-115={run="1arskpkz9gdcsygyn07jvvrh6spbjgpg529ymrgj49dgsvi99fxb";doc="0yz8vl00pk0wckl1763xm5faywyf2k27b4fsf0ggl0mh3pqgf16v";source="0wwq06ywhnpqd367nvpjy8fa28figi0829j0a9h9xxld1zsnrk6x";};
+aeb-pro-336={run="0v56jwi66292yng6apy81c6f0x5x8d57jqmklnp9hn8nkalw30fx";doc="1cwmpz87p82nmi0zq66xnzv55qckpn0ysl7v99r33xiq8q817vzk";source="1x2psggyhxhp3yvgda45vjl5cpinksdb9yflr0li5v23594i2wlf";};
+aeb-tilebg-116={run="1rpfzdrxah18vbkp7mdfnay94wcr33xs8m2ssg0bw5qhzhfi4yb0";doc="0zw9vl7cmhwrmhhqvn8ndfhpbdrgpky3wbpp12f71954mpidl5hg";source="1wfi607xvyf5sfsjig0r8qfb6n408j07fnvpmb8nv637yshjngv5";};
+aebenvelope-112={run="1cnkq9i0mqvk7i3lrahyannixdnwncjgmvn22vzp4872qdkz0v2a";doc="071cw9mqiwzlzcph5ck8c9rv25lqj07wlzni4g82v9kr7ih4bli9";source="0y01h1qanbxmsyfjgsxid8g70n1lwfbfc3x075hqxk8dg3xb11yz";};
+aebslicing-47={doc="0sdyg1s7k5nm40dq8hh3pd2bpzzhcbab5rdzrd19igxmw8jiqlxh";source="0ph8cbr60bcgfrdhnjvhmx0aqa64p4p4aklskxnzbjy87lx41npg";};
+aebxmp-46={run="048j7vkgik2d0z4h4kx5air3wn18904zgxld5yzsq6m24m0mjqly";doc="0piqaksbc05p4hx0wjd9fszra2m605fg8jhmifdrwxif3y9jhln8";source="11pskwr1vw7pclx5kalj8k8lir7w7g0ap3qgd7cjpzhd7fsmziq9";};
 aeguill-15878={run="1klri7b3isxwa9lpc2j857y8r9n9x1av865jm93ha6nrwlzqk7a3";doc="09lcp9in9v7vxck9kaql008qmcvba3g8glbm6rr5iag7nn2vbvj6";};
 aesupp-58253={run="10yd16v85zbkzkxb17gr4kf4li28ims33i1zrkpygbdf10nclxcm";doc="1dydcjdz57kn3gwb3pfm4yp6hr69pyqhy5lhm9pnlcrycvqsn8qr";source="1s41gd7ansh80z6mmwwha7pypaxwxxvrz3sdfj24pa5b2agprq68";};
 affilauthor-68996={run="0xrnjg386xpa34l3n26myqkx2cjk06hmj4wnm2yz29kyj4n8fjsh";doc="1d0fss9fniwwn1d8cmvwyjj6fvl5s9jvmgclh6da7pywdw5xgi3q";};
@@ -107,6 +122,7 @@ amsthdoc-it-45662={doc="0ic88gs89m3d9ys40c4k7sgx6wy82c8isg2qkmd4snw5yms6fpaz";};
 andika-64540={run="1bbqdw8r2l53q9870mnsyaiq0gfy1ac808qqmyrzqqz4ai41zzgg";doc="0ajjaqdfxlvsmpr9bjmdkzwbdbz6ahxfw1sj1sw26r33npy0c5bs";};
 animate-67401={run="19rq0pca3q8kv1f3qf02n75326ngjxjhk4hcllzsl5p1ngh4vw8b";doc="0x991qbaf5n8bv95yc1k67rjas896ci0iki62yl7icfbmcbz5hd2";source="04bblj8wxx9xg8zr6b8jzll5v69vdiz3yzxcdcm93j6zsxvw7bai";};
 annee-scolaire-55988={run="0lwc36v09a4ji5fz3pq9939jm39729k0k7hha4kkk20jc3j4jnds";doc="1f0qc5qvsrnjddp1kyrcigd8is2y9nsxc9x8a215p5xds2z5gc30";source="01mga2nif61mpkf7ifzhsj5pq7wzm2imlljap4c6wcrzb9zlhfx1";};
+annot-pro-146={run="1qmpswlpr8m618fjgkflvv12qhyhp05h6js8l115vzkq4ljmlgf1";doc="0pz7wadkx14wibjfc5jnqmjfcsz47vhvfda6z7g0lz9615fpfb5b";source="17jms4bdpxavxpwsy6hym4n555nz2m22ndy4ysflq40vd19s4bn6";};
 annotate-52824={run="12q3xk08ycz57vsrcr2glk7y48w8sbc4n8lrqaicd46cxfd4jdqm";};
 annotate-equations-67044={run="0lqi4b3fkx9bijs2ddq479bkdf147rr7j4zwinygs2k1fh07yjma";doc="10b54pcdjl4ca36wrqc1pcxa7vp02f1v5i05a40iawfc884wpcvq";};
 anonchap-17049={run="0nz53v74sigvlb4dhgk5qcalw7nrc1vafbjx754j3gfyp2ilaf1j";doc="06khbq6p3drxsbjwgkm1sd163f7nl8hc52pjsm55g2vknib5caa9";};
@@ -164,6 +180,7 @@ arraysort-31576={run="00wbmciwdnafwknxxrnprxj4xvs24xxwdwmn5y5xh1c8c3q8rn09";doc=
 arsclassica-45656={run="13fql9q89zkdhid841hwxyrdbj6bd692lnc52d0yiibrd9gd9f4a";doc="13cqb49296wzph7msrhpzswlyknvhrjaa81509l4j4mx1snxyk4b";};
 arsenal-68191={run="1pc8k3zslxla2ngz29389l4n9ahcbp2m4blydpg2bz0qhs0zqapb";doc="1y86inslxi4y33qc5p7x3gbx3n4d99n3dpzq0ap9ikrdcxgwd0ds";source="07i8ynjbr0w8kp1f3pm65hnx766kxp2bqdps1ln0qyzhk2iidppg";};
 articleingud-38741={run="1ydj9dysf2qgk36ssp8pdr4c6dh5iw27kcw4ykzkx22ih5an0n01";doc="0mkv9fq0hixkjf40la5na4dh0yqi3adgr8fyi1x74sbyi78gmfhn";source="1h1w0fxa1cyw5d943mg8na7hxwyq2ki40gql9y0f7fdx31faiavv";};
+artthreads-285={run="1h8av39jcw0b6kyn1ypxxmf2cb0bd0ambk24rjadi5qqmzm9d9wp";doc="12cmbw1zdzrlmpjf7hfhsn77l911y91ydbw5grwrvssnhm8xvkms";source="1iw0dn3jycyai4w055vdmsmf8wrz5l0wrq6sj8q70vwj3p66f2wn";};
 arvo-57213={run="0i9x668hjr2b6brdysl35rxgjji1zdsn6wbf21ql0xmn53frk4ic";doc="0g4lpx8mra2qk9c1qwijilscq48n5n252m6s0hxfraj5rshrhc1j";};
 arydshln-50084={run="1f2y02l7fkhrc005ib1s94z0yxgql2m515zy3mlx6ba4mqadh9c8";doc="0xw13bdw67n2nsahi85bvh5p1xrd8fpb1aj79vss9zgdslzb6j4s";source="1xhnh7jw0sxy6vkw31gcxyxg06dm7bgw0njsfkailbxgndwcp6zs";};
 asaetr-15878={run="05ff3l9qhk7bc2k2kk0acpyy4fxdfh3crngj7lgnvwbxa5wh8dn2";doc="0whp9d9pas44j775i4vn7zh5ss0yr4q5vbx51kz768zwgs5x8222";};
@@ -296,6 +313,7 @@ bangtex-55475={run="0gbjmkkidm8xk6hpkd0i0b778my5xf7hfwq3fdq2v7ca39bii0d5";doc="1
 bankstatement-38857={run="0r9yfjq0m55bd973gqvjpy3qfdhwglwm8zki37ppj1dvca7rzrbc";doc="1qyrb00m7rlqkn77hw6sb3r9b8aap2qj13ni3bwy4qv2s12sfmyy";};
 barcodes-15878={run="12gzzkj2nkkzw4q6jw0nvzil67f83myhwas37s71dnpqm5n1yqdp";doc="0yzqllbvdmymqv61mc740hwjz76m7sncw4mkvpld1i9kv48f0nvn";source="1m9mifdmxc07rmlg9pav8mx856jg1g2jk48hyxkd1zs6b8za6ani";};
 bardiag-22013={run="1lwa55zrl4pqyvl754j4wz076gn9rbl0kfchad5pzhckm27vvp6n";doc="1q3ng4j9g4bp3vvbs9d4md4296vi2xhzxji8nbvq1ibkzbplgd01";};
+bargraph-js-238={run="1nl642v35kmjkjchv6j8b11266l8zcrvxvc0vkls3pl4zq9i9n6v";doc="0n4mni81i2h061r471hj4kcnbgcl4dcc2i6v6aaixxklw8clkcxg";source="1l4c0jvkg2kp284hj1lknlg02jb91rjr8101jrlwx74g9cjpjfnp";};
 barr-38479={run="09pzipw0qmsh0p5y7m63gwvca92g09r8pq6zhq25k62x3s8y6a4z";doc="0w4kvjv2zbsg5jppqky6yx0wr7xq61xj2gk5yqi1mbbagnra72rh";};
 barracuda-63708={run="0qil0n2f1qcz2yrnb6g6w0g6ankwpb76hjybsn12ij75ihbiy9m7";doc="0sknnb78wbiysvz537i8cay2la499y6xnvn5q5xb5my5pxadjwdq";};
 bartel-chess-fonts-20619={run="0xd51ighrn01kwb4n20dsvrjhh7a0y31py2mfl1dq34v8l6yvn9l";doc="1sjwli00iffizzwaiszwyd42aya7c4vz5as8k21lmk054x9afjpc";};
@@ -670,6 +688,7 @@ chemplants-60606={run="1q7pvkkr4i4a1v8519a2ysrhya7zgri84is4c4hljqiqqv8sx4ir";doc
 chemschemex-46723={run="1xs0vmk03pmlw7hcnm0llgq7gpg1wlack2k3cry0fnw8jqi6ls8r";doc="1gz7sdykvl3s6c5l1vhx2zyjljqrcs2h02s15nly8kjfcmvcncq0";source="0wkrpfipgl4yx3d5a5pvfrsxbp3dh9wwm0i34z2y6cra8xd4m58v";};
 chemsec-46972={run="0rl9aqh35pr0pr82vaq605ii09cxk73mjf3qs1dwcb51hjz51f35";doc="1fh5fplxlkzcly15kwzji7ym1ri8q33rs9k6wpbszyr2przn52sy";source="053j5riyl07jxzm2l44ns7wyck2y0680p9p73054szd859q86v8h";};
 chemstyle-31096={run="0a0sd2sv9g68alicfvm28b13kdipyrlck9ipdb3ybjjsi8fn99fg";doc="0gdvvkfjbzf0kdbl5f4j30cvddfbwiashz520g7kpkv460swvz0x";source="06ws8xqy1y609hzfc90l9zn2i1h3a6yq2hxcg1bfsbsqagh11rnz";};
+chemsym-29={run="0lw3n4sh8ysqd8lpyd2wbqa51m2m68xxfhqyyjjf0dx445b5m4v8";doc="0wf7gy3gc7cs57fvx5dqj8px86avdda51d2kp6wlvnq5yj716p9j";source="19arrv7bjmfrmyjabcxz5hx59dmqh9p70ciwds1b2hbclqmmbp9n";};
 cherokee-21046={run="1h8q9ysfnwdc29kfc6yj4545xk8cyncl9ns5a465kh6li01zw5i0";doc="0ijq61im5wsv64qibwcllc2mi69d72915c5qjk0dcnsn7k823si5";};
 chess-20582={run="0r1danvrc979bbpcka5fdbnmxwiv54inxyd4rcsjkz6z03srbwvg";doc="0h6zcs8g6gg4fq0sp2s6gihbyrs9kkvrbqr6pdpb7j3fkb2jr9m2";};
 chess-problem-diagrams-63708={run="1hlbyxnx8cpsxv4zy9rb3f9z5c84szf1szxr6qm312p4vr7r0mjx";doc="148l2hjlifq04wc0cn04cx819gfi2zjmw8k03i98k6y1rbgi8bkm";source="0ma0nqvgkn7a9hvzqv1i03m2m02b1gdhy534jdsa6l7mqlbzw70x";};
@@ -716,11 +735,13 @@ cje-68656={run="0v0pya3nyj3phrgy0vrh9psbgawp823li0gvhw84pp9jg0lss6vc";doc="0w5lr
 cjhebrew-43444={run="0my3jp6pi5lbbhn24jn07gx95laq2p7fqk88pwic7wwyji097vxw";doc="09ldma056ipsamrd558z24k63p187ziw2bh8qgy4na20pp22wj0g";};
 cjk-60865={run="0qdvr0sq8v0vi1vy8aybhrk7fnvlyxz9x9m63npa3nfcffypdv0n";doc="0liy56875383hjdada5bc1ni6w6ikmzkf5k8qg91l0hbkxxnqfiz";source="02bnfl8hydbb8wn2d54nrd6v4p9yrr4f6hkinyil5jnfkq9mryyc";};
 cjk-gs-integrate-59705={run="0w396gn4s8jlaz95cc3dzh9xsjiywsxjf87qwaniyaihssssl4pn";doc="0a4m7r52czkxp7j2zd389f5illw18dngdj3rkd8b9qlp9c4bq907";source="1h788aq405c44alpj85lyhmlnvdslc21n6h89vx5dggdfypbq18r";};
+cjk-gs-integrate-macos-293={run="0zwqrzcwx6nj85dm6xvkcw2yy6w2r312z78cc40n234jksmyijmb";doc="1ydz7vm9mx7bg1d29nbjwbqsa1agd2xddajkzw1vb66g90dwnin8";};
 cjk-ko-70332={run="15rl516bdcr5b60564f5sz3ab77hvx7yb1m56fkz5ap17j02d2ra";doc="03kirb8bdh693r6r421psa580an6hwdmf8lkvascgf2iwd6rayn9";};
 cjkpunct-41119={run="0wvqmf60gjm5m7fcc2qqz14lfzxcrqci3lrla96hxkqnqraiyb84";doc="1ja16xaqfg5158155flfvayr39k7grij13r1r89g59va53mpsgrk";source="1pn85n7n4fp2p5pq3w66kb5zlnjk1bdz7fz4xsa6z31d5216j39b";};
 cjkutils-60833={run="0wl33vh7pcrbyvxy6bfcjfv0xnawp4gb76cmq2304n9mp2w8dg2h";doc="1kkb1lkni0d7mb5hcnwkpwbyz7y9w5iy0z6rgm38lnkkm2wjhf7b";};
 cjs-rcs-article-69006={run="0lg0d2igpd1dbm2cd9irrb5702mvpscqf12bmxn68y778wym6gnr";doc="1vvm9nzrw9gidvzg1ab7riyxs98nxwm50kd0ih2zls8q6xxzy6bf";source="06wqrj29gf376mxpknzb6j7aqnnx9b9gacdq1bgd462spz7p8za0";};
 clara-54512={run="19g2vpxwjjc3y88ghw8yv0abkm69x6lnjj4p1cqbdjiyy4n83677";doc="0dkqqps72wws7dhynan243wf86gxn4chn1v5iiishkar33xvvlzp";};
+classico-15={run="0dfr9y8zx30cn6ndm6215j0qnn4h2g48vv8l9v40cshamgfgm4pr";doc="1r82byzpisx59slzpd53kvdpfwkxamzrmcq04n69qgmixsz3qmj2";};
 classics-53671={run="1l5p09agmrik9dkhwghjg8qh407bjw5q9hviykq7kf3y006dpzky";doc="0xp87xj7328ipwq0l8xgxn2baqm9zmp8dqyhv1iy68k9wgqr2f5w";};
 classicthesis-48041={run="181s8s8yk6y9haxz66ks1v6wwhpff2vs7lxrc8kshg1mn26bya4q";doc="1nxj2qflzs40mwnpd02bnbnh0ndm8rx12mr1vyyy6v3sc6g28yn2";};
 classpack-55218={run="045fl18pbqs3rxjp05mcmzhrqs94xgqnim96g8mij5v82fc7c99r";doc="1875ak0yjxlvsn1gs97np1vhy2jr2yymjxgr72p25g548sgi64q4";source="06r1kpanvp3y43jc8vrskba6qrsi115akw7yjal528fxn1lypq8n";};
@@ -765,6 +786,7 @@ cmupint-54735={run="0y3pf2mbhxhn67skzy89850fhn17xr0b0ghcxn1ayq19qr66yrj7";doc="0
 cnbwp-69931={run="02anv8g5zcsvxi3yqf5jl8061awszqh3gv7br7gjg4c9c8brj8y3";doc="035zm4hk84vn98fgxji8vrmpq7qih5771j6l54ij7ff4gxdal0nq";};
 cnltx-55265={run="09czgnx6jqn856sr0hg5j9azaxc4i22yp1dz95nn4s331khl3z2a";doc="1ly2cl3srazzynhikk6myzsfhffz3k63ddw2x9sbnvw6j7syd545";};
 cns-45677={run="1b9hs7svh6zm22vw5zv6nqmdnmw453xv15gl5bgm4n3f1pz757wv";doc="0zdjgg2njgcf35jvbhkfgiv3b9cccf7ds8d50ga3v1ia9i4h9xq3";};
+cntdwn-45={run="0q2wmnwish24ds6za9x24ybhkk6b7j5rrl57hxy66bwyxxp8bi7p";doc="0wszch0ci1fbq33m3ih68fcrq2p63k1d399537253zwwzjzjdirh";source="03vj4wj486z0v8cnqp20zbcv1fphx1kidy6ag0zf5nnlg60haaqr";};
 cntformats-34668={run="0mx4rgzk4av74s906andw0h9ga5zl2c3ip0vi4q9349yj643k2q1";doc="0015ynn7mw1y8v14qckbqkvb1fn5xqaz7rcs6gid1n19f1qsbh6f";};
 cntperchap-37572={run="0g7211nljimm9a5fvry89ch4nf49xhad9ka7prdmlpj87h9ygas4";doc="1fmq2r8ssvp99ykil3aak8w301qvh4nldsph389m7qar2pviy1sk";};
 cochineal-70537={run="09bhgl11ps6zw62y0jvh2pfddxcgdc92scv9irpxf2nvjlyy3wg4";doc="1lg1z4nlw3w5hw1ivhbbk44qg42m8s9470d64pgzgbgfsalyx4fp";};
@@ -804,6 +826,7 @@ combinedgraphics-27198={run="12569y2i0q2lbmnwlwjfc02x0drpa3vcy58wbch4j2xzv1cih69
 combofont-51348={run="051xpkjszw281gcpacc5s6wpbvwx66hkbr5fpg72205raa454bjf";doc="076niz8w1i6zwq1938iplhcv41qfasqhw8darlr84fr08d3hjwl9";};
 comfortaa-54512={run="1kfxl806y2g6axx8csnd7njyd0skxx1gpw7fm3paz8yrzvyyw89g";doc="0irfhf9qw81m9x03nybk7br1nrsk4gx1dccd8ay7wd3sgw00kg0a";};
 comicneue-54891={run="0w2jbwfzfhbm5375852zv9rqih3p7grvi0s79sxr6gpzh7iyvlxr";doc="0wr71zjk337h9p38nm67ga8js60vqyqfslwn7dqvzg06p0741bfk";};
+comicsans-147={run="0665c1c176cnzl8fy17h3w0xx7gx45qgzi0x84g9wq1m3fhhfi5z";doc="1ds5cgj07ys96i3m8slaqsdw8zxgw0lgcf9sjx65a5cv1m0cixxp";source="1lhjbdjpg4k637j2sw9w1h1zqpv8hvl23k6cnwc8ycaayyi4fr00";};
 comma-18259={run="1xaq59fm295wwnpls4qfw364qf9iyg97xhsvglgnnx8w7ydhr68a";doc="0g8jpwf1ilkbk59p4l372is00qwhfbsf8f3db1mxysmlxyf0m535";};
 commado-38875={run="00by3sskyr1hfc9wqazn2rii739bhl2fhlwwp83h6wx98h51rfx3";doc="0mk7k9gyv2xxd3l7m58dsirk32cn7wbmdy9c0nc6i1jyfpsfhmq4";source="0719a7bp07vf5jgx00cjdgvzfnv7wbxrxna2bdjjsfyvipyr4z8a";};
 commath-15878={run="0k3s00r4l8bypv1166p8jkdj1wrx4ar4w0y1fggmpzivqicc02g3";doc="1n2929g5jhkrrp7fs237h80571m31dd9x0n2dhnqfgynnc9vasrd";};
@@ -882,6 +905,7 @@ courseoutline-15878={run="0mwv6bslzgm5ys4gl32mxcw42gkpzwkzrvxk6934682v85qi6f4k";
 coursepaper-15878={run="0n8gikcli14inz5q85n6k63yg6dczlpi837mbxrv5552hqzpivwv";doc="1d8k6yj45x0wx790y46b46nhjb3zvv2ncbkhlzckq71fsi5ayp32";};
 coverpage-63509={run="1739rmdrj07q8s9xpxarwwds13hciyv3q41p18cm7md8qrdd74xk";doc="19hw1mx7ghigybh23b8v65y0zx28p9armynkw9s7mgpbsq0wld32";source="0spllq6j5rxqc6a96x0dx3n7skm4gqpp6fgas9vflywiw6i5vk75";};
 covington-69091={run="0imdahq466zkhjnxgnygyq8s3g2k8qanm8v9k2z2fcp0hjwz2rkx";doc="1qlxm07hw1fbch6acl9rslqsl1vh1h5sf41qpmnfkwy654h3iqv4";};
+cowfont-23={run="1ikrs7myi02npw0s35x3lavjhmmdj40hikcyag186mkfa4cavj9h";doc="0gsjiyvaf9d5vrv5gw1qviw4xi4b7g5dldh035cm7p6d3577syj1";};
 cprotect-21209={run="016z5zz8njkk2cra768jlh2s9l3r4wmn50nk3psmk3v0i0cy0197";doc="1wjyrb0z85yighkw9a1pxxwilp31c5fjra7y07y0v1z20q6g3rlm";source="0lrf75hvlp6jpwfppkj0dwv7a9q51n897bwrf3gzwswb7icvqnf2";};
 cprotectinside-63833={run="021581zdl2c4j6crp9cnrnvxpwdx0jhhx5ab2ax7016hzsxff8la";doc="0m7hhy2wlagymkq0ckr6yhiav02y7b623gd47wkk75f48rm0lbdc";};
 cqubeamer-54512={run="1r63ahd6m6ll0phqaxc02hnbrf3f6xjdghrhn7wdqxnf8n9k34ff";doc="0rgfjw69is9i06blv1dr2ki6d8lgfwg3w57r3620r7yffj7z9hpy";};
@@ -964,6 +988,7 @@ datatool-52663={run="0c4f0byqwfkldxc1430qixy52xsidzw8s78igrxxrqhvvls4ywh1";doc="
 datax-61772={run="0sqyx1waaw57v6qfh9q5mcf5bwz3j4v4c52x7dcnh7zh37cq6dmj";doc="1kd6qjkvdi3bnkibihzfhcabs3f6ik2bsqhg609qnk6c5cyz08i4";source="19va3a8b7f1l93b6ky1b3li4y6fhxiycg6gjpv9i3vyjhc0cr0sg";};
 dateiliste-27974={run="0vzq9y9ilc6pnhg60psvwsand6sd4w5238rq3xhwnj2nq80yi38s";doc="1gxjc45zim6vykmskmhrhnkviw9i7la56d2zfyi89c5nyjbry5a2";source="0ks8aka4km6z6xcn6sihsff935z8kg74cyf3czk31wmr9qay4yq0";};
 datenumber-61761={run="0jcpzz01g8n8gxl12pahhbl0wi91in08vmpwf3lnwz9cdsm2n53s";doc="1h7nm009as764cwkdxy64zh27qwwsqlchzfd2qd4wx9gpvg3dg20";source="0qsbqqh4lm075gfv9bjmb795z2awf78nr66lrsj72p6z8wa01scv";};
+datepicker-pro-139={run="0js777v0p93q89qpp6g60qw4nqszq5insizxyby19n7arz4b40hf";doc="1xaalwixkanvmj7d01wwvz6gc0zi6iaw9m5751v7p89bnc4qggv6";source="1gh00yzgvl9xg5f5xhq1r1pin20azmawfpjsgy3k68phx39lmglz";};
 datestamp-61719={run="0gwmg94562bfc3apjqkf4bb2g0diczdc9ik0dp2i7ha5kqxvczpr";doc="03a24ssl9x33jw5vqg2as0cvrjq9llpdr0qncyxl7i03mfpiwyy4";source="1byhi7ka2qkzcph85ba5kzqfqakqpw8abxzvf50cddppfcr2gc52";};
 datetime-36650={run="0xwh0sl6x8fqvaxahh8356dfwqkzk8g9dkxyaax5gz8ar9p3xb6b";doc="1j8zlxbyqpdrwm3z4pgdv3gz2firffk8wwr3ih1vcgn7nqxkcd78";source="0f644wc3c6zx6dgdam4wh6ap4gzzf5qn02krp90hkqmbrg080zxz";};
 datetime2-63102={run="12854by3m3pr6j7s6zm8inj2panr7c9h3ngm19gzybwy7cdb34nq";doc="1pk1k3rsd9h5csnmnhlwi73i6dbwhlpqmf5z7kxgy9czmarbfg56";source="1n60n0i9iwh8qyhv78z4d2afsfk04k912ixjciblgnik1gnd4xjh";};
@@ -1047,6 +1072,7 @@ dictsym-69720={run="1n55cpkm687y6p6fs98d81ivvryr06fahh9nf5bvg3vvmd3rq0v7";doc="0
 didec-70237={run="1fqcc7jb45w4x13689llhm2rcqfjclrw5inp770q4sj2xsdgfsnb";doc="1vldv0j555zyk27n37y8p8n9l4xzp0fv060xbnq1hjsy8sjjwm57";};
 diffcoeff-68838={run="19rrh9zzjxyd7hxfawi65y0cnr1ps5vzypk60jfki8s1bbk8l2jv";doc="1ximrhl7m5in95mxlmk7dpvja39sjvxz4awzr3vwn9w11qkhw0p9";};
 digestif-65223={run="01hym4d6vqja4hwnjyvs0zs0l2fzhdap0pir7cz7wxqnlcip6hl2";doc="0220wkv0w6zp4ggnqkcfcq388f42scywzn2ah0h9yhccgdikd52h";};
+digicap-pro-118={run="0cnflz863k4v76pmxfhl2p35a9lgh67yggr88gp1k0dqlcyahz4x";doc="146bjwzzri5pkslcihlbfb7wvv4qhywqmjx75nic25ildsf17xwc";source="11qbbqnvyfb6467lj2c5vl353nniw4l6nlvsvr60l6xkwangl2ki";};
 digiconfigs-15878={run="1irv3jc87bpnc289r5zh7pgfdgk4bvfwbyv6666kyq8f8yl7m1kh";doc="0fnibq45xgwrha5vfav8lylnb6p2i0brd2k1yp8jm8id6xdsxmq8";};
 dijkstra-64580={run="134qfpb0sqyazfjyc7mid1rydyszc6gpqms787vq2fd2157zksz9";doc="0qmzrdzh0704s97wqwxj3wyg33rbbpq0mmq7hdqf8fy0vq2v8hh4";};
 dimnum-58774={run="0mrcnz3s214a4yxljlbrzpqyrsjlh8gd0llj96wsirlc1kpsb3jq";doc="13j2pbbpsnd70gmn3ap4sad4bvbwg3r00ix9s1m2kvx4k7j3zwii";source="0sx3y3g7jn0dbbfw3a8sga2fs9pz9710jlckmc464a5zlxmcyldh";};
@@ -1065,6 +1091,7 @@ dlfltxb-17337={run="0yql8krlb6cbi5vhds9s8qwy4010vlsi3szbiqlzrby82bnfpxnz";doc="0
 dnaseq-17194={run="0vsifiirz1mwmjnav8k6m27mm5qsn3iw01a9c056p4g4ji8w2v2y";doc="1n05sb0yvq1hm2wa5vdnkhr54fgdkxv2s4kd8dhzk2zqx6sdv4jb";source="07vdyylb7j94sphfz6c2szxhx7l5swvyzly3afky69lm356988zd";};
 dnp-54074={run="0jlvb0nps1ij4sgbg3clgbk34p80la1fhh9zihn9fhl9nrqk637r";};
 doc-pictex-24927={doc="0fdvqhkgi5j33rx0r4fifj69f4smn5w0n99vx90a3fw15qzxsg5y";};
+docassembly-329={run="1wwkhmhclggbd178jmkf44djlywjq7m5n0q0wdgxqbhihd930i15";doc="0xd6wakxzbpc6qqi2lf0a3p31a22k38y6l0nhk9bgyg6yz0ikbhx";source="1ffc01k0yw9rivns2i6rxjmw4h7hmyxjdzc2zp2pp3bqkvk8vfnr";};
 docbytex-34294={run="19f8kxa8pb7ai7npxxavcw8hbsskmnchi7vynzkbd0imcjvay476";doc="0q3by29jmymrf4pirwmfqxr6bdglh936yb1phficxlpm07ibp8mz";};
 doclicense-68441={run="1qb8r4lwjqzwv46fsqjff8l5zb1scjkq34pwnsxbymz1sl3iw1ls";doc="0isk98wcs93labxiygbf6hg2794l7m2wr8ck71jafd6by8x7l1mb";source="04sq9wrsfgg3s51k853yy7vn5yp292d2ii0ww3msrqnlpknvim7j";};
 docmfp-15878={run="13cxjhbafm0xvnng6gc9g03p4j79sia7jvygxmphgnf7wfndv4sz";doc="1j2b530wcpr8252lcpmy0c5w83kqbi9xzsrfbdngi1jmkfy4nlgv";source="1w8g6m2whza3w62ngsaslv7h2x7asijznwb9glx6g2vjv456sgf8";};
@@ -1092,6 +1119,7 @@ dozenal-47680={run="10ghknq4nnyvly55mwcisb64cadb0afmsqjh8z026izs684rbsjr";doc="0
 dpcircling-54994={run="11qhxh5pgjyc98hnlbq8hfsb77bavs0z3yjx4809z6aypah5cd92";doc="1qrx0pnk1p046mx6nzjwgrfxaq1hmdgalqsp3cr6d6zgqwzsnms1";};
 dpfloat-17196={run="00agcljhzafzhbcfk1jbxaxyc3znwxd1j1sdhr982m3s1nd8733g";doc="1nydmlbk1p4gywq0hh7jnvd9hs9lxl73khbpi4zn5j4blzkb31x9";};
 dprogress-15878={run="1sz7msvh7wyf5k8ag857lr11dqwf12p1wzi6kdkwma05i8wwni88";doc="1s356ffii215bybc5cqg91gril5am5zzh5w4s1nf875yl4yjxbji";source="1f7ym5lr0gn24jaca509hbhg9xr5mhbr5wgncvvf937jmq6w2jxp";};
+dps-276={run="1bbbw9h087cxq1i56mc5kwqifmffv1kbra79kckrlwv7dlblx475";doc="0y4mvxxhlanzv4gg49s8gcnwyjk5nsr74fz8ykf2igjm2sap2n7h";source="1mfsw91x4sji2l74zxwpr7d9k3kkxx02fk01h92l23brp0yx2wq8";};
 drac-15878={run="0p8li8cln7674zd40w8x6izn2kf63wsxpwg3dpbjnp5jccifvsnr";doc="1lhibs5s6h0a97ggjkp1i8j02ry9p0zdq6pzjxm4ijx3fqj1p3rq";source="1478yizwfvzrpi50k3fxbs9vq7g39170jdh7l3ynkbq0fkbssxhd";};
 draftcopy-15878={run="0fxh7h37akz0s33vjmnzxjp04m7ynb0z6650p5wd399lfg5bi11k";doc="1z7cjzk75d3gwcb4dgvg7a8jl9bvzqnc7zn0ginqcl0aih37yg5j";source="11gswnpz0azxb2d1clmpk9bis9cijsd1hajll7jxm5fhnk6vigfn";};
 draftfigure-44854={run="0dhjlykc6p6jm6p0s0h0d74097ny29w84ns1pxbb7f8iwr8hhkvf";doc="0gnazf3bmbgnygn3pv0lzrlrcic3j2yfqxq1kaijkkhsr9w57jy9";};
@@ -1162,6 +1190,7 @@ ebook-29466={run="1jy79jrf8cd1rljg9f3g0hzkihxkpybvbgjnkzd5y6cfz7zaynp4";doc="13c
 ebproof-57544={run="12dqzyi84jlzm75d77crxbwv2nzyw8raypdj60bjrn6kifav7v0m";doc="1d6g3v3hskgd9wrddkhf7qxg160n6qrfgzxfswajswk0kg2w3675";source="130d3af0n0gjvnm0ad3g6pm8dy1w8zp0q7im3gv1kqbm7k5h0hny";};
 ebsthesis-15878={run="0vg8n4xrlxyjx88yzlsr82drlrigdnb870p0rxd1nv2ik2i1jzri";doc="0gqh1zxb1w050a9dqnc5vhx1jgmk9kqk9k591s05xckidhnpp2v2";source="0rg2bs23051ravdqv14k6yrrc993xpxf61zi8b94f0rjm3mg8f89";};
 ec-25033={run="0l9zf4zs8yw84x5rnyzaggz4idl4kmvj40c03jyxbsxsx6bi8jks";doc="013w8hdsln91k13c3ilv36p4vp1263knkxf4m3hh6vaaqcr55aw9";};
+ecards-45={run="06j8m75y6am7x691i283vp9mlgpvx8yp6ijlvyb21m47izy235yi";doc="15d4jrkyxli2zpz0pfghvrian9pv7g53iraavqcnbw24zl3dfsgq";source="04m6afi1ljzdzvq4x818q8p156sqaljzxn3p94bh7i086lgwmj2r";};
 ecc-15878={run="0sa6f5dbq3p0nskxwy8namy7hckd9ihz4j440v06fyfk6wd2dxn8";doc="0v95nvyv5ygfrwwr2mnaja7vxng3d5byglikkirympgqpkc59rv4";};
 ecclesiastic-38172={run="008agcka4wj694snynfgak1ycm49rbkwn3z58470adc4rwi99klf";doc="1xmbxkmia5pcr2l5m3rd12qzpq92f75rcbipgpvck6sqpp7psc8j";source="0c32d6fzzn090hi9nxdj3qbbhp4q11siziwr7m6lp2l285n91wj6";};
 ecgdraw-41617={run="09affkfqlsrjgn546h6fkbzi4y7dy9zgf4i5a8kw6lbgl631gvid";doc="1m42ngbia5ilcx6hjd0xid07vdvxmrb2vd4qmzr8bzzflj2janhf";source="0825jfxsmicfqv1amnjx69wmfw893pcdqihqx7vv6yd9xs4bqciy";};
@@ -1260,8 +1289,12 @@ epspdf-66115={run="1yjga00imbdfjqdqnfl9k4dhyacqq7c3i814pn5a5fz5bbyv66qm";doc="03
 epspdfconversion-18703={run="0arf6kmziarh1sgani0bnp2jm8psxj937hrkaslfj8fm2s46gcmz";doc="1xpj5lymdh9w2ary36sx66ib0hwbjfbbhhcipdq4nkikq7a8zmpg";};
 epstopdf-68301={run="0rqfnd8x45m923lr4fwysxk3icgnpmzrdj2w0gif0dg4m1d8sggs";doc="1kjqzi001nxbrikxvc9l3fpc0pz7zhmknqghwd8423flym610vv9";};
 epstopdf-pkg-53546={run="1bd7bkkk5hbp0bfzrvjpmfrrvil9i2pzmzl7aaa324q7w4f1w67k";doc="1lwv6av0b4v4vzzk3i27diw42hcdqzgvis1fk4fclkyqz7w0ai4d";source="1qmvc299bzgfrf31sa4027rgkq3yjg57318mbx4gl4cwznxr7zh0";};
+eq-fetchbbl-304={run="0zhii84lhw01zfyzaxz74cb909y2myzz1s111migq2pw8231dzqx";doc="1hkixjaya9a2nc0ya31aln46009r2f2dyd080s1765n1a3zsqg6d";source="0d4a4271myi0n5z0kpw262aaw07vdbqv8m4nq0p3w7qlzf9ffy1r";};
 eq-pin2corr-59477={run="10wrhqr55r45azk4z840wphwsfcm6mamzafijqgldi2g90cp0hsf";doc="0ii5dnaw1lplccp18gjkixxsygacz44r834r0vaxfkjmcbx858yw";source="0l6p9bwaszyzj794vvyw3xq8nfaypxb04ixf25wniyg3kr54a9nv";};
+eq-save-299={run="173iybpby4cfrs98ly4kqsk1dhgc8aj6d419fqcfzdfazrani7za";doc="1mc02gm1d5iid6mkkxb761sw7462358jg3y1zdwya4m8wlsq7jqx";source="029mfhl8g74737wrdkl6wbm89qwm57s80mni39bbdjn0z9xgbyjm";};
+eq2db-58={run="0x3rlv7cgycm7350vj7xxqpcg72g7k713md0yq4xkq531dz9fdp4";doc="088v7446vns433yrilc2d1fgniay4hknicwlxz6mvq9wbca4v7rk";source="016bh6jmr08spjlnd5prdjlb6lf4vcglz2k5zpms4fr8j8l0xzvn";};
 eqell-22931={run="0i0n1vb43vq2axghik3sbs2cja2fi78jl0q5xcrkbn5gr6vi49md";doc="044bm3jyll74jrxh8va8g38shjn3b7wzchjq39n4rjp3238wirsm";};
+eqexam-295={run="0gr04p0sx5ip8c0f268p5miqi1vabmazqhxj6y2gfcd0pcd5azfi";doc="09fxal3036863riw4qcky7mxw9w6wpg6iwykxwpq10ca1yj4asa8";source="1kdxawx5njk6jx4q49scx76n2qwf0yf03dv3p9k8bpy0k6hgvsym";};
 eqexpl-63629={run="0d97dysvgyk2cr2w9xaq5ipgkx3i33jq5x4mak8pq65bgbpl5dhx";doc="1nkg2qp7lg282rpf1ds5gm43gnnylwf4df3ziikssjf9pnamp7pw";};
 eqlist-32257={run="1cxas8g683y4i22rdakgji1r282mivmnap2l0b80rv3adg3ccvrl";doc="11lbz2s5v35w13vvcf2bs4y59hsdd0haai1244jqswyfxgamybgg";source="1lw20i1iqb0lxqpv2g7dw62ff4xd8w8k4y2ccpqmsb987sk223d0";};
 eqnalign-43278={run="0214pwf689rj7ycjzrafkhpj1rrn74h043vryihyscci03lf46fs";doc="128yh629nnxn2ca799s9zxbvbp0zam1lrz8nciinfbb10m8igwv9";source="0pdzvs4hyyxr229jlcw7766qd4npasc676hf74nx0msxwm5iq2yr";};
@@ -1385,6 +1418,7 @@ fbithesis-21340={run="0qzf6ch5b25qrhzflh8rwrljhlj87i6xaldnpj8j9iq83y1xh4jr";doc=
 fbox-69041={run="1v7ycqbqlk80lbf5wag8vmyhwr1v4jjs8j7bzni4pm8yp4m0yjis";doc="075mws8pivd2nc045przgf5lmf5mpaw8gdyjlj3haqvpq0rf5mk9";};
 fbs-15878={run="18h6n8azrnk2qabv30kpa8gmj2ljkvx0nqs8qb9r8dxxnhng78ch";};
 fc-32796={run="0bw8ifh6sxgii5s3vx9d87m4rdfmifdvw70wmj2kwqzrij1ri568";doc="19p5r28fzw0i7kmvvv93hiw7cm3lkcsn2hdn90k8m7jwy758qrdd";};
+fc-arith-45={run="0m8pms86yj89vj16h1n7yp29niis3pizv27i4k0515zwn43anam5";doc="1rvx6zqlqsl8lxmi8g3hkj68l4rda5kyi796r6240dg44bc9wmzl";source="17jg16m4j7ylhcrhzajxd1hiwxyxi81hz2zibn5631w59jpriaw3";};
 fcavtex-38074={run="1rnfrvbm4baslmmakf3s1n37razfzbc6d11b5yfhhdhskq2aci5c";doc="05ixrg17jwd315q5c52c4b8smcihj4rzrxjparrgfimivd85i3h6";};
 fcltxdoc-24500={run="0bnz5b9ibr3lh5qazdanlvvpp8d1h2apzkw61qxr6kg9ymmk2w68";doc="0dvr57jz38v5wflcjjp19rwjbisbzkdc91fji9s1yrv27drawijp";source="0k54q30f7qp40fh3clxyaa40xhsa28qyavn13km65s1hwvg4hg9g";};
 fcolumn-67729={run="11bqaca189j79cszypwmijw166v3j9pkm60y2c2wyraj4ss4d1k0";doc="034crw2fxf9m7a7zvsi2c7fafkqkhn8vfxc97dc7k74wrd5g3kwl";source="0dqcm83g989lkgjkb5q9s4d4284g5c2y36y75iyq4jhdh2ca972z";};
@@ -1395,6 +1429,7 @@ fei-65352={run="02zypphy3s8z531zmvrdz2df0c6viyfnzfmn5hgc8js557z8iw3f";doc="1nimd
 fenetrecas-68779={run="1fx9kfgiiqkkfgj12x3yph2218az86h99r9idg7q5rkx9h04lzg0";doc="1qcg04kcvfmrgsza06fd2aam27ixwydis86f430cfli4x3c4c7ap";};
 fenixpar-24730={run="1l79py58dih05c4kjb8cngzs3bzpbhc72f4hnz2r7nfwmjp86c56";doc="0fbx9wms2n0ff1cdpfavqhjg56przd7hr515vh81g8jgnz68s24l";};
 fetamont-43812={run="08c8xjgam1fx3aa4ikx62jfh3f4bws0ngk428bqzbrd8q445c3jz";doc="1zlhg0wgchgkk6j8v23wd29hklpzb8q4p690pfswg3zakc0dcbgp";source="024bwgb36iz2ylwsfzz4wfgsyr9djdd0p23phadzmc8qzxqsslph";};
+fetchbibpes-303={run="1cs8wliywr7q5lpc5mkkiqwr1a89vyxxgapbgxbk06jwzm3dvr9z";doc="122k863ny3x3zh9kjpk0hnif2pyrdmj44zmmslj1wzwf75c8mfw2";source="157bi1cw0809csvafcjk977qj9xddf4v5n25zhq3ny1k7pqknkyb";};
 fetchcls-45245={run="1pccfz68chmnbfi9qnrmdnyq5kvkq6ir5dl09jqbjlcw7hw82ka0";doc="0if19dgb2k75qhyka4jiijnl3msk8y8kj0fzhriarsicivwd47ds";source="1qb9ymkvbxmxlpcs3drcyk02bc372s0vhw6wwpig2bchb1hwdl44";};
 feupphdteses-30962={run="0sgg5wi5iylsz0y2495cajqdp8nzlsps3x7lzalx0qpjid91lij3";doc="0ish03jv00i0crfzhjh2l32cspk2r5ifysz5prd6fwhdrmwmvm93";};
 fewerfloatpages-58058={run="04903zr0lk50i88vywpbzpg908zkmy0w8vcfks55cmbfb2ja37qd";doc="16hb3xm2aszwlagzq9w3bi2hyanbss3s4f09sypg07dkilifdnv8";source="17rcaydy16vqnlgn76ijhjlv2jcnw962wrsssca8z8y6dfvy0aqs";};
@@ -1433,6 +1468,7 @@ fistrum-66461={run="1ypzwh9a7lkb5b6d9796hwzarlsm06nyndl4clk5ss7nh9jdia3f";doc="1
 fitbox-50088={run="0jk46rrq01bbqkwfqf1rdrzwv475mdmz4hqvbffkivnbwj1vz18g";doc="0gb5gpdrdagilxsklq1aijr5zfl5n82nwal1h9qls0iqzjvgizka";source="039q5as7939zc5nby6m6piz5h0zphm19hqjkdyrgzw1q4r9ypzc6";};
 fitch-69160={run="1c6myhpv9ix6cr6snn5f9ky2z5caam1sqjgg0bq1bj8df3acdv80";doc="1gdgmviy8pqqwwsvinrb8qsgsd4gw6bx6xci56w4nmfal729r6g4";};
 fithesis-70536={run="0giyqhz2r2dnxxnvliwcj2mlm53ll452zqg18hisyq8z9yv7v0as";doc="10i2mp1ijf8q3dzgpva0b6b3h8025i2h5hl0vv6rmvv4yn7hnpay";source="1bazgc6p24ahsiv68g104qglahivx5s42gva0xhqnzcmimnazk7b";};
+fitr-284={run="18dgbl08kbx9p5aydiikvrb3wsj72zlz9jj4pc80bl4yj9jhrb6k";doc="0wa3s9yg5pswpbl7rpb6qy667bwsby4j51df8wz94282xqxvylk6";source="17az39brkqsw18xrm188wcng6pabbgbrq2514spb0akinl7ygl8g";};
 fix2col-38770={run="14n020dmfn2s54h5xvc9lrynijcwnj3d2w4kg2w52v0kf037hmln";doc="089pdfpk0bi23yb7grjv4w1agkssfczwvv2vhk3piy43qpk9h09v";source="0wi711gb3bc5pc2kb7q2hz8y09g4phjxggrqjbl6i432z42fc061";};
 fixcmex-51825={run="063a2mwh75mdbh8syvrdldb7cj4iyvqkbkda4jm6cq3nwbq9kly0";doc="1c9q5srhfil0wnk84k072ridssgwbmzpskk6pwpaq8id36dydvlm";source="1h3xrdz9anb2cxr8p175rrcjvaawv80cj3bp9l6bcpli6yb6fdfr";};
 fixdif-66606={run="1gxz7bv0h2485pwrs7b0zhjcafkgzd1r0ikpjjw0gh4iqc3bcqd0";doc="06f5mkpp6aar6c569pwd9952xgzjdy3zx8n8y6y9a6wfflyh3cis";source="166zj8nmapwqkd06ksvjbjajq649amjrfji9z9j9mbcg865pgwa2";};
@@ -1451,6 +1487,7 @@ flacards-19440={run="1k1h06a22jc8wdcxf1066rn4sfgy4m3wh479f4by1zrp773gykzl";doc="
 flagderiv-15878={run="1rnnj84vl29061hnbayz5sxp6h1civl9c9w2n3b0s56i9kxv3dd6";doc="0djwrp2rjyyd0wk0sg55w2l75fwj3gabd6bim1smpvjwsps0fcd0";source="1q0g5127vyhkjb1g0v20kd0x3p0b67a9haich1a6yp71iikl1s8p";};
 flashcards-62104={run="1xih8g4znfwgd5cim1z63q4syg9jk8nz99q7fgc9mahzq7xym2mf";doc="17as1mkgllva5q92qddwzffl7dsirx22wlnxn12yvv6a0h8hx57l";source="162r74jij0b8yf22xyvrakbrzfh7vjpfl1800ahljas7n8g3h1wi";};
 flashmovie-25768={run="01rmqf1rg5vbxzs9wap7m8d19fw73mh3k7min4msbipvg1vqhgi5";doc="1lza6mv55da69v8jwjlcd08v5y2gs2s87z5h1hrsp3p3mx3chya1";};
+fldigigal-45={run="1c0llylcbwmiaxllnrl7jc2s9plsyvckw23rm03sc598q9kvqrrh";doc="13rrwcs0hazjgn88d96jqh0cmpkv32nmz8zwswg86srglhi5ppka";source="0z85qld075dxic165x5sdjgln1wfg341wx9d03qm0131p63476cm";};
 flexipage-66614={run="1296cbg5kszwrq6ixkpzz4w4x0a7k77kf641v292awpf9sd0mzl3";doc="11s6ldawl1w8vpv6cvw05d9krjxv9921ilryh9ffwrrpzf4vgjmv";source="14ajajbl0xhjxl5zggjpip1b4grszdc2g63csgdy79bpiffpkl51";};
 flipbook-25584={run="15b2nzhpgj6018769ggajya6qmhq9rnyzha0sic9fff24jwdq62x";doc="0lf04giwsgjq0fsk6wrms4c3dg53v1lq3n0q1ij5pw4390llsqd3";};
 flippdf-56782={run="114xvv7sv9fhqxgfz5ckydn95mrg4049ml3kg6vjjiwbilmszr2h";doc="1fgk3g74arazrmw6swfyq38s5gdw8knnwwf5ij0dl566cwmcfvmj";source="0hbw3wgdva8vkic4sz0349mdyx8dpz3k5kk0fn80m0yqpldwgkid";};
@@ -1493,6 +1530,7 @@ fonts-churchslavonic-67473={run="1s8y5kri1sjhsbz2mdszwy12vz8k0b5ad0rp383jrgcd710
 fonts-tlwg-60817={run="03fs5l62fbkz9rinnraz9zfz1byjd74xwvlfqcv4cvbxg02dpgmm";doc="0l4p30am56bblp120lcs81idahw3wrgmbrvi0jzfnvzsyd7xh068";source="06zw6amxdkmb9cdjvkvwgah5x33ksa9iigb4dcw6b9d3a0q8c8ya";};
 fontscale-70541={run="1cq9xb7gpg43cjcz4cnwg7ggj08rnfrkbz8w3gfsg4ayp6rjasgz";doc="1vbsymgcvq8qhf1dhk864zwaszv3ai1hqmyiwfcl832m86cd2w5z";};
 fontsetup-70135={run="0f9173hyb427v4dvimfs450rav3383c6s5v4gr3jfkmz9l5nxla9";doc="1lkw61hfd435dqcv44rczacci3fmmwbvkg99lhihbxjx51y4pbrn";};
+fontsetup-nonfree-378={run="0mcf8753knm1gqrhpyp36y28f0kq0zf0ri2pqvarc19yhlhkibw7";doc="1dvpz0z7f6jmab68jsgjw6hfcqs13nfbqd00wnjasfag8kr1xbll";};
 fontsize-60161={run="0614lcl1cxc7a6irrjinp5x1rx2cbzns0al7d9f3njyyayp13qhq";doc="1c6p4yz000rdcmjkn7pgz3ckw3p42xkz4clk5dz01fnxifmmlf1l";source="0lvywzrc56rfkkwipwhqahkm8a70cnff0r01rpl92d6n6znl278d";};
 fontspec-69880={run="175j2zf33y5lh44x87mgp2hhpw609131k99df4fqzq9qn2zxfmr9";doc="1qysx336dixj5m4wvjdjn196jmdp6ll1r2hp2kc7jfqwzi4qpjkl";source="0b5yambwga3fqlhbfjv6jk3lkxxj9c9fyxm3hxm8nzywhwlrncd8";};
 fonttable-44799={run="1vz99pfw4akid9hjf7dcqf1fx5h30sr25i1f9q6a9frk0wpwff72";doc="1inb0ai6q8rjsrcwgv8ns6as60ifdidqzqb8x9ygaw3j5ykzr02q";source="1qjilvy77072jpbdc4p4qfy5d4n2ww2wcm5drwvai6p2aclqf29x";};
@@ -1548,6 +1586,7 @@ functional-69929={run="08j53y7lbrimnydmh5svmd3v4qs4sh7ir9ng8g7rzpl0rakzy2bd";doc
 fundus-calligra-26018={run="1rnrqblg06qkwcy7f460pd1hnh4bwl47zyswa1iv4iknx00rd8a2";doc="0jvbvalqyj0kyf6cwr6zf18ylckh3fwpshwhmnv7ldg5r1ylia9j";source="14a0d7d8mlsw7qwpspqc2rmcdyhnfy6l7f57bk9v9jc8pg9fxb6m";};
 fundus-cyr-26019={run="02zz37h71nqq0f4sf00fiw80pq1q3yadnhqm2j3niz13gms9ydl2";};
 fundus-sueterlin-26030={run="1zpcss3lzhc9zkh8b91138ycwj8pihch318zr9pc6bl3ifq37wq1";doc="1pjka7j1378bqa32h0b2dcinf6ayjmzcbm4c1sdw6dsvrzbnda3f";source="1y4bg8r2hmpa38hdgkrk99v87cphikdb7sq5x9aczbmwwgmgw8fp";};
+futurans-53={run="11z0hzaxjj0820dk6km52wzfq5lp1q8v9z6j8znbinif4ggzi2fj";doc="1h2jfi7dpd9dvhci5fy0yhqabfpbzwcm6afvsf8cfxmab3bl6mwx";};
 fvextra-69001={run="1dxzwabx3zifcidp1hv56h0kd234jixjnblym2r4sqfw7lsdyjv6";doc="1wwpl4y3qcgg1k6ahg0w4rwxzr3qw0nv505dric5qpsvi1944fj5";source="1jh9y4w5c05vsqv1yvrbra9pkcz2j3bxqnqqxlnyv5m825k738bm";};
 fwlw-29803={run="1qwlknaljj8f1cpnln328az913cdwypr7w8m8iqbqiqhsl49siap";doc="1cib3id21xblai43gkn78ypz6n99vwzhzmpdifdm8wv001x7wb82";};
 g-brief-50415={run="0w0i9mqc5wg9za3n99i3fkn4bw78l8kf6glh0k6rvrzss0sg79cj";doc="1ikasv5w1xr5ms6836q1bnk7b87s24m15mnwsbdyf7cnsh267x6k";source="01j6zxs8vpiiimc10hhl93xcixwlzsih5k56n7v9a1a3czgymad6";};
@@ -1556,8 +1595,11 @@ galois-15878={run="1knks42bg72lj8nqdy2iyaqkq5a76yf4zxql24mwxq5fq5xv1vmx";doc="1n
 gamebook-24714={run="0ccsyi63paf40lxphmb60k5xciw8v7vd1hqllgq84mry7igzb9np";doc="1c2m4009fralq8ahhczwfxhh1cmsdh0c5072yrirda46khd5wy91";source="1dk3fpg5038jv5bs7c2f82vll0bdd7c1jrajwhlfk1v16p2f5i1c";};
 gamebooklib-67772={run="1qk51f0a4z1frby7bv553rxrhg8xgfkxfnr4dbq3dg7mydzrl444";doc="1cix1yzasbqpghvp5smban4l16fc48zc8a8d9jjqgpb10l21a2rl";source="137a2hgcvmkgsd8kyzxlprr3d6v08xvdv3s049cg9lxazizm5g7k";};
 gammas-56403={run="1wcvzihv3xh52s3ydni4gs3lcp9icmxinqj6znwyy680izmw67ba";doc="1al5rvpfavkc1p7ayknxnrs4r7jzx7f7dbm3hayqwg0d7jdanp8r";};
+gandhi-15={run="1w4pqp659lq8fkn6nn8q7dnnn96q5w314dmkqm21n9r3ri54k127";doc="1yvcw1fylvyhgb6wr97893h3yvizw6r6d3bx4i1hgf0d60jhq6zb";};
+garamond-11={run="14ba29dgqmxbgphgvzmx4nhfkibzhhhxa3aqmhj1rn7ng83949i3";doc="0ilr3h7cdx39zhfmyd72qik7hc1a3dqy313ck62g1wq20wca36ly";};
 garamond-libre-64412={run="0cj6sla634vcp3ih7x4fg4iirckiizdggw8y5ddxyhszf1ygkz5q";doc="1q1iy0xifacs7w76x4pgcjx13hvj0wc5l42xzac2srbmx6x2n4sc";};
 garamond-math-61481={run="1bjskvaqq4glba1vmcksfx69p6r025sl8aynlbk46kh7x5fa6vj8";doc="1jb0kcy715fmxhbzg95qwilwnmp45znh37iisiny1dzy8919nlbh";};
+garamondx-15={run="0lxnvf8jwf5h85j815a88dajj5gzjw66h60pwfgzhfkykjhsjx19";doc="11pbrg658qss0x65rbn35j7pc9da812w6wl2ggwsj7b5g8r5bh7q";source="1hdbfbqljfzaabvlisgc7l6zl3x1sv0jnvz0s71605np87ca7h9h";};
 garrigues-15878={run="0qr2ak20416p5zlavcbihxkjvifzwj3cf03ipsnxlp4a0r3m0hgy";doc="03cx077kcvny07dkg9dpgvdb5vh4z7v0c80rn82vqj1l3i0qrxkn";};
 garuda-c90-60832={run="1yz7zpwdvvhzcsfcz4dc40nnaagwrsxvskc5bymmdxv1zf6m3npf";source="0palvrkdf8c8xhx9d2sxvch0lgycvn10bfszzwlbxw6qrbnpspr3";};
 gastex-69877={run="02mz7znvwjsxf6n1q1lfx1wgqvl0zlfq32a4xkcad7gjr87v16bl";doc="02ihbradpmzz8h7mm21nqvmma0qqsa4sp3yzf4ll09pp19i9zhh6";};
@@ -1590,6 +1632,7 @@ geschichtsfrkl-42121={run="0vnxskd0vlslm3jhvpvb4ihzlssdrz5bywrxxysk6c391vyq3w0q"
 getfiledate-16189={run="1bhqqsvykrmqlgd8whfwxm8bkcqdfzm182ryngq8s6yl9vx39ck5";doc="1jdsnf020iyiyxaabyaxp0nzf02s4kqmm8qf02vaclmbqhciicf2";};
 getitems-39365={run="1n02xiwch25vv9qk3rqddsm54nhp4fkwi3i5a7r3285md2b4vsiw";doc="1m2wfxyqkbfk7zk1czmqp8wwmqd091zijqxvanjxf7azxfmlnvwz";source="0njzl590bsmdnvm1gfqfjf5xpj9mj5ijjxjjxiya0741ylhwv6p1";};
 getmap-50589={run="158fwravmqda1zwzw6qzvq7lrd1xsjm9cdw3qgif2jjq6zsrnjqd";doc="0s9djdlchnp6w7wr7w2b4jj6iq3v6f8r1ri5kbp5q3hfshjgah22";};
+getnonfreefonts-3={run="19svgc4msbh2dvq5m3ki0js573gv4g3ykzpvfxxpmr9n41sn3r65";doc="0slkcvr1dqjgs3xwfsnn6r9788crmvfzis6xfi8xijn8m868cds9";};
 getoptk-23567={run="0rh7b66fn37nkcy2y6q8h3j7i8njwdmizn68iy1bg2l080ns1nw4";doc="0dmjwgv0qghhs7fa0a9jvk2mqbg4m3br1dk2x7q5mxyjzk9878da";};
 gettitlestring-53170={run="0kg2p7ys50ms0li3vnrabywnrjjgllpyr8sf9cz3rnv8zsab4b68";doc="0xkk16ncsyv2s3klv316fprld0d5aqaldh3g10p5gcicmccd9061";source="153bkg899ikkg5zhfw1nc48nzk3c0x5iycxspxcrrj52dpgq22kx";};
 gfdl-65415={run="0mdvjf5xgjk0gbz5x32pgavxw7s8inf5ahmg25zs3ffj1s5nmand";doc="1ybyixpc8k73jv7dl6gmanc7k2n4j09z85a9sx1a2fmfmijngspr";source="0wz586ljmff9j1irwqzvb6lqadzr6q382j2wxahnlymm7a4q4k6r";};
@@ -1675,6 +1718,7 @@ graphicscache-65318={run="0gmp7wldnc7l3768fs3wximhnc02ijlsajsfbg1iypihak6m2ym1";
 graphicx-psmin-56931={run="1sz53s8j6rn37xz1kkw0zr85625qki05zfvj6zpyw1yxay86r89w";doc="1fjg0pwh8qxk79mmrpgnwps50r8hvw6hqsjd2cp021wkqcyk5zb1";source="1rjl35jhy6dwja782xwh0qp3bxyw6ziha6fw5qbaq16jfy8hs95q";};
 graphicxbox-32630={run="1pl1x7n7yv7grkplpx7fflfi4cwzmkmh8nnd77i2n5wdlylyabxd";doc="0f1w22m5r1xz6n70yb1p21qq3fi2rfj9mdcyqq8s40km1i40yxkd";source="163isaz9zh1jr5wbhsw3ppicxsq4v92d6516dqgiwjhf6hdgay94";};
 graphicxpsd-57341={run="1fganh87hpkac141i4c8f5bw06sfhy3qs14blx466h1nmc6308az";doc="12d820bdrnlq0v6rzd72icvac73vq7b7sq2kq0nab05xsdi2418c";};
+graphicxsp-251={run="1dq5n9j2yiqsza9q9v64240gz7hqx8prbwmr8iihrxxapfab3329";doc="12xsgzh5616ysmmddr0r70pbi366g4hx21vv070lfkx9kpsxaz92";source="1byzdjy2bd7yy1jndchqyr8ada9xf5ryddbg87mkn1j4inpdm638";};
 graphpaper-63116={run="1bba2x75pd679qd6jcm5dd2br5d3gr7s3r8fwwid8mmq30vy72lg";doc="0a8l3wz3xrxnwp5s7gjr8qgmdbkrnwc0gki6i9xymvys385c6q87";source="1343djcm9sh6g5v8yfbrrwzg8x68rjgwpicq79md4f4gnsmz6lvv";};
 graphviz-31517={run="1gpl57lb4wkysxdhvqajzxjb4w0m5nxdxi841dzg0sg2igchfab6";doc="09aa9yl3zmcc5vlvjvgaxfmhj83qk4wgp4fx90bgn28kxnzhicxx";source="1w878b21va1y0mz08wr7mgdxl09hmbmxbzfnpv2mdqyy01lwpzks";};
 grayhints-49052={run="0p65f12y0v9s13gkmd0limdcsz36lnbf0975c4pxcsc42i8smvqk";doc="07qpkj60rrl1pc651qa8kpym3bzcc0qkfwaggcyin9a65a5snnhf";source="1g32xq2f1ncq124j2j8xm3vdkhv4sxynxc3wzx7x6s9i91p5l59y";};
@@ -1781,6 +1825,7 @@ highlightlatex-58392={run="1pmhvjxp5038nnxd9bnk3s30wgzxvbzq6z8cfmvz0k8h1nzkc1a1"
 highlightx-68756={run="0vrcvnr23qg3ma2wllqyy1xbl3j7ggril4ah27ilwgad1i6nwjci";doc="00a5y0xlcdrw1x2gkrhcr44dyrmc2gnd7gv34r3vig8pfbrgwdwr";};
 hindawi-latex-template-57757={doc="0q35drybrlcfcrhrd5691m66nd17b0m6hkcsqazpb1ck227zih61";};
 hindmadurai-57360={run="1z3590pi02n90hwsjmihxk957hcqgc3kry3cdwpwaci43hxcvp2m";doc="0zws4bzz6fkhxnpsjxj15wwnvbd6rhxqilabzzvm43lv0y21hvlx";};
+hiraprop-307={run="1asgg1bd62nm797h19dkqbr5ychb45zw1iw1cz225xhn252wy9j1";doc="061h0qnkcxdl00w8r3d6px57sa4r84xmw4hx2jnh52nfnhqwnxwd";};
 histogr-15878={run="11zbm3d05j6nrzwb3hpahli54lf06aly60arh4fi9k52qcbsylv3";doc="046gw7h51w5s8p3rh6kwwi22xxj8bspbh7anf2cdzg4w88dardl4";source="153lhmgh0n224xkg7dmcajj7bydnv21spihh371hj5a461d4h9k7";};
 historische-zeitschrift-42635={run="1zh8jhsmn4klaqn18zxbk3ajxvr99djavz4cww5wjm8lh5sv473g";doc="1gfymz7b2khfnn94qkd3dawb7ppqll9qg7nsx3qac8pqba539pv8";};
 hitec-15878={run="1rzv2baizqa6fj063knxhac39slaaxk5lbgpl6zwk60nbp1lxq3l";doc="1p6vcgy1l1avz05h6r7bqwr7hl3jrnyryl3vn1i0qad25jryf7qn";};
@@ -1895,6 +1940,7 @@ ibrackets-67736={run="1cd32hk5wl2xzahk9xsrnmv8l5r05hqi9gz64d6k0lzard4p494c";doc=
 ibycus-babel-15878={run="0az75laq5fxnvn12348c3985148isz4n7nv6hd0d8amanm80h779";doc="1256n1qa6zpq509rk02llcixw3qh3sgi9f649pv1hjk6xdy7nxfl";source="08x3knpkwifgi2zxv78bnfn10ix7l6rf5nhfqi6w5xck09l7fiaj";};
 ibygrk-15878={run="0krpzjn96r70z8rwsq52j0v1x7ppd766ngvf6xhny2kd7mshl9ka";doc="0prn5b6cjc9ljxdnd1ckfgzqwlc5vv4w435zvyz75r3f1dvbhh9m";};
 icite-67201={run="1aszs6kbmwx7k322a2yzk4l8d2gdb84aq7f9sk4bpiljgi9gpclr";doc="0bc1r733c6g8y8r2kam7in3p3cb9y8frph85s26kcgdxqw7j069i";source="0l3gx6sm1inyzyb6z2rb1zrhrnyg0i3xim0dn80360fkxxsz7739";};
+icon-appr-275={run="09d37y2qmpf4plld4z47lsib3j77dgymsp5bqw58kng45hcpc1ni";doc="1nriqrp7y32hyny46xdjd95f4j1vip2xigd3ljivspmhw96534cy";source="0w11jrr9z07pg7g8b4fgbjyagib8gzhwmrsmhz0afqvj46ndvdgl";};
 icsv-15878={run="0gv7wrghqivfm8yb3nkm6r8jnvx7klbhr1nbp27cjaliz70aapa4";doc="0dlsqkdmx4nhgs15hhn0nw6vk6h3q3hhhwdymy8nnxraph2mvyl4";source="1fh1znhlacpci7v23aj9zdczhc87sg3l0s1gsvrbgznpadgbzbim";};
 identkey-61719={run="1vs6sr25ybmrfkg5v3m021hlhw9x3gpynh89q12a5pl2ka094hn1";doc="0r33gzfwrj4j8a2i8kdddbhgljf3hz1b7cjfxgmv5gdqmmjywnx2";};
 idxcmds-54554={run="179mvb95a1cxkn7ncgs7xwhh04d36s9nb5jjxvaszcfkp9rnlkcg";doc="1ym6yi4cpw9flz4si6blg5bfj85sf0p3y6nipc886ixkwiyvsgm7";};
@@ -1930,6 +1976,7 @@ impatient-cn-54080={doc="1pc20pb0las3slam1d9hmqigipmr6r98wwif12m33mm750vmq65i";}
 impatient-fr-54080={doc="1qwdllmi0ci304smf4yl6g8ah083jrch9clkyav7r5qsxnhwxbxh";};
 impnattypo-50227={run="0kmyjdasybcvr77jrirp3s1i8jwvhk7j04wz6blawihidz55myvq";doc="1cgk3wk3flpmlw3wa4sg1s9ry6bz9vjanzw8kpyhj3d8yl7cnzbn";source="0qc5wz5a4rgvrzv361gq3i6h4hp3v176klgn6fhiwshk84zqccn4";};
 import-54683={run="0if5vrbx6456ydarw57p1jpkcj2d7csmiffgll6fgxf2kllqga6v";doc="11hi1yk9xhqks4i3rhc4s8bbaakxbbmddb7j5sym780y45qm79c3";};
+imprintmtshadow-30={run="1b7y9sxnj18nphkxn03q3jgx5pclmkf9ph0piqv8praiz7qwl4hs";doc="0p4p01rhpkpdk4fb6z96w9b4l99lvk6yj3bvp12j8scxzbi5x2ni";};
 imsproc-29803={run="0pkhmc596xrmfwp90w7brrzbjn5rzn70kdpnjlxbyf2j85dr7gz3";doc="04qasn12qqg69k6isnv2qjpcnfs1nd27vvdpqqdb23z97k38x2xn";};
 imtekda-17667={run="1hhxwaykslzmf70lvmrmpnn2kq3xa114lyvazgfg9sccc990gnlf";doc="0lzkiirxgvl2m0vnqpspr25qk1wyq1bs2sl3zi6704q3fvp6sqbq";source="19h57cyxs47awil222i5svqgwdmw9mrm16wja9f1j980nzzaq7wn";};
 incgraph-60810={run="04kzj381v6lj9a2hjgkrsjvs4h5hw6mn80cfmcp6y8d753ibaail";doc="0vi27zvbw8pwh9krr8zwh90m1fsx6wqsqkch8c9ggjy03518b5zs";};
@@ -1997,11 +2044,13 @@ jadetex-69742={run="0gsmhql8p421dyyv1b021sv0hsnl2y4m8wj3vkcabhpiql76yfyf";doc="1
 jamtimes-20408={run="1sn588j6v6gxfgk31r861s7cpfk2ir7ip75hm31rxi8s8hv8s7s7";doc="1n91f0b0bjwbkm1rq5w2vwy6wlaizlp7qb8pxm2wn08b5a825hvs";};
 japanese-mathformulas-64678={run="0x9k23g95j4wqf02ibj4zpfgxa3vlhgckax80lwm5flvr34bbgdv";doc="1iy8q3906bl7j2ciw8l3162pjw067qkbkdadj9v727x3lg29aay2";};
 japanese-otf-68492={run="1zwjissgwzkjrmh82xixax57wf1ycz239yl9wmcsnn3wcz04jg89";doc="1xzwpyzw3f13ij6xnhdhmxxafiwqmbjbyvv6c6cfbzdw5cpkvayy";source="1cs0daf9dyx5z397lak5qmanwvkbh49nflfaq6ikiqhm22hg3w1r";};
+japanese-otf-nonfree-377={run="0nvs21vlrpin8bf638icqj9jyk9vgzwxh23hpz5xbkgyfjwycn21";doc="0y59qh1h6x7m4r6almda5yxvp7n4fbmdjc9jwr9zh5l6fwagsp3y";};
 jbact-52717={run="0z0x6jrxaayp3w441r1zwlqirvv23g0b8h9xgy6r3ppi71glzqvp";};
 jeuxcartes-68266={run="1d7izhik03gs35xl4vran8adv5xr4vasc7nh55h9ya559v59xm2v";doc="02jvs63xi0qhcdnrm1m93cjj29i0cp07hw52m3143iadvargpmv6";};
 jfmutil-60987={run="0ygrcnm9d0dkrcz5cx86j80rdqwi1j9zs28b1bjnfb4vkd5r0fs0";doc="1vz9wav5ggsz9gkkyflywsnzjsw0p5paiw9wfx7x3ha2lgwv7agk";};
 jieeetran-65642={run="07b126wich0dkvc7f581566rpn17qbnzx02hfgbw1rjkqnq3svsd";doc="0r8fsqx2nqi1jw9r30h6w3dqafl8mwhih9vxpibgfnp2lfy01a5m";};
 jigsaw-66009={run="0h5g4vrbwpbxbw9dwscw2bqg7sanh0a30bbhw48ff9ic94bs2407";doc="0a36l6s7wp30h5xy64sj3gj716dc43mlbyy3px5wv7n973f5km51";};
+jj-game-58={run="1fcd8asl9ahc9awp3ab9yvkmlchxs18nlc26cydjj4kxhrc3q8hh";doc="17i72f4j3k8jm4r4h6amd57l7f4mxyh6av2icmwxx3dsxsncwqzr";source="1na1q7kimpw5gf2zbykgvqdhbx9qcwmydq01q94d6zpf9w5gy4m7";};
 jkmath-47109={run="00nh8cf002lysvn6qiyy5mcs2n2z5ppr0x5vp1akbz0wwhkhw9h8";doc="07n2xxfwk0krbiaphfkkfnc8mgc8iqmmmdiz0cj6s7688rlwij0h";};
 jknapltx-19440={run="1jw24izfsw3l8bn27qci3mblmhpkal9wcldhjll7h84fgjb9q396";doc="0m3blfj4ninra6zn501x17q6b2qzckzcavgihgqmk9q51yibd5aw";};
 jlabels-24858={run="03fpym9q84g1b0pns6sdsb4jx78aq7sclr5fkm05ckvkk4v3wmsj";doc="09qa8y6axg9pvma507b9w63dwd2jrxnmd64f5rfd7wpznamhbc0w";};
@@ -2018,6 +2067,7 @@ joinbox-68003={run="0xbbbpw0yvm0hrll0yxcg46bd8gl77nb63lljk1pfak64b055clw";doc="1
 josefin-64569={run="1f93l4f6gvsnnzr0f3gpvl9y9i034rhxcdz8c282bn5jdzg93j7r";doc="04sva62hzfphzcmk4jhmp4yiahg7kzjcskviq31lhy83d3600aa2";};
 jourcl-65290={run="0skrm2rsr2y7q3mgzy8wcia8n0r2ixhdd222i0vc2figi9ynbd99";doc="0x6jxx8ckf9rmg6qidypqjy7kpi0l30npb96py62imyx4cfypr8x";};
 jourrr-68556={run="1gbbnv6x903hibi2gw17armhvdg9kg884wip6a64nbvsr6g4rgn4";doc="0385yzr1rrq5rv0rm6wz4ik7f9s8zkkfdhxq8yibnkil5k1psrfr";};
+joy-of-tex-171={doc="0fxipbik2djg7f3q88v595dh44w67x50i7yl07dv1kvrfdifdjzp";};
 jpneduenumerate-63893={run="0an70r9y0vklglyms7n2n40qz8jd2ig9m5i48xa81z615403bf90";doc="1kb6g5hbsdi4qxcqd7ginmkg4q1flqjbi1v2d8ss6vjsamd360q4";};
 jpnedumathsymbols-63864={run="1x9jdzl2hljcm8ia7w6b2rb8zbb41y7vyi88rvlvy3y6i5v3wkcr";doc="1i9f6llx61c9lcy1lidgmidn7k870pbl2m27yvdi40kcqs39zkbd";};
 jpsj-66115={run="0yv7lkv7sr7qhqv0rmyislf0a5rcd125kqwbnfj3696cwhm5aqf4";doc="1bmms10hgyl4gs91i2kpds2mn9x41ks8fjrislj2zl8y3vqdkc81";};
@@ -2203,6 +2253,7 @@ leipzig-52450={run="0wml5k749fgx3vq10v4vc970h6nqm6qflg2z4jajph1h38kj2ryf";doc="0
 lengthconvert-55064={run="0zjyynjlq48sywr5gyi6nhryrp8hcl41q1djjp73ingi2h2svz47";doc="1id32l1ipcilhkk4w9w2q8rfjlk99f5jphvq1hjvqdnhz4q1rk69";source="1zy9bnibswz834k24fk5srl0ahx4i4hlrqv6vnvwb3h8z71izc3b";};
 letgut-70496={run="1xf5ac4vmmfrqgla5ap33fr24f38wiyppi3388zwzbn0rlky7s1r";doc="15z5g69vwdlk77hbkh8vsk07zazapjr17dicmz2wkhgrlcs5r296";source="003213728r08bl0nh5yplm02sp6671zb7l54al8bqqq7hyjybnlv";};
 letltxmacro-53022={run="0p16zmxngzzp9hbg7bxrh087gxj7hg4avf4a9akjkg56834hna5h";doc="1gxldiflxvhy6ca87f8z3a3zzisrwz6f9vrx2r9gsfw72jyfa99y";source="00ykjx412119jxwf1zaz5bismfr0i52psf5fagdiybbshs5ac88x";};
+lettergothic-18={run="1jfzjb5ks76qs88b9azcagbidnjnyxi9x3lpsn91pzra03d0nyjh";doc="1qrhkshbi60qkmbzr99fq0kr2pgv2vaj7x7ixplkvfjk2kw1f78k";};
 letterspacing-54266={run="0ry7rri76dgbrkzr6na2kkh7bn0jpwkhh9b5qw0cl5xwyp81rddg";};
 letterswitharrows-59993={run="1b7d512g9gma07n7np7f92qqxijxs2df4h0izq5xffd5jf438m56";doc="04hrchgbm25b8g8d6ywchyijngk42lh7z5gq2g2hnddl7wp79kv3";source="1jabbydsy0xn79p2c9dg605kfrc6g3c25jz72hnq1ilpny9zbihv";};
 lettre-54722={run="13h1jsgjp5k82cq4rpx8gd114l49m1pzplksrwjylx0bzimlzgwn";doc="1w82fhhcdgsxwsnprx2p61ygsyh525im8j1zalcw0bji3i6pm06i";};
@@ -2260,6 +2311,7 @@ listliketab-15878={run="088f2lm5lfbns7hd1m06f3zn1cjcbaw427z7zl5n47ahrvcz9p94";do
 listofitems-70583={run="0kpq0ac0v5yk4gvwrzdkp262npralqbdvsx0ln3zqgis025z4kzb";doc="0dgmc69d5wxj5dx7liq08vkw58fm3vg41j261xxw49hlacjl43z0";};
 listofsymbols-16134={run="1qp5y4rbnlpaa3nghlxjn5yzhskvan9rg0g45wqmg6yk9sdll5b2";doc="15sr2n0bsvwz6jqgyspj6kxg511jy3fr18705pyp815hg4maxizp";source="1sjg64imcxxqq8bsqm98954g47nfambr6vsyizkz8zqzmnr5vd80";};
 litebook-70583={run="0xz899hy8yhwsphzz8kz6h41ck1p649lqhzcjsag839j9fwflvpd";doc="00cqvwhvl2r884j0nm1gb02agsz8yss2shn8bjkm3gpb1gic4wy1";};
+literaturnaya-15={run="088qj8zscxpggp939l52bmj1yhm6sfjm5bzvzli45l05za4lf2hb";doc="01n6ln0xdn0iigdm4jmrq7m1wxvdrgvg78gk4vp1gwkmm6zv9vh0";};
 litesolution-70608={run="1bc1wd867a88axcf2ydm8alxw9pkd3ycwqgvwy7fbs70v5wzccz2";doc="0yrqa5qs4zh6vscb5xagmich4hgjsfm8xj9f7wzklb5vaphcgm3m";};
 litetable-70355={run="1m8c9gp8lsbf4i0ng62fvc1f490dg2fhhlm7gyh3b6bpfysxcdlb";doc="17gm57g2n5i0s2apldjs2z9xib8cdwz7zmlyr6g763d5aibs7bz1";};
 lithuanian-66461={run="1jjbj39d4idfsx86lmpj0w1k6gr6mwr7sxvcm8wag47rgd05czcf";doc="01r1wraa7jgvblc3wrdvkhccp4ba8ps112ip1v31vn4wbnlvdyax";};
@@ -2269,6 +2321,7 @@ llncs-69629={run="0x86jmqa7rni1bj43vg6rjr6vnffwz8l0pyrq571s0506jf10y3k";doc="09d
 llncsconf-63136={run="17x1sjs86vl03dxcz3qbwm7r21hmzvsvsr9qa0xii8fvp1yb5pxz";doc="1dq0v5wczbhk1ir8fl97c53sinpqnvv9v1hff1hzc3rhbwh5smh2";};
 lm-67718={run="1b4lc6ipij5iws4rgpv3sjjwrdbaxnwiqdbyyj62jzc3yk999m4y";doc="0wdnpnsbg4gvahqq8lv8ny36xwxgph04sjn64pl34srn2pk1jsxd";};
 lm-math-67718={run="0vsmzr71d5iqhr9bwjnp7khzlg939mvfnbg846854cxk8wfm9hzn";doc="1j6jcki1hxdr17njy8sfpb82mxh6bpllccf3hnjvylvpjf45nxm3";};
+lmacs-44={run="0kc04h49bhfia974fgz6047gh5ixx3g1kr53ava8fzy2zckvp3i3";doc="0vzh50y1gfq0fz5bzr3f8nc7r5rj754v1gcv11zbwcmq1kk2mary";source="1kxn7draxda18nsb6c1dx7v9bf698qk2w0w006ik7k5bdjzxkdxa";};
 lmake-25552={run="1fk98049965cqqyzdl3yl9iblk87gwwrfccr5jqpdm5v6m8mcwrj";doc="19yqngjn320sng4pg835rffk6d2g3c5wyma46x1jr0bccv8s1990";source="1p002ywz3pxip5v4cd346nmpg0gi7wamlcl7bc6f4zvzqp0cg41g";};
 lni-69361={run="1slm6l0jjv9ps8qzs5ld774iibsqm4bi916pyypi668vpf03dp1m";doc="15125l53k3v5g8gg4x8i7izx2y060r2mpqs9k60jxn4ljlmh0cpd";source="1wlvrxfj254ap9vh0wnzana3i1wryqiqxwff2gh8lrh4nh3yiq01";};
 lobster2-64442={run="11kx0xhhklgrj3rhc5q3c5hi61444vr4936fpq1nma1yxn7mbyfz";doc="0l51mwqiq34v22pa4rjj4c6q7w2x9acdfy02hb8gmn80i91fijpw";};
@@ -2294,6 +2347,7 @@ lpic-20843={run="0axszk7cpnc58rs7w7pwy3vpj39l6zc27g8lfxjzkzlnc8hbnycd";doc="0hyg
 lplfitch-31077={run="1qjj043c943pj0pvzyhs152795zyskcrxkkmp49jxxm0hi8ww51g";doc="1nq554c0vjmcdb9xyprjvvvcwrkbbh8s1x0ypkzi0gqds4m4a38p";source="0cc04s2ndbs8j2xg4afxxyi2l8mmnxvgfaflak64v6i92n9icfg1";};
 lps-21322={run="146a42clkjyrg046bz43b2rpvz3i2dvhcsd132bzc76d3x0sqps6";doc="1nwn4dff3szxlvw7ydqp1ylw818maj0ij1g08zlz2i1gclizwpa1";source="0hzmjvgd9y746d9983y73jnc7pl4y85lk37h5d6j3jznnrdgk7b8";};
 lroundrect-39804={run="0s44pbvm6iwl2jyffnxriqlmpp6zs1y70z4aix8wwfasx86gq131";doc="01ncbhr1x995763d1dnarhy56d7mq3r8k1b56whqs6kq55115w2w";source="1sh8ypnfq4pwaqd934vdh77svs9d3a4114vghg6m4sz5fxh11i39";};
+lsabon-31={run="14zh1d6s3vqlyh3v0w4bn0paikybz909fcjkw3cyh85cwdvpiqg1";doc="072nz9ljxi6v3g2929b8mjw2691sjwzxfa7ma3lzpnq9hps6skb1";};
 lsc-15878={run="129vlr2gnirf47vs1drcsml3w4jcwg78hmya4r3nspaqm00b17gd";doc="09faqnv9k96nwjcvgmml9f02vdj5hadbmb1lp59xk6jikvybv436";};
 lshort-bulgarian-15878={doc="0qg23asq2i5mqhp9xblv5hm3qxmd5886d5x0gq1fkdbyy9gsawi3";};
 lshort-chinese-67025={doc="05b9fq4jhh9xifn2lj58fs17fc0prx915gwfz47s92spvv9fwbi6";};
@@ -2328,6 +2382,7 @@ lt3rawobjects-66619={run="1k65hvwwqqw26mqm248fd23xk4bgm864bqnyc759faya84ib8n0q";
 ltablex-34923={run="11gazci0c064iav6124v4szdbj38anqwnfgh8pfpdq9zff0h9g5n";doc="0jjd5f3r67lrbl4vyxjakm8l8pdrw9vm1dzhl5305ga8vvwb7gn2";};
 ltabptch-17533={run="06ww90fh24s6lmzyvmqjh5gcr7vp3lq6cg9q6k6194g4kay6yx5i";doc="0yb41cgqpgcxk27259gfz14v9bpndjg51i9nmwr1qwyvaqd6jvjw";};
 ltb2bib-43746={run="0glj7g6zyvm08paszjk45kp65aac6i3f8spf6zn12idf1h0b76j2";doc="0j1p6bcwwgz00n3wyv3vm02z295sj9xf93v946k1xrv5jc6pg6lf";source="0g05r6b662jx2s2kal26b3lv0dd6r54fb8m09yv5d021y1fm2nqg";};
+ltx4yt-327={run="0paadi2zbms2zb5mlq5hdyzk685asdyrap7sx7pj38nwgpqavjm1";doc="02hzx84xlfa1z6q6xl9jd5swghhbdgz4z8lniqccwmp0hr6f2kva";source="14srqjf7zyfcj43r8p5qivwyg8zrlwgdbxnxvay96rispmcy0f3q";};
 ltxcmds-69032={run="05wvxr5bsrfgyy5aa0mrxqw0vi8m1ks5ma6fzlf8ngnbpihr2ggh";doc="0jnqvpc40mazy5ka1451w5rdcsl5q6rza3dqkhqpf79lgiswxgc5";source="1p7gzrhyiaiid1mpqfqlm6jfamdd8bvxx149lsnvhnxh3mbxlydm";};
 ltxdockit-21869={run="1krcr5qlz0648ibj5c1jd0y4rf6rg33r0clyvdjm70kq26y1lqww";doc="19jc49p978z0hrx7p19h33nc65a7vjhlrfszwvr6mln01la3ivmq";};
 ltxfileinfo-38663={run="0f11qjq1a3s5nxd7z9k19yhbl5219nn4fr1vfcqq1zs8pwnsgqzx";doc="1qjs959a28cqjigdml0jgyhllyxd5kj276akz93hdbcd6gzs9ss5";};
@@ -2397,7 +2452,11 @@ luatodonotes-53825={run="15syf4k00shgi159j6ja182k24xhfw71zk167wwmy57y7kwm5cam";d
 luatruthtable-68893={run="0pkw1q5jw8id57mcz2sr1mb1lwafara5kzvq3yrkmqp8s9ml5ns4";doc="1i6nplzr640dik1rg668pai86vip0qgsfgizgbd7v4v7sjs24s76";};
 luavlna-67442={run="1hwbf0l2ydi2a5x05gcffw3p9yw8gvk4srihz7rsp6g7yf6qhzds";doc="0wirwf96b50m5wnhfiami8xiw9rr12mx20kp4wqc1bnihxg8l2si";};
 luaxml-70117={run="1cdrh3mhnclxb140x6xlggvwwzd5rwvdr7655zkvrbdq8byp3wxp";doc="1zv85256la5d98wklpgc27djazd4zpv5b7drd3zrf3a0l4mslvp1";};
+lucida-otf-373={run="0vn8b0bznwc8avxgfjk6nja4nbv3bswhb8dxi6vkfcdlfm66wf2s";doc="08jyqd2gqk1s7z3jphd8ycyqr1giac2hv2gghv91vy4380bsw8zj";};
+lucidabr-50={run="0j5yx4gv2i68s19i5ld4hql9jcdvmmdz6sw5jhs41zd966diz57c";doc="1b5cdsz1pjgnji540fs9qkpa0fn0kz5yxh6sp2vx3xkfa0di97qz";};
+lucold-51={run="0psnq9g1azmjqq0hcyzs0v9j448iq079ys531jw671isa8mzb1vz";doc="04mkn68qd67lsr5v2zdraaamb9ckw4p45l4dzkf7j70wi6ydanv1";source="18g7pdsbmfkfixpv3r3nscnaplb7frfbsx3lsq587w1kdjl0rmkv";};
 lutabulartools-67714={run="1vly69bgzq9pxapl7w1f7cppkx5yr5yyi1gxv0488m2z75522i8k";doc="0iyg0vqm675ak5j1ax46zwq9gcl58vr2r861085zzxicw4a1fh5i";};
+luxi-15={run="1zgqx3b42w4zr5s8nnbyyix87w5l7qc11hc945v5115y315dk6hw";doc="0mbc9vs118ivmc7ikkpkw6m539m10lvkpcg0kpjklm18pcq859s3";};
 lwarp-70072={run="0bfvsw734380l5g7y0m6phyd99x28ib4s26mim5smwlx13sgzvh6";doc="00ix9xb95k3qqdaf5mcvkj99vz2p5mj76fg83hiw5pwbdv6p83j3";source="009jifl4fkx89157h5dmfa658wj0pvzhgxff4krpj16mlik3xarv";};
 lxfonts-32354={run="1hl703cxwldq4ams7044m02bmnvm8vkym7xyz9cb8xkaqfyqp8cp";doc="1lfrcfpn9a260bx47nw6msvksjzqjqms5d31nprc800wk2vb8sf6";source="17j1kys5hrvkymba91kp8f1kq5vshc8blv5pm0m6yk6p4kdnfkyh";};
 ly1-63565={run="04g9labqzn9c10asy6nn5s6clqq2cnbhps9jf683qx5di1pabgp1";doc="0l2dqyxd005y9k8xpca04vyzbjxx6vzr7by1yz4qm1dkccnjprh1";};
@@ -2468,6 +2527,8 @@ maths-symbols-37763={doc="0z83qf1rz84cr0b1zvwlacf24pc5r8dn1cxiiyl0xrqncl3279ka";
 mathsemantics-63241={run="0vw14g42f9jhnb4k75qlighsngdl9kkwp921iblafs39zlx0fh7w";doc="1lkm8gysyim4kjggwm1dqc9158agxng3nd9kdksyxlna89xrgq96";};
 mathspec-42773={run="0gspy6kjnx7bs5dxap8ym8s0k9i8hczi6s4s97y7av7vc8j1fb5w";doc="07mmfcd0fvhrhafsfk4sb4dvs5x8x1rjk1a2xl20kwpfpp8l1rb6";};
 mathspic-31957={run="104vf0cbxhfbgabxjpypyx16fbpyi05k14dhw5ynmlh4rv3ck7li";doc="10j7z7yb5fjqlldf8w5sm5kic6v842dijd7f4v0b2q5h1gbhwyim";};
+mathstone-54={run="0gvy2ycbk2ci2wp6i6z9xsziv8875iirq5agy34qd3qkvf3nvcqn";doc="0khylrrrpx0k2zbdkqjg3fnyzjvy3xpz51ifjigphdv1clg7vmkl";};
+mathtime-ltx-362={run="1q6rn1flg022az0078z62glkgigs4gpbzi73yappyh3gprshbg3l";doc="1c4a7jyy3j2wjnq8065v7wh0z3jxabz08amjn9wcfn942v9scmsl";source="0gz76k90vi0c2ccr5wn90dd239d1m0sha1cw5pnhn9x4fgkpsw7k";};
 mathtools-70607={run="0qkjy4a44z63igdp5gvnb7y3kb22l1x6v70frcbiwmhyagyqa5ns";doc="1q4bnkpyhf050cwla2ns0scwxjnbfxdf5jy5z8l5s2dxm5qrhg99";source="1lrxhggn7k6hma49rpq8zkfqvd86m1c45mdh1n3cn5nk8b76lg7i";};
 matlab-prettifier-34323={run="1q7i44n15pvpc65k41nw6z8gxj0nwk39mhafnmsibxh41yyxz9ns";doc="15x6lbj54597f8wm0vgf0yy0iwh7g7xv7cnllnay651zwg3z7h9l";source="0vr8cll1v3hgikrng1rilqb5d3kbggcmdy92hsdnip7dr0hxc39y";};
 matrix-skeleton-65013={run="1ihjvzsxaj5282xc15a4fw6cqj159m9hpj4hblfmjgjra5p597gs";doc="0109ify7qqbdrgrw0a8svdaqk1amm0njvawgh1ch8z7qszlpg4c4";};
@@ -2575,6 +2636,7 @@ mkgrkindex-26313={run="01db35xmg9583hkr9bpflr6rj8bmvidaqahpvkr38bks21466sxz";doc
 mkjobtexmf-29725={run="19nxq3k9jf4bypk2al38n6igpca369lxqcn3da8cm8c3m511nsmm";doc="042a29h6sq9mpy6chfkl6893zcpb3gd3gsl60xfwglivib706qwz";source="0q2i2xgpnjcx8qdkk47q7v0lmjdv88jjvl7zcybnhcaa9km8f9na";};
 mkpattern-15878={run="061y05sa0a12x23f68g7rinllkggjfghgmrq2qnan34f1ind1g36";doc="0b3ahrhxmm6lwijc7kgvn0k17fm9rkp7i754zrhfj7w4xgq6i50f";};
 mkpic-33700={run="0sib2pckayb4i7lxga35rkxvy05ix6idifcqrlcbmddfix3djrzp";doc="11pj8q1zvblsc2dyd68a0nri9zpqzrp9a6lha5dk91a2aygzaf87";};
+mkstmpdad-130={run="0pm8w517i14cgfwj0l8y29lfj160pg8mh2dlvzjilb5zdihqlyqc";doc="1w6awhdqw5ima58hb2rk28cns2vmlciibq4gmgmv2pyzdf3l2naj";source="181d0129phxwa5d9v0fa9rpm853lr0q8jvb0z1ld0b0krqwmvvqz";};
 mla-paper-54080={run="0yzfqb3x58qzw5lcyw3f6c3xyd98zx7zmz9j2rmv42r5wj1g668p";doc="0kzi1gnla04shaiysrgyz4ak3l96h11shkrxcj0hbav43ndj2xhl";};
 mlacls-67201={run="1i6zkzy0xp0zpi6drq512pil4gxyw96sgsfx9vz45rzc7jvpbbh6";doc="1wsysqqv00fdcd7v26i5840g1hlrxdnnzznh1yz7yj3pwz40b0f8";source="03m5mqpn7bq0dzynwdmhxs207617aplvbc5ra1da7wifnaradlsa";};
 mlawriter-67558={run="188kwakrn0ca1njpkgyq6z1x97ky8imxqgpyy9axcsm2wmzhmf4v";doc="0h1302wyl24ilvba68f8pjwhndmqn9n0h3nxr5ifhk01m8359nr1";};
@@ -2760,6 +2822,8 @@ notex-bst-42361={run="14r3q4z35k5n0rl2igjs4lj5ic4yd14xksg1qam5klb6raaf1jkh";};
 noto-64351={run="1bq1ysvd9bxcbfql6lwcbx2878n3bjwb3akawm7z025igi7hnml8";doc="1pz1flyv3js1wfw9p57cz9qb10dd64i978z76ngmfg5k1hp0w7l2";};
 noto-emoji-62950={run="1d1mxl32brfyn3a8jpkby0kwv69gimj9wcl8y61jd2qdlfd0mx9z";doc="05rch3ybas6gds53g35gda10gia61v49kgxi3gzcxvn92595zv9a";};
 notoccite-18129={run="0cbvwvgh3rkms6akamnrmzwm6796ly5fa93qsb30bqafgmx56il9";doc="1h14fkdn5kvxagkjx8h6f6a06v7y9z48s87x52cblwykgfm70qxz";};
+notocjksc-338={run="1zrrgjjs1qv3rkpradc4wzls79l74f36a2xa7hn4fskfymf58d9z";doc="1v26xsix9zh43qx1xkkp4xb17yr9qvsbhjm2a68k3sri9xd5v5hv";};
+notocondensed-349={run="0pd6npxg9mg3fzk0xxkhk0711zfky9mqiqf4ag23c1037shgcd7f";doc="0spd1v0prl9gg8r8b6mj4mzly4pirm38jni78khazhzpfn3rw10b";};
 notomath-68014={run="04ik99znmf5a97q474p8fj4rhmggzggn9kbdyxhpwxcd1s15w629";doc="0bwcf8s46i3gb79yns1y7crfhjsv32np496rhqq197cjd1c4lml9";};
 novel-69945={run="0q600v03yrs5by11c63idvsmfiaz3jpwkz778b7xydbnqbshvxzl";doc="0z0j6q4ssxfxlgdfs3vva5ahr93bbnryaqrbqn1p137pp6lamsw7";};
 nowidow-24066={run="1w18i36ynsyldb9gs0yhv6plyrjs4762y7bglncv7bhqjmyy7y3g";doc="1l2zq2ain8nhkaa8aagpm22nvg8p1vk2cdgs6pmrydk0hhmjh01h";source="01qjfpps7ahmrwvg142mspj8gsyx21l3nr75g0v7qsqxbfjjy6gk";};
@@ -2811,6 +2875,7 @@ omegaware-66186={doc="06kzz0342h6vvc32ydrzgpqsdqv5l0jbd5finr43fmzqi5jnswil";};
 onedown-69067={run="1hzj2cyyp3zqa2wnw576cjqg6nqziahdn3vijg9y7jr0gc3372ch";doc="0a4hvgsy9i6a26k6n51dv1pdx92d4vk6p3vdrbx8mqwigwa3rijq";source="0kbilw165090a925g1p6z6ayfynv0z7zjzw2c8sca3v0ncyy3cdj";};
 onlyamsmath-42927={run="158p92zgnmicfwibiyr5qbkwwkxhvfpvngkbpbw6grbdhlwsn63g";doc="1d2znlhbz509rqzlwqnbz9b64mpbhckh8pv23fqr8058xlbazkh6";source="08znvq2bzapn0dfa7f4sd08gm5k7m3sh6hkwy17zwkc0987wx487";};
 onrannual-17474={run="0bj29lk2nlsmky82ablxl0r6k6wl627zrsv9g97hydgdmi5nxasz";doc="08c3xmyiz91623lnps3iahi5ga9941nc6bvxmdihadxhm2lk769z";};
+opacity-pro-125={run="0rg1jxb4krbgl8d6x44fwjmyrschjhq15i50vi301apy7jiq00xq";doc="1rf3n8pvlzwa7ng1hy5x80nq4rykjfrdicyis2z2r9fp9dfffnz0";source="0bh6zgbwsbymgcxjknz0q18a5wr2h7d306jvy3ahhskjz11w8kac";};
 opbible-68465={run="0njr5kkp6a0xfd010w3n8g65bv88zx26yd4nslajsip2nzad14n9";doc="0lyghd30v6wx5cmv7sidyy39qjkng3xlazgg50s6iaydld8hk608";};
 opcit-15878={run="1g54f5sv05rg1xxpydsakjrlckmh1wq0p15w4q0935iw0aq7rn8g";doc="1rx3ap93f4570d006qci6j6qi88zwxc8504gg554aak1lffazw5m";source="0242ajp415h3y20dyvi2lrp38saq10dgb6hpnmadzs7wrwxhma55";};
 opencolor-66363={run="18a6vha0n4mwgx9lnm3d4j4rkf72qx88fbzgs164arzpx4gp0ypy";doc="0n7myxbkijvqgxsvf9c2llkwhqj06i80sv81vgkxvx16974z0mg3";};
@@ -2899,6 +2964,7 @@ pbibtex-base-66085={run="046k2l3v0vzxa73n15999lamllkz18is3di7gh8k4jd7y61gv51d";d
 pbibtex-manual-66181={doc="030rhhb4xcijvjc0x1ylyk6xz5mn90wrlp5ss4yr6qlpzmq21b50";};
 pbox-24807={run="1b6xli52wbqlhxf2sk4ryighd6jaj6znvpfv6n9s1iq40ag943dc";doc="1qa0h3ahh8q990wbwyrp4glwhdhbcgzz9yp436083w8c9ang0lg4";source="15gqbvrsigqqyzcf8rda0z0kcw5h6cnk1l9pxjh7apz7i3k00i5c";};
 pbsheet-24830={run="04z9iszj9hx7la9zqqqxrsfq3b6asld4zxvrszyjqw7z3fj7pyz3";doc="02an134idar5ndk2kk2d446bxawv0xkrwg8xvgxgpp8s1pqdzai5";source="0ad7zs28d47p3swvl6kz2v1p2nskrcf8fjwy0igwy8d8qalk0dix";};
+pcarl-56={run="00rql5xrvxd4df8injsp7gz7pipvahia8bjvl30rn6y0gw2mqxn4";doc="0vrcggf45abazv1lkvmq4ynpvywsz8hwz4i1xb1imh5qbckh13vx";};
 pdf-trans-32809={run="0dr8d6szds3hlrnrw0rb7il23rxw5haz37dg3iacgcdkffnglkis";doc="1dcmcd57zv90jafx3whd0nn9hm5x7aynb5npassjqbglb9lfml87";};
 pdf14-17583={run="0gpbf1jxfjl56pn3sj50b6x0z3fqhb7d1dl8dhf31vgcj8sn9n08";doc="15rgv0fw23c4zbwlx149hhbq711hq39v1nka52mjpl7lgvvzny98";source="1wm9nlqws9g02zkk3rgrpaic293vfskfrxsn3s2jb3iz0f12bp2w";};
 pdfannotations-68958={run="1j63vhy9iwbcfd00i6gsgvrn0q2r25az38221m4758a5x0mggf9m";doc="1l8ddc4vwqnr65b81z8yr0al50p1pjdk3zq4yacqi6qf6kmwibf7";};
@@ -3042,6 +3108,7 @@ plstmary-31088={run="0cda8irxd0gxa18x47v6d1wiwwwh6w30fl9ipxdz112h67l342k0";doc="
 plweb-15878={run="0yimmz965gsb0ddvq3ck28x73p9fn08c42f4331088130l43dkx5";doc="0ad3z41r1a3wkwr7lr9hf7n4bcas10fdjky7f9ykam0244r5q4pw";source="1zpnyzxf125qqz6j3m2182yn71nkrlaan1qfwl98v020iia6vyv1";};
 pm-isomath-60368={run="0kl56njrcs2qklkr49bnkx17qd8csa5bcanc4ypxxv883895qg66";doc="0glkk1l2gkqzkjg4vwi9qd3yfv3xsm4ssi03jizy9dxrxbgl60z7";source="1ly3bh0b1xl5wf3gxvzrwwg2kglvqmaj3mb7alq5x8q2wn1sxyrz";};
 pmboxdraw-53046={run="0a1mp38f2562yq3nzv39ffwhnzwpamy74pvqnigg7hv2v7blkijh";doc="07f1n2wpfqrd62agh0ddw67fnl5qczw16640h3v5x7yw31dx4n29";source="0mqg8xkhqy18m2sbp2i2sv58n2hxf05qr215kbmh0b53lbp16pzc";};
+pmdb-325={run="1ffh45j89lzhzlwddh1kw2qk0i2ar40rwnrw10acvavr7ds8ddhk";doc="007sarl15vrznmi6w0k07z39ffps7619npmflc5mmqx9817dwzim";source="08qk641ipz000ygxr605d7sznwd86d3i3v8hpzy20zvvzb67zlps";};
 pmdraw-69366={run="0mxjnrrbmwy6bs8jnm6zk568kx07shz4m3zccp7ppxcrr4b0y3fy";doc="01cxqlfnbqzn6cd3jcm01bxnmas86lpipcihaxk13w0zwaqvyxzw";};
 pmgraph-15878={run="0mrvf2r4bv4qa9pzv90ardy5ncq2kgy3y89pgr1acsm5cspgryr5";doc="1pizlqyb0n20apwb6rvh6yfncyxnh6vfhnvc10il9j4894rii6mw";};
 pmhanguljamo-66361={run="0jhibwvph19i7hmd81b8c83g8n2dd45hj0q1l2y59lx5a21zisrf";doc="0bk405rl1vs6dv1dwn5aibld2rpa5cwd06p9s3pa6n7s8aj8frvz";};
@@ -3061,6 +3128,7 @@ polynom-44832={run="0vn9k3vci15lq0f6r2354ag4bs55jcq6571wvz3k4daym5ka57s1";doc="1
 polynomial-15878={run="10w1vq7101hnp2ifaa0j9mfccg9y4s3cyms4m63sx54lbpj6rc1r";doc="1vn0i77hzr72xkj6ka4r8n0g0nbz382z729v269x6p5j9qqmiz21";source="0hsb8yyk6ssih7fpc6qiwaf40cwn8xx4jgwqgpmfgkc0x1qkpri2";};
 polytable-55837={run="02gsan2wakxsw1niq6l82ag2rkkasi1nclf5yad2kl6c5654gp47";doc="03k3qz08bfqjyw4ymmibabbaciqz3srd2hll9np7xdphjhf4d2i2";source="1sh5wsb5i1f60sqdych0b3zjcli2h4g46znb0q6n68r4ma7xqixm";};
 poormanlog-63400={run="134qh7xsn7yxa9zx98gpd2hqx3lkd6sqc4rzcandvzi6prsjkip8";doc="0gsd83g26cafmd2alc2acqxcd79zyxkmpyiq2bw3qsasndkyfrl5";};
+popupmenu-287={run="090niwrh1h38gnqyflb232pmz5cha1mhh8wwx5hx09d9hrvr837n";doc="0zpxyqdcl2qir7hvgwa2vkqjk72dz2fmi8y9yk9h8yryalyj44hw";source="0flyz2f8vxnlhfjifvacybvmqyhh4jz6n427xb6jgmwcfypmn1ai";};
 postage-55920={run="10s3lcypskq2qmlyqcgldkg4i4a4qbbqn27v6cr6h3j4z93zir3x";doc="1zy7hrrwmdlr3vib8i8vliznri4p8dhfgkz0fx5qgc3ji15ks095";source="0h89r91diqwc1z9wzvbsynazv5k9spg2rfvg39kzb83lipxiqwjf";};
 postcards-21641={run="1glfwj94drccwmmsx6icc9vyzq7w8kvq6flkkbg1bp0rrkjf448j";doc="0cvhgz34mplpjzzdpy2bxblmz6qxxlshadj8in810g3y22v39khl";};
 poster-mac-18305={run="1b1zq9ay8fxqn9593f8n10zlkirw2b0piic71b9fx6s9a7x82w7a";doc="0wc0194ixbrl722a0djm704fmbf49p7vxk5fyv6d3gyznja54fxz";};
@@ -3230,11 +3298,13 @@ psutils-61719={run="04xwjilc64d5zpbngcsr6c6gvm3857wf2hsyag32v8bk1pjag97f";doc="0
 ptex-66186={doc="1dk8rvadr1q00bjizj567lzjp5l47pr7miyk0ghkajbiiwbqi0kn";};
 ptex-base-64072={run="1h14n8hj9xh97y2g8fnz7q3vrzmm7nkk1yj9194v0y6kjggf732h";doc="12nxgvrinkd95hiwczd8nykiyldjyvh8sk49m2j8hl9g4g6slkg6";};
 ptex-fontmaps-65953={run="0f6cijbr26jjnba7g5ffyh8pb0aihdfv094yyxhrp2wlf93ca4jg";doc="00lx6cv5sb039k3wzjsq92q9x6a2q6l96khmj6rc0l06xva4j6am";source="046jbs402n7g7dyd1akqwx382rkn9m7cs6qr6nz1cpd7c56kfb9n";tlpkg="02z3c5jkwmrr61b6ivw0dx45jjgg7larkrhjzg4mr2dha2667hmg";};
+ptex-fontmaps-macos-94={run="1g183wih3g308fw43q9gak48sf4x5as70r2kryl4qpg4nk570fan";doc="1kb0bjhh8w1i4iyv4yjh3ncb2qv6pab6qv1wbxynfj61rgacaqxr";};
 ptex-fonts-64330={run="1qp1linlsyyx2v4v5l2vjvynw9gpvd4c1klszamp2fcy1wpkgw49";doc="0iqy6k6x96qqg2c8p9cn58jpkqq8hhnb20852a39whgvcnk8awhp";};
 ptex-manual-68147={doc="0kvq5wx7rz6lz9a5f2fjk1y3l8sbqm10jc80s9irbkhv8rhkg8ar";};
 ptex2pdf-65953={run="0s4b60gc0wg4wgxczzr2h1xlic0rk23a9wvfy76vysqzlsfmh0xl";doc="0ky2zh6a5d6w2aq8k9wg7p3cvp8l4wihfjlz3sir3ggj1rx2x6j4";tlpkg="1rikx19qn1av7hrihjviqi1jgla1ncw3fyv7mjav490813nk92ah";};
 ptext-30171={run="137amhihk598rhaf0qmbahd9spqivzqrmi53y6q3mlzhlrxg0p1r";doc="12crg85znvmpr5yhvr4yr6riw037zwcpwpavp1vb1nnd9zy99ya5";};
 ptlatexcommands-67125={run="0srsgh0a8hzy23xd4a3fa168qx81fixakjpryd3db55ygrvqlvcs";doc="02k3c7nzrsgb86zkhc8mxl06wdalw9cdrp5grm0kaw0q5yzifp9f";source="1wd4k71xrlgdxbix3m2dr5isj0am8skdr1di00bji1vj8fvmdczp";};
+ptmsc-32={run="0mq6jvjlxgcd286xk8f6b2w1xrk8vgqddigbk1dy8qw08763596g";doc="1bi8s8ff1xjhrhgbnz9hnck57d1p06svcm5zl4a4wjrks22as4qr";};
 ptolemaicastronomy-50810={run="13zs1n17jsiaavw98g2ggfrmb4pbd48qscqb918shai2ffkpx8lw";doc="1r0c5rixwam85wchqhf405h7mwim88616ycy1i4zv03hby18156a";source="1aacl5pvqww0j2kvk7k5ikn43qhj2pqsxh47kid443g56hclkzwf";};
 ptptex-19440={run="1p3bahmdkxbdgczvx52qhyn2w0wmdzr8061idf0kpbwvl0nkw75p";doc="1ldg6ljwf0iivd0cxb22sld2q2afwfb83ac5r6jxjcfr5ac7dv0q";};
 punk-27388={run="0jywh76pckajz8m9c9li6vvybjwljyzhk7hsn437mswbfdd5f2yz";doc="0lbly72hl8a5996dkjr5ssnzklbshbypxymp4zgdvb0i033pd0r0";};
@@ -3270,6 +3340,7 @@ qobitree-15878={run="0irdc2w96ad7mkgm6jqwia7lk1x4557fm60l98mc6kpd3a9djzgc";doc="
 qpxqtx-45797={run="123dfaqzpl8h5ia08swjmj4h05ncz3ishsh6rbcm5px35ccrgjld";doc="0ng1h0yhclki35v1w08r2di3dvf9rp78r43dfa752zr8agrfd713";};
 qrbill-67724={run="19wl8p36crfgyzad9v20n3j8ad33r7yww9gn3z3yvvggdqpsda0k";doc="14hfgxl7rl026cmbh2cxnj51fslm1zzfnc5pv33gqzd3nzmbs1mr";source="0g3aii3fdjp3ps788b108jj7ggks4ndzhg071jqca0q5xhydnvph";};
 qrcode-36065={run="0vs5sg5hch0c2rxy27yiy1c543l2fnqinr8nvsyr288fja0pfrig";doc="1rmwz89yxlgrypmki8xanqc3xxm10m9zc2shh5r0fzwmsfssri9r";source="115wlgvpxx0vkb9d4gfwbqamk7sfmcfd11hxbfr8khd5hv8asvpi";};
+qrcstamps-122={run="19gjfz624zsk502hsc0spmpmk0nqqj34csfc63p7d7c3rcip34wb";doc="1qv266j3m7jgglxlaj2nic65pca84jnkqkahhg3nibaiyq466vq4";source="1g3p2i5vfqmir8ssjrbmbkrgfrik09x0wa5jap9ay1x6m8xdahn1";};
 qsharp-49722={run="1lrnzvlalznyxmkwrn9nh3x2zz74bakiq09dg374js5yni36igf5";doc="091kiiicfinn5cxpfhhb66j3hkmv80gsqd1b66xcz4ghxan43ywk";source="13923qlhbx52x7h3v0iv6y8q0dz8g2ikvfz9m0lh9zwjcwv4mpxy";};
 qstest-15878={run="1xk4vqqics2iwzxck416za70cksx836qrsm4v8idyg9kscvjr1jp";doc="19ddnrz4wjd51h8g0z40db53wh0zlr6m1nfczghc5b26vvcj14y0";source="198xvadvk9fb36kxzv1wpis5qb38dqaxsqva6l7l23kz3sb6k849";};
 qsymbols-15878={run="11jlwr2pwrxck0xcw2szql0rdynjr2pk4jgzlqkpcardibfr385x";doc="078qxbmv1zgg73a923sbfqnwmdwg1qkfxra5r8dzi8wlq1cv29ii";source="01lmlclv9rlkga19mw4ikngdpkxhmhq77kylln8kjhcpa1cylk5c";};
@@ -3303,6 +3374,7 @@ random-54723={run="1y4dn1i3kmd99b5br7a2j6ppf0ikzp744si5p6m5rmvg4vh1jh69";doc="1g
 randomlist-45281={run="1kwbg73d8hk4wh69fajl1zqyvkfyfxzyv5xykknpa5s67pxkh9c5";doc="0r8i0ywq21c1h317b3yx5ixr4b1fllgwams4yy5z13alda4wxqdx";source="1s86m5hcncfqkwlr8mwdyh3fsnyzisiw5dlg52r499wr77r5z56j";};
 randomwalk-49513={run="10ivivbyrxm50svqdhv9lm623pvmnifpwpnbhpmx2nvf4crxxbcm";doc="1lvff00h8c2fxyf7if1d2xqkk87lb6396w6mb4yfxwsk0j8j2jhf";source="169x0wy0k91kmfbisqh4ciz8n4knhkxmz2d227gzwbf80sr2a80y";};
 randtext-15878={run="11a4j40zaixjklf4rkzb17cxnfmm6lp9kph3kkp2kalz41qamc0k";doc="1g8nwiz06w4a1sdvdfch5yavar11mj5xpk631n5ym2d5g7hp0dm9";};
+rangen-44={run="1qhj976mfzyy0fp2mdr6y4n0a8955gy0pfhaimyhghbpni7fjwds";doc="0clip4nm6qrg0y0mscvvsyxmgvirp89q3hzd4rnsqf54m78ap7li";source="1zdwlcnqm3v35gjkzk2ink9r828fh8bfra53da6g67hd36svki6w";};
 rank-2-roots-68161={run="132sfajpxnl82pz9g76h4xv7fpirqgxrivz2g3mccgvb5ykiv0cd";doc="0y1rva3xz08xkw8s46xxhn6kl58dh1v9i190ffqjd1g2xxix10f2";};
 rbt-mathnotes-61193={run="0mrk5p7h2y1kaaj45fcr56smzi7ny6808k53s5442gf538id9jmb";doc="1ysaqvli3gy777a5g1d7q5brc245qqfr1fhzj0a4dwrj1gcnw4x1";};
 rccol-15878={run="04nw4h7z4k4rnvqh5s602l8h05n85iri3p3cpic4ss71ccn8c2dw";doc="0q3qb0sbhnbqwgc0i9bw27s317rbz05k6pmvhad3m8mvlsbgh285";source="0ss2436k5fbd25cynhw13lq4ns4payl8fi8lc96vi0kvn6jmkwrq";};
@@ -3336,6 +3408,7 @@ regulatory-69611={run="0daspgycq6ghpv0kr75ww3axijfy21694pn1alic75fn61nhpxcw";doc
 reledmac-70207={run="0xxzyrsrk3bq9pjx4iv0bh1k3li0rbwbdz1g3gdyir15kz9dwz3d";doc="10lzmpibqa3l8wh4hhl306ry6wi39a6y0hzzj9xanr9iaz2c2gbr";source="0m29yfjvi4x7klhr4p9rx8f4i8h250gzrwb3iy6ykrx7qhffwgrg";};
 relenc-22050={run="13ym795q37rmxhmr0d8834y272si11f0qh7lmhffrpsf4d3bhf74";doc="1hb2sdm9lgzfkj2kkbrlb3alnfjq4rw3islgdzkqbcgqp9s06f67";source="1gk7nbczw9b897idmsgqx6i8xdmi7wizhb3dyc0hir7qmivaqv6s";};
 relsize-30707={run="06sy6v0jscrj2qs7axm770xv8fkiivvj5lwb8mkf58gd5jwc5bgb";doc="1sgv3x3dky3i7xivh6pzqh3lrqjhb62g0ji0hdgmy9blfrdf3api";};
+renditions-44={run="070kxv7c579fd4kizjqyx33z36mqa1pww5nydv0qfc28388h7h72";doc="1rqmcnzz9sppx7ay9p69ygvrhmklm6zzfw679j7aipc5mrf61lbr";source="1jax874gb4gdy9gdwhj025fncxrynlgpnns0gzypwhnc7x576dlq";};
 reotex-34924={run="113nfw6md0v4522n54q63smd2g2iwm89qsqld237f32r3rdkbcl0";doc="0lapzgfp019a7qihfhf1cp2szwq98j8kmcy80c3gf1fa1x0c3x1q";};
 repeatindex-24305={run="1z4z6bpfjmgn8mkpcl1rsd9m1jxdx6lx2kz83r43d1ks5zjc6wn7";doc="1vcq9vbfw4dwif9q5ki0bq378yd4sg5g2yxr24bjav97shd9iaxk";};
 repere-66998={run="0kjpf1ywcphgmkxsr70mzqlx3mid4af7699hz3fqgs307iswj0di";doc="1fhx74lsy7wsh84p2g9chdqy94vh6sq4wi1rny9pr9cmnfxb09m8";};
@@ -3357,9 +3430,11 @@ revtex4-56589={run="1v1km5grdg72mqf7sha1laprwhhwplrklax9mabhg13q4c9k8dlk";doc="1
 revtex4-1-56590={run="13azycwjj9ihirfkcgmjrpvjha4wngmgkm6irh3388zwjs2sh7sj";doc="057yf32dsx1j3b89wl9jqrafvib8p0x6l3w3zk1c98p9vp8c0lm8";source="03dy16s50bkgj2l2zkm3z6mzf9qwhrax7cxll2p0rxxwfgvpgh8a";};
 rgltxdoc-53858={run="10wpra4vdjvjsq8n6iz33mnl69b13jbslp6ccf5b61va4v66z78l";doc="0xsz70p88ij6djhlf7n1718fxqcngfxnyl60h3ia0xi1gjzrbk1c";source="1vzldzdqyiqfaims3a8w378k4bfwxyznmw6028xvwrk7abq1nr4f";};
 ribbonproofs-31137={run="1f7j2v5233fvjzlrlfliy18gy890mlr2n2fbqfhh88f2w3z4nw2b";doc="0gqbakw5jdamy0q4rx8y19xkdnb7v5arpkjmmsxhvv12pk2kb3d3";};
+richtext-282={run="1sv7f7pwphk5hgm6vfsiyp2x60x5zd1lrgvqxa54syi9ivgq22p3";doc="189xsl9x7104yw1dd3wkbgffvg6d6fd3mb2v0vw0nwfk7633wcnf";source="1bd7fs1m5l85awsrnks0jiqildr71z8b011gggzrv7gvrrqwpc86";};
 rit-fonts-67659={run="0gsghvmn1va4idw2p62r0a4vr5pdy67kk75f73xpkhsg4i716w49";doc="047lhzb7h0sq1bwrh0a04ank09apii7rh9cdrx77ngrnrk2fz1a6";};
 rjlparshap-15878={run="1af2a5fmzx1mmk0vprx8w18rqgab0dcm1c7sfvnh7v59lgvkh6rv";doc="1is0ny6a5ndhgl441vrv7ik4i0br90nlcddiabgmshwyn87kiciz";source="19kvfg03r3nr99a9ylk3yr6nnq8r7cvfp3rsi2vi10m19jz60ssl";};
 rlepsf-19082={run="0ycf0md4d2bz8003s0q4xi6qdjspi8z1dp5040cm3qm25p7jsrf4";doc="1asi443gvl34m648ap9j5an6fx5x94s3v4dp8bqvygn615jhd0na";};
+rmannot-320={run="1naqkwzld72al769bkl0gdsrsnaqqxbjgkmqbacj2acdrjpnagzi";doc="00dp7390p0zw4bl92wg97pf7di5sgl6gfkmlgy0x51mw0czp92dr";source="08l396nvw46f1b6hgbzkskl01c67g0392f1i51f2vlc58w7gdwil";};
 rmathbr-57173={run="1jlafpdjryj0sic2zpn5f90754ydnfbb74x8b3q19klm3n20bsr2";doc="1nfcd9ypyscqv3ghlaljrnj4rm2md5h5k6yl173n15zrr56sxkfd";source="08mzgxkwk6frzgd2hq8fz30dliwrkrk23xmqy9p0qjmq9vi7vbf9";};
 rmpage-54080={run="0y292gcfkj0nk8090iqnlrx9mhvh545im2xms080kz0l1847frpc";doc="0rq7xjizq8nwg9zk60gjd9vcjvxyc0xaldc4304nyihfjxfyd00b";};
 robotarm-63116={run="10xlswn7bkad45fyv9j70pd77319mynldwk530y23lc2874s3yn2";doc="00qwsv5vxidjzkm31v21sbzd6rp1pvz2vrs66gmlm1xbfsv4kd0p";source="18zffnyyhc3mp8xpw7bc52q29z3skqfxg6h6x4b18mi9jpyd2x6q";};
@@ -3519,6 +3594,7 @@ showlabels-63940={run="0v3azvk9minc28bs6n7g75c0bimnf2ilw1379fd8hic59h1vgqja";doc
 showtags-20336={run="04m7f6i3992p93xz9rlfa0vnil6h9dyk7gy1v7ih47f1m2awjak8";doc="0i0iaz4hlgf52g68znl5a3q366hd8ygad2khjs3y7hk1fwqpz45h";};
 shtthesis-62441={run="09g79h7dwc0v06h06svj3h43q1xf31fli33xxlqnckz28i1a4y95";doc="14fqspd33n3r642mvmiamswjl4qjda2g7p62amxs69s64cqfliv2";};
 shuffle-15878={run="0laiw8v6izp53c8y0jf4k1nb8brvs36gd937nz2i2cvnpghz98if";doc="1wd46l86h8vlxpasvhnvjimsfrhrbs56i767v2h7bdl8yp751ycl";source="13qz2jc0f084acxdsf99fj22kbsjkr6i3y7pqzh1g2jd4d8bbw8m";};
+siam-365={run="0aanv48fdi2pgngjz271i94ypvig0hcm79bslqffcdvwd5kvr8s0";doc="0h3ff664dzir3idw8s0ajg0x6mk9r41f6ajdysnqs7p0m095lawj";};
 sidecap-65618={run="0g6j4mh0nxvdvqyaz0b0756y1xx55zxwrn761xz39mmw3sca3yzz";doc="0yynp2qmq6df47fzns8jq5hkbhkj8p3il3prq4l7pg1129278my0";source="0h0s7hpmx4ha318zkz6caxq2ckvwxxv2fbkjy7a3pfs7q2x9fal4";};
 sidenotes-54524={run="1ip6ybhfihbbzflafcqfhspr1d1x44285msahf7f9ilmhd4536x5";doc="0f4nqbw2y36ymgcj7ywy9gf94pcg09aqk4kjpankksgwmvyjbsxg";source="15kz5d5038vi03siq6lbbf97nng1024hx8zzgrasm304sf2c0ggl";};
 sidenotesplus-69176={run="147si778pbc8vj4jmclsp1qkjn68qli97b2jz8c5ij3znjaxk42v";doc="0vb5r7bxj9xn1nkzmqnxh32ar87fy385rf2zpggahld9v6l7phbg";source="056mv9jqp9lgysgk89hh9wwbnwi4q477zc3cw6c7hkm5wn0xcx7w";};
@@ -3585,6 +3661,7 @@ spacekern-67604={run="0jf5rv2kqzfr2ji8w4x3cgli028rhnndz5xm7l54q5m5rqczb1ag";doc=
 spacingtricks-69048={run="0ahyb2skb6bl3m37ppzb569y539bi0njkq26wkvf0qw1g51irvz6";doc="122xkp4s2wqqza5nxlibxyfsxs21n20xn3y5i9lym0hakpj7112m";source="1mbb835yyrzpk1qlqci0zbvwd64amxqav0z3vnwaxxi14hqr9laf";};
 spalign-42225={run="0wy2kliv3mrcqvandk3qbbqjbri6xq69d5jsi80l7qdiij86z3g2";doc="0jp34h19q4588rli6k0v5kg47j6i1gjpjgk772fkb7l0f5wln7k3";source="02qzd21qzb8s2jsip2fr1jgf11xd7xmiyi7fv0s9ylyfr259c5b1";};
 spark-otf-62481={run="1z9k0dnahkq2nfqs3plpyb3fdj48x8vcav0ahykd554fygv5h4x3";doc="07pq90xx911rdjdyr0sxg4zqfg1yb5kn43xc5l6hn0y81m9j151d";};
+spark-otf-fonts-71={run="1434c0554519ymslawnpz28mcc0a0yysvckg11y59ssnr5948ynp";};
 sparklines-42821={run="1mb6c3mial9ashhvmjhynczjpb462j18qyy2an4ckgwgc46pwhp3";doc="03j6xdkvsv5p71bifmggf69w3s1n7758yii1caz9p9bcqmqbnrk9";};
 spath3-64818={run="1w91n8mq9bzf7fwfwwhpqn8j5w7plc4366a5pw56x2212n75pzh5";doc="1gy8n6rhxbqf64gh4xbjvy0dz484vm53ld3i6graly3qzdrwkhdq";source="1gy5p59n76lh0k961cysc3qpnnhppbcd7dmspjijca4fx2v3ckkl";};
 spbmark-69927={run="1izn0xfdc8gc3apn2z3f0593p036mrpcdq7vb53ygavx9qdyzfaj";doc="0mx9ggr9zirkb0ddqsb9xak32vyg987ddhkbkzhk7xjg2q62v0lf";};
@@ -3787,7 +3864,7 @@ texdef-64967={run="0wi60appvgs0h5690h8qqvcmsq2r6fcxais2jqps92ryy41s2v68";doc="12
 texdiff-29752={run="1jjzd4grr3ip6gd8xmhlawhdcjfj1sqfsa06rxrpziklwirw6bq4";doc="0f7q7cszy6ca6fmwzi7fn6p72szgzyj9fldvzz1rk3ywkhsnpakr";};
 texdimens-61070={run="0fny36zd88qkcz7k3hdxq2qr41dmk9j88skihls4vwf350fy8j98";doc="1qls1hqs6ypmsg4rqa26dp98m6h7zq18wdg9n6g6895jrmj10qdz";};
 texdirflatten-55064={run="0q2m138gpk9cvfp19jvsw746mkxa613c2204qfxw1bxw8b454d7m";doc="19iiznql82a34d2yhzqcp339zszbhfz9fh0h4mb11696mj8rx3v7";};
-texdoc-70583-tlpdb70616={run="1fjaccq12gsax9ka0bkisrbwnflf91lrjfkw7l0j46gwwy5cfabn";doc="1xrh0kcwfflhbq206acljpcbla04pps01igdvqmzzfl6dyybgjgq";};
+texdoc-70583-tlpdb70616-tlcontrib378={run="069p7bfirqlp95afknxs1jhbmkdmrbdv3v81rvclzx3y3na09fa9";doc="1xrh0kcwfflhbq206acljpcbla04pps01igdvqmzzfl6dyybgjgq";};
 texdoctk-62186={run="13j0c5m12if8jx8sp7hlirz33y6l2jk8lvnms7dalz52mxz8kq4h";doc="1k41z2lbfjsar5rl47xnk1adbcnnb4w97bzbgf2rnjhimd1gn9hq";};
 texdraw-64477={run="14vg45kci5pffvwdqnnb0dv3fznfaay3rg0fjiwfill24ifms14s";doc="0lw37yi82ir8zn2ii2x88f871843y2was3xwp7p06wjanr1jwc6h";};
 texfindpkg-67027={run="04igpv1y8gw945z4abb0wi959wq9y0xwzk7ymlr09qs8zcm0xv6q";doc="0gddmzndg4cc69173ssp4ncz0mmcw575fffanmdxp7y5w7ggrxb7";source="1vjbmin6jqv4k7qc0l8gd27z8gk6p87pw35rgqp0f3h0pf3r62b5";};
@@ -3858,10 +3935,12 @@ thesis-titlepage-fhac-15878={run="1s9g6h020ahv404mxsfvqic2im68qnvb425cyvz0bj2rwn
 thinsp-39669={run="19d23nm17nybk0dda4l05dsbs1695fk0kl86vc713l19mzw4l7fw";doc="139v4dmnbhsd3nqlp9qknml0glfmh1f9dg0nnixggf19lsayn27p";};
 thmbox-15878={run="16c6p3n4zc2726adj8z131h03gbzyhmh5bj8hzc286p96131swdw";doc="15mkfzmy0141k5wgspngbwnnldf0i1rvbmq2bkzcpb72v9vcj8fd";source="0lv5mr23wwhig6r9fyy7rlv2cqxlr35y3g89i938w35s9q25xx08";};
 thmtools-67018={run="0msngnpdpqpw0skchd629v72wnd9pn8s1jijcyvqzwy88k8i8f2m";doc="1lyc17i46x1v7xhxl7qf8hpjn3y9r7da4lycpsfijmlscp9q3c3y";source="13zd5sx1nh9f61jwr2raxkli2y42w2dr23j5yjjfwfk65pd8bfq9";};
+thorshammer-334={run="1bz72p7pzjlj9z1h255nrdg4xmvkxd3ylw54w96bd06khjv8a22p";doc="17lsmdqpxvidd9lb8k8px28n9mf80c0ji4d7m1nsyy7kmvfmm9ym";source="08c3fqhc1aiky1q1kkigr11zfnz9cimkdd1andbfr58405i7ygks";};
 threadcol-28754={run="1whvgb3901wciijafawy5pgnr4adpix2a6ph2v52kwglg68s2ixa";doc="0dky94vqbqrba5hsvgs1sllwy6cxmr6mlr6zv6qgn1yrrmjxs0by";source="1qd96xl0h8bnp5mqbh8mprdfbw1bhvp60dhj46hqyl4w7f61jj20";};
 threeddice-20675={run="1r5cssaj6qxv17n04pgvib12a7b7fnxfk3qbf87mhs1xpxsh6v1s";doc="0w7f2dfy6sbircp8dbw8s28s4bxbqnmz469c71v3qcaw6hgw3y2y";};
 threeparttable-17383={run="043vgdllz4k8fcclyw49515rcwl03albnmszbqi7sbsskmxnzck4";doc="1mlhxgv9q1gnkp383vinybzh95fd49dgz4x14jnjilhjabvhgyid";};
 threeparttablex-34206={run="0ipmhy0jpx38sy1jyyw3ab953cyh95ix4qwrz1ywhi54dn6ahygs";doc="19mk0y6nn6bn7gmn7vvlbijqdcjp2br0s632lmhnyhwz0d4xz6mi";};
+thsmc-33={run="12li310jingk68grxyxss88rw4h131sjz2w6x87v5sm8km7fl2v2";doc="0vbnvma6xyjsfxbf4q4xy4vw7z85bgig8ww270rkz54x7qc3f0id";};
 thuaslogos-51347={run="0p5xs731fjvd413rg4lcp289ijk1lxa5f0c9arj949f6s0pgdqfj";doc="03a24gn5zzr6ma9q391s0vsg7qqn53kbmpw86a3wlyycsrz9ipl7";};
 thubeamer-61071={run="1y0qangc89pla53dkhxx1xm9n3bk4ngslns6lzdgygyqk6cslfdg";doc="166kd79lyqb7vbgwf1aqhv9jxmjspdfx7malgdq1nizari9lndc9";source="18p9zh00g56kxxj38djjiwhy4a6mfgmjhak962ph9d6k34gfxa6n";};
 thucoursework-56435={run="18f3gbydg1z6hiaidqw3j9yqybzvcp9ykq5a7frbd3ww051rz9xq";doc="0pq5i3kd19ng122nf1gd97xsc8gd58l5gplg7iswfjykdk5zv562";source="016r76nsk9lnr2zkkwz27r2i35j154rlnk5izd11rlmsyw3ix7l0";};
@@ -4151,6 +4230,7 @@ urcls-49903={run="15hnqy2fxqblr9db4h2r38v1h4iwhk5kcm8qm9war1c1pgwg2a6l";doc="0ax
 uri-48602={run="1mmxhxm4y7qsvq4kgdnq2vhid360gcgq0yxbcgw46k56hxd61kln";doc="1zadcddyfrgfbrsyl4461zwz8g3rjwypixvmi5ny8f80z4igal6a";source="1w5hbpzc5xka2z834hnzx16ky0kdx3x4y0xxs61l9gx0ygqkzbpa";};
 url-32528={run="189lixyamvrcpds2i7nlh4w83mk5lnk73158kcw3qjanpncnnn1f";doc="1xragd7gak0vzj14f7dcx5hxg8plh47ncqdb1m5liaibrdlhgpql";};
 urlbst-65694={run="0kq36hv6hmj82784c1cf815xgvpcdzgrv5ppniy921yxqxdxn4yv";doc="0c7i74iybjra6mmra82ny1bs09j3qrvqri485p4h1cz6195v3wln";source="14v0wynzshm4qcical4q1vnvmx34ds00fq1733ivl6hr0sj833mb";};
+urw-arial-17={run="08g600gjmx2bsvcmhjxsgdxlmgfrjidqd56yynj9i4skjdq3yl9h";doc="1wxiwb8dkrmzn99jj0cldmyxw8c60yp8dza746adc8g8h06y7y5k";source="0mfzh1x6gd9yrhaazsip0igpwpgnpp3n2ra8bk9k8j7wxyn7sk6i";};
 urwchancal-21701={run="0hlaimb12imiv0h7khcaar4xi5dma11bqcrb2b6imd4srgg9b50g";doc="1mzfmfwny5mzag8wf1h3k4xbmbzphwqv6r74sql8wyqw53s337jf";};
 usebib-25969={run="1q38qzz87nh2hbmml3b0a4919dgk6d5rn0z5bhrc4ip27dscvw07";doc="0byl3xhiz3b4hqqmq2wi5fdbshh5prvqfnhjcgjk619bn99cijxm";source="0asby43xsd35aazh2sncg639x91f91shs25f6f1127rskx5fd7vp";};
 useclass-70447={run="0cdxhh52643g3p5rszasqrkmvbbvjj211qkhlhmb5xdq4jsvkmry";doc="017x003x7cqq2bmhwp426l5lqm1bp95sl9mz6l4izk94y5jsyi97";source="1cr238jqdamc4pyq4jrmsdzbihqkdgzlb5k8g12d72hywk1brlid";};
@@ -4191,6 +4271,7 @@ verbatimbox-67865={run="0pgim93ifd9mnrx7fkl9fprgf33wp7m5anms8qgzny0lxsm1fafz";do
 verbatimcopy-15878={run="07syldn58zwnwxwdsmq63qgr2nb0bkl9di09knska9jk0c50ql1j";doc="06awpisb1y773xsijrifh0121pq6fdzp2ai0snxny5vrpmyp412n";};
 verbdef-17177={run="1dy1h0vcknnizm2f3zggga85slga5p77aw3ll5ca3kx5qxp1xqhl";doc="06zh9v72ywrg84wlb96p0y28sn9919pn2xjgqhaii6irdf3hmlma";};
 verbments-23670={run="1iv716hb41cy7bc7bk2420lwdykpccyg6wxvbxb8vk904fsgdk2a";doc="0hzrzb6m8iakip93in80x6k15b08z9xwjrbki12d28xdadqkpqcc";};
+verdana-64={run="02vzb9l06hpybj0k6rhy710gdp5hyh5d5agxmlddiri331b4j3ws";doc="0fmfx9p95rrs6bimx29vcn0vaq8rnnr85qdrb31164xhvvz1600h";source="18lydr6lgr1qmsjr1fjdxjdssnzlwz76izrjy47jl11siiwmksap";};
 verifica-56625={run="0i5bh8j5yjvql6mywfs617mh3pywnqd7z1m6158r3jpwyn6ki25g";doc="0sinc5ha8k3nk307q0piqwj56r2bh4pbxxyww29ygalfqjr755bb";source="1zn10fr9kv131w4id0djycy7492ch7gis27gbr5r02ydwm7nny1c";};
 verifiche-69726={run="0c706gskzpr0a379a3liwad2d1bavpj2zpacdkdm5vw6vxnb2y4s";doc="0rahx5d5gkfq8vyshhknvfb410wc8kbmphmnm0h7b46c0f1r8x8h";source="0sgxdki79pm9933gp8zd8gbklfqa4574g1if48b3y4jh2ayb03g7";};
 verifycommand-69389={run="125r3ncvllap1vmnj1wz11ir10223fvbgsy233qmg0kdclnh4v54";doc="12j8v0r2jay5f1w20f7yi1kl4jdfqrv2ga5748xksds7jj0x7im3";source="179642vhwmgrmlvavl5naxnj1a3279clgjyc090gqw8vg8hbnccq";};
@@ -4208,6 +4289,7 @@ visualtikz-54080={doc="1q0a1mhc330z8cnhghp2p46bxsmzz8cdba8hcvssglz0gsq5z5fc";};
 vlna-66186={doc="0nfb7mj6y9d4n89z59ppi96grfylwky97mxcv9rjflr5kpqlpga2";};
 vmargin-15878={run="0k0qp68wnfr13i2prx64n463g9xa4cf6y656m2bc735pvsa5ln78";doc="0l1lv0szznc9l5jz261nkcpq6dq28869s6h616rama40kqpdm0bh";source="1vwydnpsd5ha4g86dg2q5s012d6l3yrksc580m41q3i67npb8chb";};
 vntex-62837={run="1857xywsc16rgarwhj30jk9mfdw62483g31gsir9rgibpxdjchsh";doc="040364kv9mizvb2bw22in4z6smzplx7jg9wac7h3wl7739qcfwgl";source="0f7il38l3yp8v6yxgg5mszgiki9z0as1s1i99ky50bvvb049x8zg";};
+vntex-nonfree-14={run="1y73s89yivk3k5xv55w6a3cmbwl50mk9pr0s9vrjz64j58112cnp";doc="1ywbwdf2pmw5hfhyrmrh1wsxlnqqgjrynp2xc5az7mcyinkam06q";};
 vocaltract-25629={run="0af79zsabml28hwhf2nq19s1sf7p6kljyvz6c2zlbx96a5k9mjs6";doc="1sjvklf54r6znggylk2wyf1fw806v8msc2g24ibv4p1ia3da2giq";};
 volumes-15878={run="0jl7n29bdwi7m74zb6alp0c4aamic3776n5bd9xcnf5ihfmh9ssv";doc="0052j7zhnbi20x6hsxv68ls2byqci2n4crssb243diid8yc763ac";source="1lvc7fhdblb5ys2blbm0fdib5y311nz4l6xll1zzpsvbwpcc8imp";};
 voss-mathcol-32954={doc="1c7kzk2m2i8f6vqywnzfvcmv11ckanhcjxf72p4rgivw8f0lbwjm";};
@@ -4227,6 +4309,7 @@ wasy-type1-53534={run="1zkhqyh72q1w6lr94a7164myp5qfmj119qim58cal1h48n3wypcw";doc
 wasysym-54080={run="1i8pvf5yfw5j0rkcpy6v8czvr85p1yk18c8h18iljgsdvfj786h7";doc="07lhw9ss609gjlhv9f0bbyv3z327v3jqblfwhcspwg2sjvazzx8l";source="1i7y0si6mbd6kxbbyvcfak46hrcf95xv8x6nc29nc6adqjbygkiw";};
 web-66186={doc="0iiyzzrgwakw7ipdnwmjwcrqayzq4yn4786zlr9zirmmj34hpamz";};
 webguide-25813={doc="0wid2sxrif3mm3lrs0s6pil949byviq4d7924yzvmf9hkrs5f03v";};
+webomints-16={run="0nnz3kn8mmfvjm7sbp5rpkkqcmjx1nmxkq2li3iv9rl1sag08sfz";doc="1yagnpj94zhfjx3242ra8dm1dydy9vw4lfpblr17djli2vmnfdfy";};
 webquiz-58808={run="1bl334im0jvsyx78g6jq9m8623xyr4xz0avzfaymhs39dv17wsyr";doc="0lwc3r3w2d7lzz39ilncbckmvx536z3wvz84jlnv3flm2dll2z7s";};
 weiqi-70179={run="0rwysz41acvsw8hjsxa5rb3nhq9cd096kgc05rf3zk6rdiy0smhr";doc="0s3g2ymfqz8acrqgb1d375bvxmb21sxw16j9a25xaap7wz27xry4";source="0fzj1cyxj505vf82kzjg7jy6ifk3m5pwsvmh5m6jvr2s7d2m079d";};
 wheelchart-70518={run="0z59dvngsyabg6ycmvj73nj23xaf2zkailm9p718mj8sp8nr72rj";doc="08zncid0bxyh5i1xigdk5kdnaplpa0jf90wlnd6srxfrshy4b7rw";};
diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
index 6848c404aec3..15728887b2be 100644
--- a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
+++ b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
@@ -9,7 +9,7 @@ $a}
 
   s!^depend frozen/0$!  frozen = false;!p
   s!^depend frozen/1$!  frozen = true;!p
-  s!^depend release/(.*)$!  year = \1;!p
+  s!^depend release/(\d*)$!  year = \1;!p
   s!^depend revision/(.*)$!  revision = \1;!p
 }
 
@@ -64,7 +64,9 @@ $a}
     s/"lppl1\.3"/"lppl13c"/g  # If a work refers to LPPL 1.3 as its license, this is interpreted as the latest version of the 1.3 license (https://www.latex-project.org/lppl/)
     s/"lppl1\.3a"/"lppl13a"/g
     s/"lppl1\.3c"/"lppl13c"/g
+    s/"no(commercial|info|sell)"/"unfreeRedistributable"/g
     s/"other-free"/"free"/g
+    s/"other-nonfree"/"unfreeRedistributable"/g
     s/"opl"/"opubl"/g
     s/"pd"/"publicDomain"/g
 
diff --git a/pkgs/tools/typesetting/tex/texlive/tlcontrib-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlcontrib-overrides.nix
new file mode 100644
index 000000000000..57cfe52e1a60
--- /dev/null
+++ b/pkgs/tools/typesetting/tex/texlive/tlcontrib-overrides.nix
@@ -0,0 +1,40 @@
+{ lib }:
+
+oldTlcontrib:
+
+let
+  # pdftex-dev was last updated in November 2021 and it has no build
+  # instructions, we can safely drop it
+  orig = removeAttrs oldTlcontrib [ "00texlive.config" "pdftex-dev" ];
+
+in lib.recursiveUpdate orig rec {
+  #### overrides of tlcontrib/tlpkg/texlive.tlpdb
+
+  #### additional symlinks
+  getnonfreefonts.binlinks = {
+    getnonfreefonts-sys = "getnonfreefonts";
+  };
+
+  ### missing licenses
+  cjk-gs-integrate-macos.license = [ "gpl3Plus" ];
+
+  fontsetup-nonfree.license = [ "gpl3" ];
+
+  # actually 'LPPL 1.3 or later'
+  getnonfreefonts.license = [ "lppl13a" ];
+
+  hiraprop.license = [ "bsd3" ];
+
+  japanese-otf-nonfree .license= [ "bsd3" ];
+
+  # https://tug.ctan.org/fonts/LuxiMono/LICENSE
+  # allows distributions but no modifications
+  luxi.license = [ "unfreeRedistributable" ];
+
+  # generic LPPL
+  mkstmpdad.license = [ "lppl13c" ];
+
+  ptex-fontmaps-macos.license = [ "publicDomain" ];
+
+  spark-otf-fonts.license = [ "ofl" ];
+}
diff --git a/pkgs/tools/typesetting/tex/texlive/tlcontrib.nix b/pkgs/tools/typesetting/tex/texlive/tlcontrib.nix
new file mode 100644
index 000000000000..5a6817d0178e
--- /dev/null
+++ b/pkgs/tools/typesetting/tex/texlive/tlcontrib.nix
@@ -0,0 +1,1034 @@
+{ # no indentation
+"00texlive.config" = {
+  frozen = false;
+  revision = 378;
+};
+acmtrans = {
+  revision = 13;
+  shortdesc = "Class and BibTeX style for ACM Transactions";
+  stripPrefix = 0;
+  sha512.run = "144481500c0a6b1b584f0dddcdd34441abc4ca65bf71c70dee76fa3f464a8b50b596b72257c918877445cc031f7e9310f0887fddd5677f209c63e82272d6ed66";
+  sha512.doc = "4404be12cab61e0c2a4f967d845587612cb0ca862edffd594637d1490fdd18618d6876add9c4c777d084019c11f7b759547d9c5bedcb0e410520b5125074afd6";
+  hasRunfiles = true;
+  license = [ "unfreeRedistributable" ];
+};
+acroflex = {
+  revision = 38;
+  shortdesc = "Create a graphing widget in a PDF file";
+  stripPrefix = 0;
+  sha512.run = "6ec481f6cd707f3e936485c3e26d3d2f894963d136d8193d000550470b2b1498cb7e65565bdef197f0ee3491e2db381af9a1d7717c997ab4ea490fc82da98735";
+  sha512.doc = "095d9c8737b9a4c2404b5f1d84ae9a8318a777b1d2090489bdc52980e85e95096231a7734981db2a450d1ae1581cbf16c74f3ecd963518affc4f4e33910e9d73";
+  sha512.source = "cbb0718954b953a8191614820dab57e121e082529ffb0e85e0fd65a99666c3aa37177b5ac65cc9e9d8fbbf21d3bcedcb3fa2753024f8813ec6451218e5374ceb";
+  hasRunfiles = true;
+  license = [ "lppl1" ];
+  version = "1.7";
+};
+acromemory = {
+  revision = 280;
+  shortdesc = "Memory games in LaTeX";
+  stripPrefix = 0;
+  sha512.run = "622fcf245829321a52a9982cb29592d7199e3ba6e2906886cec9ad5835b1868ba99a17dc36e160065034b5354c8f4d96da9f91108282b8f53f7dba1a7af59285";
+  sha512.doc = "9ba8c442d004804477619581eb6203570736852e03d5e209f361feeaf61e9f04fee01276359bc4d08ab1fff0a8fe2c9315cdbfcc52d814c28b89ae79045a5d40";
+  sha512.source = "8d01c2c47644b0eddb25a81b47a9fa0c83bd9668ee80230a8b9236e8d1e39262e5c5d5f8516fe9e61ccddb2a34471bc50aca2b9a5f7e2486e659e3139f087a7f";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+acrosort = {
+  revision = 278;
+  shortdesc = "Sort sliced image into order";
+  stripPrefix = 0;
+  sha512.run = "25fdfc1a5ee77992ec63e95be48e0a6b78b2268e108ed4b2d4479f15180ccc5c3db6028a8cad16443bc8f3abd5dd484045616b29d39f368a6f5a9876a8257707";
+  sha512.doc = "8b6b9c9542afe29c6ad5e42e2489523849192cbbfdd819c71ae1e08ba5d4a57e47262d1be3bf17fa1398cce7b4ebaa0751ca19aa5c31a0fdb2001f12608979bc";
+  sha512.source = "51dbeea8c7bfaf82cc2cc5b09046164d6f9d028ad70e65e44b824fec833b860aeb05b007ed255a23e242519fe1e38a392b8dae9bce1098c89b5f2cc70ed9050f";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "1.6.1";
+};
+acrotex = {
+  revision = 330;
+  shortdesc = "The AcroTeX education bundle";
+  stripPrefix = 0;
+  sha512.run = "8fd2f487ce40f9dcdae5cd003bf9b12b96d7fe6364d0f59e256966f9d252cac45d4a0a11affed62482c61ef12d09f2b80dd15d271326443a1c72fb79e05b7e24";
+  sha512.doc = "9ffeb5569f32b177408851ed3a42d19af98cafdd70656d027e4afaba987c947b954d9607fbd4bc5f4c8a35bdfce92d216191ff89ef19f2e9f3d5ce6576d4bd2a";
+  sha512.source = "05e6b8708bb674bec3510fd525907a746cc86afa690edeac34b2d123f6713d71fe3e725bf9f471b075aaf7f4d068b4f33c8dc84707e006f640a0984316cd3c1f";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+};
+acrotex-js = {
+  revision = 335;
+  shortdesc = "JavaScript files used by acrotex and other packages";
+  stripPrefix = 0;
+  sha512.run = "98c852ba04d26f47f6a51a99d79b85c6eda160797615308ceb3a000fba57470d121c84abba8b078d4947d1bd7ee146767dde1201cbd38bbb79b6bf2bde8dd722";
+  sha512.doc = "a12d2dcba26d476728690af453e44ac4a26f326dc56bc925431622d32d3d4fde91aa43f86effedf4b8f4c9310517f9b958fc56599f53ba14c0ffdf1b0438ca7d";
+  sha512.source = "45c7569415ad1ab815b8fb0a5acf12b36c32f1f1eb32d2f188f1ec3f23a26b76ccffc0a6dd19da301727ebb14ee2623b3d8fc838aadba57c981bca9d5d04c819";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+};
+adobecaslon = {
+  revision = 52;
+  shortdesc = "Adobe Caslon font in LaTeX";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map pac-extra.map"
+    "Map pac.map"
+  ];
+  sha512.run = "b79dfe6596590fcdd105e84c149c00b136154e5d9ec35d8fbb76bc6ec893b8cde2122ba266704bc043da3b3f1f4a4ccafb2620964817b0355322b069fb897b27";
+  sha512.doc = "027a2afe6d5370af69fc4c381efbd47474653685ff1ca1d0005d56009e708cac1e70c9d7d21e10fb80124ab1d7fa82d519bcea1081ca95f5f601ff88839b3ef2";
+  sha512.source = "57c4eee7868f1e3969f65153feeab06b721fb3182b1c92e6efdfa0cc08ae41e86db4e5b89172233b099979063b3c890c4109cecc191cdc194e3d8336cd0aee71";
+  hasRunfiles = true;
+  license = [ "bsd3" ];
+  version = "2.2";
+};
+aeb-minitoc = {
+  revision = 242;
+  shortdesc = "Create mini-tocs";
+  stripPrefix = 0;
+  sha512.run = "c1d7e41f323f75e97b6d5d4545c90df9748266e69ab778952d0c7f0a66c332c82634998997f342dd57af499bca2aebc9702e100dc4feb5e1163f9aee017da159";
+  sha512.doc = "daf28df2543a9ccb13c6c36e4da359e252fa6d5c12a0288e4257c598623c22c3197a427b9c4ded4a946fc6c005318a69561d3ec1cdb6475e43f199860938aa9a";
+  sha512.source = "04d3aa3da8e439d774628305d619a58b48b5f9b3204784e50838d2394c5ce457f1ea8cc73f583c59f8cc931390b32cf4fabcd4c8e5716b63ab45255bc107c9b9";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+aeb-mlink = {
+  revision = 286;
+  shortdesc = "Multi-line links with hyperref";
+  stripPrefix = 0;
+  sha512.run = "21003e5f3f0af2c675d0a7a5c16735e64f20b9c7e6c63dd4c92472ee03bd258f416b7429a8a130b9aa96f518f1fc65a8bea2e754c82404e867d798137cf6449b";
+  sha512.doc = "f08ddb4df616cabcf386f3c35e5cf0b311a743665cb28256004a8f0fe986d96ce5ccc8b8134089607297ce53289279aa4c6471ed13bf8834add44f2b0c31cccd";
+  sha512.source = "8610fcb0361ef28452d189a2f549d3d0bafc1fe8c884934a6bab0ed5ccec7cdaa69508d23249b6f596cf176062bd64c5a47e65e2e0eeb6cd2df57746c1ae17ad";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+aeb-mobile = {
+  revision = 115;
+  shortdesc = "Format PDF files for use on a smartphone";
+  stripPrefix = 0;
+  sha512.run = "f6475ffaac1776e0c8bb245022d36c8e9ad1343fddd2997949a10212ce14e61217266ccd8f4df8448c423a5f353726c162b5a9696c42bd52d7397776f3e67a74";
+  sha512.doc = "5e39a61bee3fcebed89f6f83b72ebb2b54918d44552c5e60228f36e09e0a724caa251811fa15e7543b154cd82bafde5670acc8855636913e54fce90a371e8f73";
+  sha512.source = "07d2c41ed13e7a0d459d9b92297d2c1ffbab7e91548281fb359ec39d8bfb4503b3854ea00e988e00cd9702afb09477bf9c19b457efe1477e3058d964f3d97cda";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "1.4";
+};
+aeb-pro = {
+  revision = 336;
+  shortdesc = "Items from the AeB Pro Family of Software";
+  stripPrefix = 0;
+  sha512.run = "1a9a4a70e0bba323804f0102669c50bcde7c2d294462c28dfa13d2ac95538637a5ebde3e86e8365f432183d9e7c944674e2647415f84def146b7271b70f38870";
+  sha512.doc = "0b52b5561e81326151934a7bdc4fba151059f01ce56c3d086d7a52741345e4bb6b6c43bc4e05215791a1001cda9c68bd699b2a35626db863263abfc0e1ab6957";
+  sha512.source = "ee22da230d67bbe7a6bae03282e156487e115e672c4bf01b98fccbd41612cb1c0d1643cf17b422bfc3715b89c0e12c2eebc26cef26c417c8ec0e08e009969bda";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+aeb-tilebg = {
+  revision = 116;
+  shortdesc = "AeB Tiling Backgrounds";
+  stripPrefix = 0;
+  sha512.run = "6dea82c4dc01a093140e10747e274f0ab451d1ea92010a86535a244ca1a9a0d52ae508d7846a0a8b6a788dd3b8be2dfce3a8c6272f79caa69ffcc4a08c0bf849";
+  sha512.doc = "bd5b41e00dfb984728635c7a1c1d2c2a7ef5b88cee4009d1c3826d3409e561d693647256d886fcd6fa68170002454fd7eec19360bc62b5c35ff41aebc2e81e81";
+  sha512.source = "97acbfb6e7e62df27f9ebc0efcc6afc4958b00be880012cf8ab67e44db2085604e68c2ebe19d9a80d2a5c442dda615fe2c0d916a7e6e8896a1f062710db6bc58";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "1.2";
+};
+aebenvelope = {
+  revision = 112;
+  shortdesc = "The AeB Pro eEnvelope System";
+  stripPrefix = 0;
+  sha512.run = "19fef57ee8ee04a5d140946600826229a2f550526911135b20472c0e04547b36a0d8fe3e938888b22e0559918eafd71f788a65d1b77b440f94d2eaa0943f69c8";
+  sha512.doc = "50596d208524ea7b225b80cefa20342d95cdaf89120f59f844f1ebdb17c7f87270240308b237a35c62bc12cef3d31e1e5cd05b33703c46ede213440ada7e009a";
+  sha512.source = "164c012e518eeacd83133c1982045194fb479eb14e6db79f03161e18d439a265257bb675d5917bc186048acdfc1fb407c278d64eadccc029b8bfb643d73c767b";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "1.0";
+};
+aebslicing = {
+  revision = 47;
+  shortdesc = "An image slicer";
+  stripPrefix = 0;
+  sha512.run = "21d4b754f5137c063d059d0f2395eeeed316aff823306687f56d45965f87effccdd26dcb904924ae35ed58e99cd4407fa860a129b52b91cf721f8308e277ca06";
+  sha512.doc = "eade90bbd97cb9b7b8384d95bf3914e306683ca21cd9f58bfdb3636f5c7f675ed5cee5ae79e83852159ea7ab4492fc3e3edbfbb3783a60026c0ba359206f5dcd";
+  sha512.source = "cd471d2cfa9cb9a5d5d3345d5bd90ce77c2e76923990c4b829fcddee9bcd1344bd6dea24b71ff7d0122275ef91e8e8b353eb53935995a9070703999f65468fe6";
+  license = [ "lppl13c" ];
+  version = "1.0";
+};
+aebxmp = {
+  revision = 46;
+  shortdesc = "Add advanced metadata to PDF files";
+  stripPrefix = 0;
+  sha512.run = "4e3e35453fb1a474148e574f0d8c13d2287033a4090bb83c12958782de35ba106a99df2eb1388fe57fec8786f94967245a0f37d6f3a1573ce22752cfcf96010f";
+  sha512.doc = "02f54a702123a26a0cbf479e5da10faf37bf12abe15930eace9f77056f7a4924f54443c3b61f56930eaa27b1e195b6c17fac3206c1bfa80f4674e1f430496704";
+  sha512.source = "eb29164d00c698fcc0712ad0f51f8b247c82abaf86124f3ca6b745bec5fc9d3837ccdbad6e8d3b3716ee8b1e721a09565c0a2ea3d8a1243932928f174be1a381";
+  hasRunfiles = true;
+  license = [ "lppl12" "lppl12" ];
+};
+annot-pro = {
+  revision = 146;
+  shortdesc = "Create text, stamp and file attachment annotations";
+  stripPrefix = 0;
+  sha512.run = "99c378c0d2d84be97b8cca4ed81d91223478bbab3ba224fab25a9b8697fe4bdc10bbfd654fbd4b7dd27cbe65b31d74e032f06f6f10c8463b6f60568c1e121d21";
+  sha512.doc = "75fc8f4019e2dd5e344a0a7b4da0d3436ddf68f8f196a66eb9eaaf34cb5b2c87ae38ba4de7cd533ad7a92de9c133b3624e1287362b8a62a6c7421c4704d4fcdd";
+  sha512.source = "23fb60cf67a9c55daf8874fee028e5a61cb4ef0f94e848b8e40b483d2b733ecaae1fcda0abb674e3c660826b7444d5d1d52fc832b398900eda556668ecd734a3";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+};
+artthreads = {
+  revision = 285;
+  shortdesc = "Support for article threads";
+  stripPrefix = 0;
+  sha512.run = "a480c90b090027228aa62401c4f2ca2bc273803c3a8d97dd991a46dc18796cf9a997416d9a5e6096ce23a425c5cb53362e7f2741f8f490979eb6e8666adcd535";
+  sha512.doc = "0bc2d09ac96b2af788cac6d2615990465b12a35ec31457677ef48088870a8ff3271298553e60fd24bdb539eb1bca676d7ff7e83d5aa8bce200c946f58353952f";
+  sha512.source = "479230a3dccd2f0918ff082586884d2006de72a97b0d9c03fe94ce7268e1778ef3e5ec9287d18fba1d3e290cb60a27b075bd75b559970f4e788b3817380012b8";
+  hasRunfiles = true;
+  license = [ "lppl1" ];
+  version = "1.3.1";
+};
+bargraph-js = {
+  revision = 238;
+  shortdesc = "Create bar graphs using form fields and JavaScript";
+  stripPrefix = 0;
+  sha512.run = "585e8d16e7c03bd49b29d07a794749485705f30e474511b53ef84749a594321a1ca60893fa3ae82fa1a1919716f5e4eb710eff1101747fe8d14c8fb60733910d";
+  sha512.doc = "2dbc3141888e5ff571947672cd659f03a6aca56e1a7f720e65aedc6f734f09994ff6ee1373c45d0aebc02889ea8fdae8c70ca7221627e6342540dfcd14a144ea";
+  sha512.source = "ab7f0938a89d2296729e1531fab7a3f3f58af367aeedd8cf40e012ea09dd9a1294bb75e39f19bf796711200838002ff7bb0d8875220d0439dfbcb4eef6c1186d";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+  version = "0.8";
+};
+chemsym = {
+  revision = 29;
+  shortdesc = "Macros for typing chemical symbols";
+  stripPrefix = 0;
+  sha512.run = "1bc4e0ec35ccd5b98f02c39b7ee6ead0dac278f2c3a00797eda8ffb0a9b555c183aa43ffbdfeed0b01839b0e4c5ebeff565ca5efbe7160c76140c6848897f7e5";
+  sha512.doc = "526df02afa54c25b6cdf523a10b0a1c72a8fe1c8f9cf647718c7fc4bf107f708ce04e36f3cf61d14c0bd5a9942fee829591d07f1f4d83804ffeae46ffcccb91b";
+  sha512.source = "b7573e6b96d65d74ad538a1fc14ce4c61d34bc45d8db038050298aa3b2225b94f97a2a0e517b704ce6927d8878cfd299114761f81f5eba74e3001e072ae50bb5";
+  hasRunfiles = true;
+  license = [ "unfreeRedistributable" ];
+};
+cjk-gs-integrate-macos = {
+  revision = 293;
+  sha512.run = "25046f1878c43b780356e7d143e02b0a94938a644bbe6239e34fc55c4c0d26da096941be521ea40f64faf50a8506b56b6236dbf612a37dfda2c977a5bc71ab72";
+  sha512.doc = "93cb38a9ffa1746cab37849e56cfbb022267dd76f6ae6416ed6ad972b0fa6578a9f9ba7f6fed80e2964bfaa9124ffadac372c6565e2d188c62359789ff0967a8";
+  hasRunfiles = true;
+};
+cjk-gs-integrate-macos.binfiles = [
+  "cjk-gs-integrate-macos"
+];
+classico = {
+  revision = 15;
+  shortdesc = "URW Classico fonts";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map classico.map"
+  ];
+  sha512.run = "bab0c4ced9b8faa1146041862a26aed5692df39c42b0d987828be3a70e392d39ec12566d4c637e8c24a1fa5ab518ace4804260b10c60f53f0d15b916f8b66c8c";
+  sha512.doc = "50fa8445edda88c5465445700cc546f5be0f49a7983427edea837b8c344dfa5cb90c05feea842a79c660735f538aaa17332d15d864ecaa15b587426fa011457e";
+  hasRunfiles = true;
+  license = [ "unfreeRedistributable" ];
+};
+cntdwn = {
+  revision = 45;
+  shortdesc = "Support for countdowns, and for clocks in any timezone";
+  stripPrefix = 0;
+  sha512.run = "df4cb77127687b516151748579284004667a57106bd13e484ae63e605b51ab67ba5e59a24a5aa43eab20c0db01c3b7895d19256f0d6c609a1cad5bf3eabd3c7d";
+  sha512.doc = "399d01f52c78f45bc2046baa73a71845d3eeeb43c3be1479d4db851a28d28566a8a7200365eeb0a6ac8fcedc8372ad8991c5ffd2b13ec8bda53f3cc4d18d3c2a";
+  sha512.source = "ee2298824c3ecdc75b1617b38b3386b6bf64bad7f714c260056cf5f4e0d7e47218f74620ac88f7af92497b10c872edeb11c4bb6e2efe6f8412cf5e23ab9be25a";
+  hasRunfiles = true;
+  license = [ "lppl1" ];
+  version = "0.6";
+};
+collection-contrib = {
+  revision = 366;
+  shortdesc = "tlcontrib packages";
+  stripPrefix = 0;
+  deps = [
+    "acmtrans"
+    "acroflex"
+    "acromemory"
+    "acrosort"
+    "acrotex"
+    "acrotex-js"
+    "adobecaslon"
+    "aeb-minitoc"
+    "aeb-mlink"
+    "aeb-mobile"
+    "aeb-pro"
+    "aeb-tilebg"
+    "aebenvelope"
+    "aebslicing"
+    "aebxmp"
+    "annot-pro"
+    "artthreads"
+    "bargraph-js"
+    "chemsym"
+    "cjk-gs-integrate-macos"
+    "classico"
+    "cntdwn"
+    "comicsans"
+    "cowfont"
+    "datepicker-pro"
+    "digicap-pro"
+    "docassembly"
+    "dps"
+    "ecards"
+    "eq-fetchbbl"
+    "eq-save"
+    "eq2db"
+    "eqexam"
+    "fc-arith"
+    "fetchbibpes"
+    "fitr"
+    "fldigigal"
+    "fontsetup-nonfree"
+    "futurans"
+    "gandhi"
+    "garamond"
+    "garamondx"
+    "getnonfreefonts"
+    "graphicxsp"
+    "hiraprop"
+    "icon-appr"
+    "imprintmtshadow"
+    "japanese-otf-nonfree"
+    "jj-game"
+    "joy-of-tex"
+    "lettergothic"
+    "literaturnaya"
+    "lmacs"
+    "lsabon"
+    "ltx4yt"
+    "lucida-otf"
+    "lucidabr"
+    "lucold"
+    "luxi"
+    "mathstone"
+    "mathtime-ltx"
+    "mkstmpdad"
+    "notocjksc"
+    "notocondensed"
+    "opacity-pro"
+    "pcarl"
+    "pmdb"
+    "popupmenu"
+    "ptex-fontmaps-macos"
+    "ptmsc"
+    "qrcstamps"
+    "rangen"
+    "renditions"
+    "richtext"
+    "rmannot"
+    "siam"
+    "spark-otf-fonts"
+    "thorshammer"
+    "thsmc"
+    "urw-arial"
+    "verdana"
+    "vntex-nonfree"
+    "webomints"
+  ];
+  sha512.run = "ce1db0910a83981cd806870b101bc94503237ae56ba23c66876279a8e7bb3857aded16fca46b762e7d73aeb5689d58f46b801f0c93d81e2bb6b6332bcfcdf1a5";
+};
+comicsans = {
+  revision = 147;
+  shortdesc = "Use Microsoft Comic Sans font";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map comicsans.map"
+  ];
+  sha512.run = "795570c4da4db7ecd5b69128b1f990101da3e3097d07e547c08b10cddd9b3a00fc43d6b80127d5215eaa85d81fdaf3911acc4c815658804a7d5fd035bccec0c9";
+  sha512.doc = "41cd3b43ab41fec300f21d4fa8ca02ded8131e5dcd465f972a78171731ac8dc41343cfbe5ceaafb332deab1ebc28fa00bc27a60992c2a630c562890fed1903c1";
+  sha512.source = "2aa5176e1a60264d59eaba0b97fffee8720314135501998fcce9d29d756cf3a5bb8844041c53f86379119010647722ed369ba14ee4fd50beaa895c35da90f5f1";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "1.0g";
+};
+cowfont = {
+  revision = 23;
+  stripPrefix = 0;
+  fontMaps = [
+    "Map koeieletters.map"
+  ];
+  sha512.run = "def65f9d5308da5c89bdf4e957928e798c8dc20853adb0aa1160c1c8e0bf0678cfba4537ccc198844c2292f907d0a69d2ffbc117265b2e5c94681cacd19afbd7";
+  sha512.doc = "42005b751692da67e0878737eb8ea252b547d3812f704dfbe41c9818043b0e9c3a13d91fe89b80677b148c0e94fb4249ee0b77d30467e97627eeb77ef2af007a";
+  hasRunfiles = true;
+};
+datepicker-pro = {
+  revision = 139;
+  shortdesc = "Create a popup datepicker using SWF";
+  stripPrefix = 0;
+  sha512.run = "3da6efafe174414297540504394e7d4b5c89089577e540a575638d491b561d1edaa9d3dd9d46cc9a77de22f0aad66f12a5a85726c05cc0cb17078ab94d0c90cc";
+  sha512.doc = "cbf8353a4e3a5cc90209890b236bcb41438346343b2be4626dea35d90951a73708002e647240ed6034ff2daa1e8a490e82a7d9aeb46efed0b31ee7453657a79b";
+  sha512.source = "c0da7cb4b7d387bce7ab8a3fbaf2b02ceac8254e84a2739df1c0513eb8ab6d0ad46886381cc18a9c6c9080924e00160dc44dc92ebe11af650c277e0ab7791084";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+  version = "1.4";
+};
+digicap-pro = {
+  revision = 118;
+  shortdesc = "Creates captions to digital photos";
+  stripPrefix = 0;
+  sha512.run = "6e2e559006a266596da9b972553e532beccbf4ef7ee8c72b8e2f8adebd8cd3282c83dd5b90ba76319ba135dca13c96d8c0e67fef8ed5bfdb1e126f1cf91353dd";
+  sha512.doc = "052254843e2bcd81611c8a20612fc6d41c62b8e133213b6e27373dec34d5f6249189360fca429d7ee1c91c4274051be350407d741ca8e3d68b3d38e395a2064f";
+  sha512.source = "adee5983d5014eae2689e0755997388544dd0b115a0348971f87273bc4ccab7bc25e65866f75fffd5dcd5687f178d469c2bee65dd0c2caf90748fa60ab5bba37";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+docassembly = {
+  revision = 329;
+  shortdesc = "Use the Acrobat JavaScript API";
+  stripPrefix = 0;
+  sha512.run = "a15c44d2fae9fda27251940c853c8d989eb302983efbf2398e17ce51775348571a7a0ccc912e01d498be598ade39eb469da11718f1cd8fae516d2f6202d7b188";
+  sha512.doc = "436a736f687f44663d1d822421b60d47308b6e18b5cef8afcaa63f06ec75fdc50cf67899c16d7671757d49797151169cacbccc7a74175909b5cfa58539e8c942";
+  sha512.source = "b01f25427ad66ce54c5d0be31d85b9dcbf6ad8f17c8d80c6cf712edc5d3f7e57baafad23347487c959b2c7ac493b9b0d731b6c4a4273082806612f284bea796b";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+dps = {
+  revision = 276;
+  shortdesc = "Create a \"matching\" game with a hidden message";
+  stripPrefix = 0;
+  sha512.run = "07150121eda377ba5b78dd5f3df86899ced92f7897fa298908ad63745deddb0865185e81350e57a78e57d06f7f206998b0a818ca12c35983c69c8e9ee617055a";
+  sha512.doc = "f4e66c9cb3395efeb0c633ae1109e4a471e0e4d8604d0366080af165953a9138dbcbe492a0891bfd44ad7b4136075549881a4e32aa88734923d7139904702abd";
+  sha512.source = "fd43db11f4d37ecaaed570f1b1033bd6b2425ad177faba127c543fa5b6d14aecf4b20d81ff03c763b9fce37d8b4030e9f5a6fa9bd163f0988c6d37d1f69c8e36";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+};
+ecards = {
+  revision = 45;
+  shortdesc = "Electronic flash cards";
+  stripPrefix = 0;
+  sha512.run = "54f0eb52d2040be7c05183949dc624e6ab26edd1cf82fe0f5594547f0b655e5d1e56b44a5ee81f24c6f2c73cf4fd732c1dfb90ca1a9af21a982c02206354b924";
+  sha512.doc = "9ca35c5a430ee9245a1b18e012fd74970cb1c73bdc4e171743d4d40ebb84d192568d6f53fea0f2d099b450f05665bb63ef689d95ac0929aed1dfd71d7812c2c0";
+  sha512.source = "6612f7ee8c713f4d7d70c4fe7f6db2ac94845cdad1c7e7c0a2c1c96c47f9630178d8e5aa14745a17483f355df233cc84157328ec5424588108949de91ba871fd";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+eq-fetchbbl = {
+  revision = 304;
+  shortdesc = "Match Biblical passages with verse references in a quiz";
+  stripPrefix = 0;
+  sha512.run = "f0254c864ee75d7c0c422553147494ffed811dbb0de733012650f803c5d5c728aa97770e3286e66d61b3b7880ad4cfab8e2052180d24aedf97e7f5daee3c7684";
+  sha512.doc = "ebbe1f7da28f9bdec6d82969d0062a1a8a839c10a0c2d92038c61f68d92dd2af4c91e7589101cf7f3d8b3a86c0b00d55e1723b81ce3a5b2a730b09916aaf9313";
+  sha512.source = "38912c7ea3479bd466109d8b5dd9b610128871c82f98bdb6a276bd67e73d183cdd270a2c4d198c9e8b50b3f31cc920843ed50d6b5c21ccb86ee89a0f66618ca5";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "1.0";
+};
+eq-save = {
+  revision = 299;
+  shortdesc = "Save exerquiz quizzes and resume";
+  stripPrefix = 0;
+  sha512.run = "161f156bc9b96a06adc6083c4a9a64f38b91a712ecc6bcd8efe3c2d0cb08c1b5c261abe05856bd781baa0a92c86ffdb0e9b0631bc500447c33359fcefdd88cea";
+  sha512.doc = "83aaa87b0d21a16c13b18faacaf353d9ab8fcffd638148209824e05219e8c4eb804caf1c9dc8f73abfea632130b730da1dfb30cf6c89475093d6c0e2ff9843ad";
+  sha512.source = "4b2bbe7a8a1e6f0f8fa21b0038d1587ed8e4cc5ba049005722e7457c0be15f26754cd99c4fba1e6c278664f1f57d4c523464756f913b5c8419111b71dc231658";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+eq2db = {
+  revision = 58;
+  shortdesc = "Convert a quiz to one submitted to a server-side script";
+  stripPrefix = 0;
+  sha512.run = "9a8c2b8660dd2de6f1d809cbaa34f37de5a35d3a5470440a280deb8ec42730bbefd994f35b1d4c33f1bbdcd30e8bcd4795493d72a0ec84d84f5ce8a704d6567e";
+  sha512.doc = "91efbe5b47b0c88009138e6425e855638144a2443692efb2a407a4bd454981422422288105631335afa271108b3ea9b62a18ffd39fcb13d38188d4479493c51f";
+  sha512.source = "e379627710fbef634c042d6c5b6ec644a2e2d78044d347a90877f4be4a4ffd02473debadf40452804533063ef069083b4bbbf919c3fc2d0b4d64e1d619f3fcaf";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "2.0";
+};
+eqexam = {
+  revision = 295;
+  shortdesc = "A stand-alone exam package";
+  stripPrefix = 0;
+  sha512.run = "2ef3d6360d35e33c3be162de2300c65493a74cc1f20499712c2d2c13667d7b7cb53546d092cfe200b4cf9eef56d5573a34cad2131248cb7376ec21ce9fe68805";
+  sha512.doc = "9cd6ebf0ab70c3785e97b8819499870fcd5d74609dbd25fa90daea922e68358624579c70b67bb302d2edd3b02c40ce1f4eaa8812a072ab5772093c0f4e6fe7b7";
+  sha512.source = "b3ec46ff837035518bbfe7814ef3c5147a13a4c517dec51ae6bac269927beb7a9e55183672af23ddae23a5f2ee9471a4d2439fb826ccfa024ccac67e8fdb48a3";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+fc-arith = {
+  revision = 45;
+  shortdesc = "Create an arithmetic flash card";
+  stripPrefix = 0;
+  sha512.run = "e0039749d5ce2a26a6d9d94684ab3f5fe75a184d1fc6b24e166bd18fa3f99d310db008060984f479638b5d57ed65f41f260ab540cd68ed2bd895cfb0760a1a24";
+  sha512.doc = "c5c1b73dd08e2fc37fec1c9b4aba8d86cb8549812dacadb63db6ef242e61a7e67d4dfa20243b333b5f94a737e0baf401c4c17074ecfcb2be075250165730a423";
+  sha512.source = "92604d7097bc64406a0016ed5cb4ccfe1b026ce32f443402af15d06fcbab70b2d6794b36b389d1ad2e6d173cc6e002c131e95b1db5bf0d64c77e1c9a3d422c51";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+fetchbibpes = {
+  revision = 303;
+  shortdesc = "Creates a DB of Bible verses from e-Sword, then fetches them on command";
+  stripPrefix = 0;
+  sha512.run = "09712a152d6b37e86646570b95c1e86a4ec10358a9422ce5a1867ff60beaa6c0cb3fa2ffd7ef21add36bb8ffd2a2de6c6ea6bc26682e8335aa1e362418f81cb0";
+  sha512.doc = "8befdd8bcb38169ac1df8f6159e6b724f8b91a6ce662f99c7241e9ae2a21d3491eede378c45b453fb45742c93362f626593d907c3aab2be8816f856a1ae241a8";
+  sha512.source = "f1fdd12c0d1080c6437d97e0c5a0cb264f41302db5be0e5e98563a94db28a0dce7aec524c8952603524571bc1fb7c8a675679c28fe184b268dc77142d977e000";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+fitr = {
+  revision = 284;
+  shortdesc = "Set a rectangular destination and jump to it";
+  stripPrefix = 0;
+  sha512.run = "fba619ba71ac9baa84834b62d10b065ab8213e3766d0485823c111885b05a5c0922b45c024bdd28cfccb7d52cab551d4a48e58cc28b94c8d9666b8d916a626ad";
+  sha512.doc = "4df441efe0b277380e5ca2025a078999de8987ac27c0b4c63d22655a2da13904c7d200288edbc64a66f4695ba833f44ae1a2c442cff24942649e157e77b4f935";
+  sha512.source = "5ec81e00c00a980f5c7e524f484e8fe1b6244bff7175227fa8f0d3ca875f515a1e2b423fef971b9b0d5fd3b86a27d93a26987ce1fa24dfe72c1e6660fbf27317";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "1.3.2";
+};
+fldigigal = {
+  revision = 45;
+  shortdesc = "Create a Flash slide show of digital photos";
+  stripPrefix = 0;
+  sha512.run = "33997094b91b4895bad864be5e91e89824d5bd6018e04ccc93ca109d9b0d6f41228f2839ca10736986dff08fd4ffcd3caedd656e00bb09a568be6f1d446acd42";
+  sha512.doc = "d0b005a4be3c5877bf3f40e1bb11f51a76b66aa4f34c3331929231913183e2685c29cb829436e736cb5678f1333611dc9796295a5bc6eeffa88d0d2c0ad54412";
+  sha512.source = "d626862589d30a0e682946ae3812fb0e351a4c88655c44a521afc175056a249acf290874ea76d178248caf428f673304972a5b2fbd16b76bb7b9cb45e86ceb3c";
+  hasRunfiles = true;
+  license = [ "lppl1" ];
+  version = "0.6";
+};
+fontsetup-nonfree = {
+  revision = 378;
+  stripPrefix = 0;
+  sha512.run = "05d24bce0e02cc39a70cacdc25cbec9d462bec950bc629aac988069e2feb0b588960f13f0ca08f84c5aed47bf52d875311d4cd9e67b5a2ca375a1890bd76b779";
+  sha512.doc = "89a2a2e801eaee33385220a1d3fe408d8f8fd29fb3fc751dfbd84b20d16ffe29aa2b420b7700a46064e7dfedd58720509cb6d119b2614b7041f7a9f114cc2c41";
+  hasRunfiles = true;
+};
+futurans = {
+  revision = 53;
+  shortdesc = "Metrics and LaTeX support for Futura Fonts From Adobe As Used By No Starch Press";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map pfv.map"
+  ];
+  sha512.run = "5a6fc3a93d230a9a9a832e0638c516b528aa58547374249e9b9e701132249cd47726b0648e4f272f6e913f914b48b11476dcaad6d93e2c12f6b4acda2ce6e356";
+  sha512.doc = "4a55c9eebfb5a0618b1ba53afaf3a45a792134ffd016e56638d464406c35f6e3768b4d6c0ed76a7b1b19391003eef47d944781055f5c01edd7373b719cfedd7b";
+  hasRunfiles = true;
+  license = [ "bsd3" ];
+  version = "1.0b";
+};
+gandhi = {
+  revision = 15;
+  shortdesc = "Gandhi Serif and Sans fonts, with LaTeX support";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map gandhi.map"
+  ];
+  sha512.run = "50e1419f399f2ddd8a85d9a25a10ee9e8b9bf0823c9ef9269b230053a7319bad542f9d2a56b74ead25cc682bf0473530a64fd0ff79f8c8b5c853dfeffef1396b";
+  sha512.doc = "c225b3a024491335b3caa76469c2c748e157336dd521303614e859b0d210ad7a38ad48f36c525cc62994087caecf680a38fcf9232ea2026a88bfdaff8ebaec04";
+  hasRunfiles = true;
+  license = [ "unfreeRedistributable" "lppl13c" ];
+};
+garamond = {
+  revision = 11;
+  stripPrefix = 0;
+  fontMaps = [
+    "Map ugm.map"
+  ];
+  sha512.run = "61aaee031129ae6eb79fff9bde4292e1987e290bd6939b546de881b9be1ec4de29ae89e576497b27da8b07bdc0b6dc2ffea6520374c9122025af76a69e833165";
+  sha512.doc = "810c6c02f3fa94f33075a291e17bc6b4c204a49a48f9cfbc61951307be8177e98f20b29b540f2fd03dd94df78cd0a789ac990e5e3c66dfa02f3572e099ad98f0";
+  hasRunfiles = true;
+};
+garamondx = {
+  revision = 15;
+  shortdesc = "'Expert'-like extensions to URW Garamond, and maths italic";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map zgm.map"
+  ];
+  sha512.run = "78c720f335f605de09ad226c174157393a7d137b0e9bed042d3ba8919c1d51a86b92a3987855f6b5c220386c7c252097a6a46cc416595f148978fb161e573d0c";
+  sha512.doc = "9b9336fde0350272cc65b5e8739bde28aa91d751d9e7daf58018359ae52ca291c387463bf8c8f258da35bf91333f0726ecc8ae589866a33a910af142f9f47716";
+  sha512.source = "a3412ff060c5d5d5a047b2e5da36b95217e1b4f1b5b5760cfaee81b3899a1f5cb46ba45d0c98a72ffb623b94c5b6e0e7631b7f44480dbf35a814452d4158a86a";
+  hasRunfiles = true;
+  license = [ "unfreeRedistributable" ];
+  version = "1.21";
+};
+getnonfreefonts = {
+  revision = 3;
+  sha512.run = "2b66a97a0c0a87b7415455b62208494a2e7d9386fa2f816735c7b804b04079b8879530e111b9a33e0f94dd65fb3a25ff2bcf7e785d5b137f4e30da5958242312";
+  sha512.doc = "b2b9f35aeea3cf3fd0de325603d695f6cdeff034d44468aacd7187de96c05d815e21274e8de0e18049f288ddd3e30de4df39b8bf7e6a7f8ef06849acac3733f0";
+  hasManpages = true;
+  hasRunfiles = true;
+};
+getnonfreefonts.binfiles = [
+  "getnonfreefonts"
+  "getnonfreefonts-sys"
+];
+graphicxsp = {
+  revision = 251;
+  shortdesc = "An extension of the graphicx package";
+  stripPrefix = 0;
+  sha512.run = "965f3c19a1e5d0669d549b6e85ba1d1156a73dc280cc74925ebc4e8c51e283a6fe36e44939c591e14e6820ecbec4dd09bc3d3699e64e614a8bc507f01b1669dc";
+  sha512.doc = "d78b431c4bea5fca0c45b593f34b7c5e9e737f33e37c80f68d2605be4404c0dd59a6693057a02051a0a5c259152fba7f3137cf961be91d292cda78bf2894228f";
+  sha512.source = "abd640de0dc203c3933aa9f531a3fb67cfd94fd97e8cfad602ffeb24146097c639f1d3030a705a7f67fc04d1b558b91773948f2d5f821e7bcc538ea5df197ef1";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+hiraprop = {
+  revision = 307;
+  stripPrefix = 0;
+  sha512.run = "d6231d4ec91bb7de54870bf655922ab65100e814ed6ab8500c251105dfd55856e0dcbc7dd14a4bb45992b81a0033505eeccc1a30d35dd254e5bcbbaa5abb62b9";
+  sha512.doc = "bebcbbe6a4481cc2b1a3e633799e1504e7c42afba8e7440816964e2c0f1714cd570c8f2a7835a2ccdd2b095e89df924bf323459934f4dd9669285c78e51dc4b0";
+  hasRunfiles = true;
+};
+icon-appr = {
+  revision = 275;
+  shortdesc = "Creates icon appearances for form buttons";
+  stripPrefix = 0;
+  sha512.run = "c683d1c35fb323af80fd42655f07fde9a0c1c424f4d3b981054c4a3a88cec9e0ef376d6aab5fde9fc2bece718b65fd90d52ba2c9a06699fc09aefc411b83cde4";
+  sha512.doc = "84496872c824eb2739b2ad100eaa788fde1dd03cc8a2aad49595db84332850e8cceff520cbdee22f2dd0c9e4c1fd55f97bc7732e7f97386b0ff670df9d2de803";
+  sha512.source = "b32c2c19cb86f16cce854dd7a3f948fe6487684fa1d03995477c291dfdc5fab15bc2720c3ca47396ff7b9f3eb4777ecfb5bad2d86306959fab99ec46502f4646";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+imprintmtshadow = {
+  revision = 30;
+  shortdesc = "Support files for the Monotype Imprint Shadow fonts";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map miih.map"
+  ];
+  sha512.run = "7bbeae710609ad773cf10a4e95a33bea8eb3047e4ef101d902451b4352a6e6b7d4f2f75ef5b1eded09bb23893132fd712a76df239dc44302eb0a410da0f7b9b6";
+  sha512.doc = "1c7fcf07635d0ab1eaea0df26d5adb10ef2dbab6386fc55f8974217ef52eb5aef15ab99ef00cad07825d6a72f76da1a54ea32291544aceab81eb3a14a349fc64";
+  hasRunfiles = true;
+  license = [ "free" ];
+  version = "1.0";
+};
+japanese-otf-nonfree = {
+  revision = 377;
+  stripPrefix = 0;
+  sha512.run = "673c214cea625cfaa24aeee505ff7b9766079d8ba151c774c5abf8f43a7dfab82875454634ffae4657fc1a3340a55a0e273e9f9f75700f8afdcd9d9e956cef9f";
+  sha512.doc = "6b3c46c732579c30cd0682ec8ae9ae213d63ad06114617a6eb10c571b1b41710324dd3a54f09b095692d868654096b32fae84d7659a24619c7a1a7e7f8983af8";
+  hasRunfiles = true;
+};
+jj-game = {
+  revision = 58;
+  shortdesc = "A LaTeX class to construct Jeopardy-like games";
+  stripPrefix = 0;
+  sha512.run = "89c45452a3e242cf3d484817eae9d88f9099cd5058e63f59b4c80c67dce9b5dd8164fd2c594b208be44a0edddea06aba6c69e8e79b11eab2275b68958253b2b7";
+  sha512.doc = "cc6aaa1bfb1db6ff8010e93823b1410c2180921f0be5fd943d7fe041fab0134f177bed62012c10168c1852ca96a8242110cb9bf845963a1a17c6b8727754c337";
+  sha512.source = "b512ac3f7415d943f24708f7dd708d55e156014ffb216c41aba167169e20fc3ee179db593ab1b324a0bb373147d9baadc27d87c472985a76fbbf38884a5cb2c9";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "3.1";
+};
+joy-of-tex = {
+  revision = 171;
+  shortdesc = "User documentation for the AMS-TeX macro collection";
+  stripPrefix = 0;
+  sha512.run = "ebe4b17a2f02b42ef47ac7a14e5d93637629d02af30b7622e54ec6b4ac9755cde2a3003b0dbad6807aef2bf53c17bd1532695e75e5b5dcce21ca4f84a9e8141d";
+  sha512.doc = "1aff14209166f5f6d6694b44b8d4c33152d966af2821dcf2386f1c64be1ed5b96e2d11a393e39ecd329afa5ae21195d8daf7cf9f26dfde4057b7cd9c66c276a1";
+  license = [ "unfreeRedistributable" ];
+};
+lettergothic = {
+  revision = 18;
+  shortdesc = "The Adobe Type 1 font family Letter GothicType";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map ulg.map"
+  ];
+  sha512.run = "d8546bee59396802ba9fdf105adc5bae94091559b26d6041923f8fd7f4dd32995179c06a4e1755aad3e81c4532c4e6e4654fcdf8cab7b845fddc6214069ca3e7";
+  sha512.doc = "4ae931c0215ef220f7eba77088a5935f94fdd9623a31d1a2ad94f384512933ce2455145aaa326c07ff2f2dbabe7d58bd90fb35d25dc768d21a53288aa31de4f5";
+  hasRunfiles = true;
+  license = [ "unfreeRedistributable" ];
+};
+literaturnaya = {
+  revision = 15;
+  shortdesc = "The Literaturnaya family of fonts";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map tli.map"
+  ];
+  sha512.run = "cac0422a89d7ce5e2c1ebdfd91767f01de1347689d27ddbec9665ee1cf12ce9b03d95e21402222c0b6b9b6de517a369dbfd91eec10def3b65e09210b00c5e07d";
+  sha512.doc = "8da16c0f1f7bd9cadf393021abbfe063d0dff6e3bd11139e54fc8df1b7224587e0982d8ec67271f48ae8dd82a8628ae1a2e60a6bfae92639f1f1df93b47f43ee";
+  hasRunfiles = true;
+  license = [ "unfreeRedistributable" ];
+  version = "0.2";
+};
+lmacs = {
+  revision = 44;
+  shortdesc = "A simple package for including support files";
+  stripPrefix = 0;
+  sha512.run = "5806794214b7b101cba06089185b0b8a2f52d825c4f28c050229232c5e7a85f4eeb1e165007acaa27ac7cf6bf8fbab6dbf214847dd7bcfc1a964b21431962c52";
+  sha512.doc = "693880bef9a552fed81182683b0f7e2d97abb9e7ebe3b384d3a94be1d26df16e92dfb06b96e7a4592b053bc525275f9abfe71bdfc1af0168ac7e1dae85e5f3b8";
+  sha512.source = "ac6d76a8213caf84b47025d88e9914975d03c5bcf759fa674c270366c53b9ebd62d739533e01fdf905098c883e2de96cf26220757c85fe370173f80a9762f002";
+  hasRunfiles = true;
+  license = [ "unfreeRedistributable" ];
+  version = "1.1";
+};
+lsabon = {
+  revision = 31;
+  shortdesc = "Support files for the Linotype Sabon fonts";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map lsb.map"
+  ];
+  sha512.run = "7f9faeb836bb9e00919d4c277ac3d59e138c42b8ab17f7f422b47aaac4e981e5e23eff162bd0d5030ebd5a6cb2eae67e161bad52f418ff63ed41ea8de2292b8c";
+  sha512.doc = "656fe5e5758afe7fb1758888807c9297e88cdb88a7d15e2ec45b8c49b2bb1d9f98dfd143ea30501a437680d428e31cf26d765444b632b7b8cd63fa44f23a1384";
+  hasRunfiles = true;
+  license = [ "free" ];
+  version = "1.1";
+};
+ltx4yt = {
+  revision = 327;
+  shortdesc = "Play YouTube videos in the default browser";
+  stripPrefix = 0;
+  sha512.run = "85b5e677b9b7a7261aa351577afa59829b127569f478fe040be7b427385ce0cc28938fbdb7b269c890be1cc9cdec9d38e4d0812e668696acbc40c1162ad3bbab";
+  sha512.doc = "045a98594d79c0ac1cc9e4e954e070edbb08c0b8537866ecea675e6fcc880b4b5d9a57b1bac944cf1571621e791a0eee10a17945983dc91094779ef411c374a2";
+  sha512.source = "a252ade493d14772b4e58cb7fe3d138fab88d40137f14d292d1bd57ce6e8763754ed4d0d0b21f023793f2e0725c8141f11bc345046cb4c4c9c439a275588b417";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+};
+lucida-otf = {
+  revision = 373;
+  shortdesc = "Support for the Lucida Bright fonts (OpenType)";
+  stripPrefix = 0;
+  sha512.run = "18bb65dcfc69b68f4a9addd0ac399926801deb77c131fd0e89e87d00a6e85916ab100a9830e5ee977715566e7c4e38e9105a7ac567532fd3b584c86f5bd42dcf";
+  sha512.doc = "e9912017a0112752ead4ec2201367f127e76bcc2d17a1ee0c3e0fc1cdfbd63e2f0756d4e5d166edeac7158a73ec8506b3f3c62a5fb16c3cedd313b531ac4f6ec";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "0.09";
+};
+lucidabr = {
+  revision = 50;
+  shortdesc = "PSNFSS support for Lucida Type 1 fonts";
+  stripPrefix = 0;
+  sha512.run = "ac2a7c8d415168eaaba86a047e2cf22d5893b42cb940db7a367d6a6d85e0dfc55be94fa34e730a95075043a844c5ed8aa1fa7f4bb6762aca431fa0f51165630f";
+  sha512.doc = "fdb2b5bc4eb612b2d59c5329524cb47c8efc64558c8feb4f4d495c948796141e436decf945808bd6ade7a8ee3346ecd1dd2e8b7434ace38c62f32d373a2a3c51";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+};
+lucold = {
+  revision = 51;
+  shortdesc = "Use old-style digits with Lucida fonts";
+  stripPrefix = 0;
+  sha512.run = "afc28ff6000fe86dbdf83b6e3040cc98a85a89b90b648bb7f42cb27be16d196557f917c021c1ff2b6cbb743737143c681768cb7904976817da13928c7f036b83";
+  sha512.doc = "b2959602c8cfb07b25a982c1e6e9ca5822683a459afb72efb9bf8250cbe5461a1ced3f275a5610f500a8dee9ba31620315df0421fc607d6550c86f333498a2d0";
+  sha512.source = "2ec596cd942f637b7e3cd8b6dd77e7f6918855d92917a3b83516189c52cf96905b31e2663ce1416f82f751b029d75e51104280121fc2787593a57e076e6c0fe6";
+  hasRunfiles = true;
+  license = [ "gpl1Only" ];
+};
+luxi = {
+  revision = 15;
+  stripPrefix = 0;
+  fontMaps = [
+    "Map ul9.map"
+  ];
+  sha512.run = "f046d98660ff4903112da1d8d2d7e34938ddd80fe5f3974fab9eea2814d2daef5c21e7487b20c909b350b67adc839e2169bdb339d7f7935332eae19874d05b22";
+  sha512.doc = "ce0589ab19b828c84dad739db61984f3ba9525775da031fb352570571c87a8740f63b851d180649f0561fb4358a7f685c17dc416682334b2d5c84a4191ac647c";
+  hasRunfiles = true;
+};
+mathstone = {
+  revision = 54;
+  shortdesc = "Use Adobe Stone Serif and Stone Sans for typesetting maths";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map ps8.map"
+    "Map pst.map"
+  ];
+  sha512.run = "4d2684bb1cb5d7e694b7ae0d632679d07a8de1353428f9fbf4851dfc27ce427892469fc4b77ba746a6cb3091c21cd3fcd97841247486815d7c6c6c8bfcac3eee";
+  sha512.doc = "44d6e8a03505b143fc05aab6ec7133de05f89c5436367f8d7b7f60eba4caea16c0b94a609c703ec7073624e4c481a468432a1a7524c339035d086cbe75ca7410";
+  hasRunfiles = true;
+  license = [ "gpl3Only" ];
+  version = "2.0";
+};
+mathtime-ltx = {
+  revision = 362;
+  shortdesc = "LaTeX macros for using MathTime and MathTime Plus";
+  stripPrefix = 0;
+  sha512.run = "9dca857d4bad0d8275e5dedf5b33127a5412ded11a40b91ca460b349134ea77d536d4a6b8acaf32274a8b44bbc2fb79af61287418fb7198356754cd776c9f130";
+  sha512.doc = "640d1c83978e58782a50732cb25d2e78ae7af7855e3b6c43fefff0aeb039432ca3aeb3b9dba54b7d9ef452917d7f2ee928aa02ffe6b074c8cc902c422690bb71";
+  sha512.source = "641141a40b3789fb4678797f96f80cd9f9e2ba087c3e28116d45d458f71b7145043e09932330b9e9629af1a80c901d7e8b9cc258d6d3494bb91d3a0d63613ff4";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+};
+mkstmpdad = {
+  revision = 130;
+  stripPrefix = 0;
+  sha512.run = "3645c91709b5a3256fa3650a798acdcddc5cf8320430613fa6a73704671dbbbe6317c47dc57d9b0900eb5b6ad4358e56720cf797e1fba75cf7923978fd658f0d";
+  sha512.doc = "d9d88e86d4b93a32d11bd843f235e2690c653010408fa18abffb6e843dff8eac170df37a92d9fb3d319c31cac1e25bd877bd3fa1b2843cba74898c15c59e01a3";
+  sha512.source = "76b3fd534318e16c070b8c23d09dcf67104db2cbb6a77d8465b105d1e037f7c6e9d0ae9e88ab71dd69f254fc9cd21531c1e3821399b33363ac9c7fb0e84a7fae";
+  hasRunfiles = true;
+};
+notocjksc = {
+  revision = 338;
+  shortdesc = "This package provides Noto CJK fonts";
+  stripPrefix = 0;
+  sha512.run = "7f8b0ba9e62318340c63b711c5325844bd172d0f2b356305f8ad54b240c9798bc088408cb76b8724eecbe6220eae265ccca9fa9f000e62609fbb87692e37190f";
+  sha512.doc = "e9151d46fd5441630f0c1e1ac47bcdae1cc7cf2889f7cc6e04c90da1cc6deef6019ac7e6d30ed75e519b03382a1665c614db483c61f445e287f5d0dbb5920d04";
+  hasRunfiles = true;
+  license = [ "ofl" ];
+  version = "1.004";
+};
+notocondensed = {
+  revision = 349;
+  shortdesc = "Support for the condensed variants of the Noto fonts";
+  stripPrefix = 0;
+  deps = [
+    "noto"
+  ];
+  fontMaps = [
+    "Map notocondensed.map"
+  ];
+  sha512.run = "acb94e043be065665e4e70dc9150188402603ba5a07ef6c8c9047e1d9d3c4ac0d65f27ef2c292c42286f9348cdbbcb0e7a3c4968896d92b494b9dc0212e0dc18";
+  sha512.doc = "28a57a7165663690690bf148c22ce1fcf32d09b1e3bec846852c697d243cac919977a6c1d0a384dbbd01504c19ecfd21657ef4f36c4d0287ce8e8b1be17317e1";
+  hasRunfiles = true;
+  license = [ "ofl" "lppl13c" ];
+};
+opacity-pro = {
+  revision = 125;
+  shortdesc = "Set transparency and blend mode";
+  stripPrefix = 0;
+  sha512.run = "30f463ad20ac4cbdf4dfbff15bda8445e88d41785d901b7438b6af7004054a4fd45a0aafb284c3331ba2e6bf9c6abed59462bb88a7ced44b9919cdcd0c5b7e83";
+  sha512.doc = "4f2127de7e1b979a454d919bef853ba78daaa9e47e90a97db07cc77e4d459b48976214bdb204939a7530d5e7a19def1285c929e1c27d82913aa0e9985deddd3f";
+  sha512.source = "952b93e3196915c3d1ee4d6a032d5fb7ed37813e1dafe27871d3b88117c1ec8ff09a745534ba660748954cd4c7c17a58f8742fe5c42540b9478ab30660bd57ba";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+pcarl = {
+  revision = 56;
+  shortdesc = "LaTeX Support for Adobe Caslon Open Face";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map pcarl.map"
+  ];
+  sha512.run = "9bf3b96be7911fed56caca155dfa7aa02558818acbed13d8cde7aebba48ac7bc5925429412882980bfa85a1fa2dcccea9300600788136eeedae427945f57f956";
+  sha512.doc = "ec6725b04568d571fc525accb673565a129fc7645a12c13c6409af80ee84fbb39fb16ee2b580a6bceacb3e1a1896cf258ca59e9fda1c64f7af99dfcc63317196";
+  hasRunfiles = true;
+  license = [ "free" ];
+  version = "1.0a";
+};
+pdftex-dev = {
+  revision = 354;
+  deps = [
+    "atbegshi"
+    "atveryend"
+    "babel"
+    "cm"
+    "dehyph"
+    "everyshi"
+    "firstaid"
+    "hyph-utf8"
+    "hyphen-base"
+    "kpathsea"
+    "l3backend"
+    "l3kernel"
+    "l3packages"
+    "latex"
+    "latex-fonts"
+    "latexconfig"
+    "pdftex"
+    "tex-ini-files"
+    "unicode-data"
+  ];
+  formats = [
+    {
+      name = "devlatex";
+      engine = "pdftex-dev";
+      patterns = [ "language.dat" ];
+      options = "-translate-file=cp227.tcx *latex.ini";
+      fmttriggers = [ "atbegshi" "atveryend" "babel" "cm" "everyshi" "firstaid" "hyphen-base" "l3backend" "l3kernel" "l3packages" "latex" "latex-fonts" "tex-ini-files" "unicode-data" "latex" "dehyph" "hyph-utf8" "latexconfig" ];
+    }
+    {
+      name = "devpdflatex";
+      engine = "pdftex-dev";
+      patterns = [ "language.dat" ];
+      options = "-translate-file=cp227.tcx *pdflatex.ini";
+      fmttriggers = [ "atbegshi" "atveryend" "babel" "cm" "everyshi" "firstaid" "hyphen-base" "l3backend" "l3kernel" "l3packages" "latex" "latex-fonts" "tex-ini-files" "unicode-data" "latex" "dehyph" "hyph-utf8" "latexconfig" ];
+    }
+  ];
+  sha512.run = "0a2890fb0a6424e08e0892be811167782bdfe1c8adc13f1ca04231e1b51399b931c7f005b2a3aec2f0def615866450b458d3cd1941c7a95e668e2701824148d0";
+};
+pdftex-dev.binfiles = [
+  "devlatex"
+  "devpdflatex"
+  "pdftex-dev"
+];
+pmdb = {
+  revision = 325;
+  shortdesc = "Create a DB (PDF) document for selecting content for inclusion in another documents";
+  stripPrefix = 0;
+  sha512.run = "a48f18d1148a1035e8fb2cb37f965e9d2c26ea651f5a72e753dd19caa8d1479e61c2ed538215eff89f431f5298a6fb6e73bf58b34267c6676f4bd6314a5db394";
+  sha512.doc = "8dba9648ffa5a807027a94210b5caddccf00b44b3fbc84d7045c51ffdad7374e2d25756e1f44cddf5419b0e206d211829693aed727226eca07aaa27904cde853";
+  sha512.source = "94947dc8c5048292ae3e71cc29ae7895843267a5bafdc18826e8b0b0114c3db0a7e4a82dda38a855266e2f07eabf4591d38f72f1b08500e9c3749f527b4ad0cf";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+popupmenu = {
+  revision = 287;
+  shortdesc = "Create popup menus in PDF files";
+  stripPrefix = 0;
+  sha512.run = "1eda8ce8f596b9280e2d90f46182b9b331cb5bf0c0beca42e6a48a2beef8c1873c9ff0cd225cd0b51985a95a31c90260ac2058e281211241c26672c11875a2f6";
+  sha512.doc = "2a2b294a344fbfe570d36fba4eda96115f11658fb8147c951e4d454f058405159619e46d373b9ec9ae5a9941ed2825bd2a8f570ca3072dcb6d9ac25b32ec5463";
+  sha512.source = "0c1ff91735106e11084ec8c6e4d2f8f3682264a5c96af3cf3f0e7292a95a091223a11c08844a45931788b645cded174bd0dc19d5fe25a8ef8a720cf14b86b347";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "1.2";
+};
+ptex-fontmaps-macos = {
+  revision = 94;
+  stripPrefix = 0;
+  deps = [
+    "ptex-fontmaps"
+  ];
+  sha512.run = "b9d2133fc070824c482200aefaeee13d7cb806909bcdcf9a637f1e71c1cb1d89eef500203882464e8f1ec00560d4d0ca3807a76992e5f7b68881feb44947cee7";
+  sha512.doc = "fbc3c1b5ac6963253ad1b39a73138a2900bcf33d7bbc86999488ddddf4ca33f2c2d3cd5a44f50c3ccd5ef24665bda8fc9163596333e2c475270cd7f00c47c8e3";
+  hasRunfiles = true;
+};
+ptmsc = {
+  revision = 32;
+  shortdesc = "Addon to the newtx package";
+  stripPrefix = 0;
+  sha512.run = "9d4f17be893ad45dfdbd29ac1dcc4bcd95bcd7701fa8669c705735b35af456ae3789e3488fd7e1198d4cf6172f87ad42c1e498388df8d6a75c8abc0af12a02c7";
+  sha512.doc = "8e7736059c05630383d9d071de79be66d301974221ebcadc9e8759a7287b1d31dd73f7a08b0411ca0e37c8fbc6e23a88b40516187e22d7457734657f285e4a60";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "1.1";
+};
+qrcstamps = {
+  revision = 122;
+  shortdesc = "Create QR codes using stamps";
+  stripPrefix = 0;
+  sha512.run = "9b72b6923cfe481bd896432c5407243790c829622b8547943a983f2f993eb8f8285cd3b3fcae025699673b8ed7aaff5e352e1c9b2805eef8bebb7a9399a48c61";
+  sha512.doc = "0f3edf41d6b1b82d7b613c2d56f1eedc5c6172709cfbb6a21963ca9066b014a220b23ba57ac0c38e916cf620bdd492242f57dc8c231115aac8925223b06c5088";
+  sha512.source = "9013501a735e088b787dbc8c0d8f43a72959d6aef8294914a8642fc2df47da6b76d9626096635e0c5115d666ee3b7cc628d92592d2287eaa34df4c0ba13d1f0e";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+  version = "1.0";
+};
+rangen = {
+  revision = 44;
+  shortdesc = "Generate random integers, rational and decimal numbers";
+  stripPrefix = 0;
+  sha512.run = "23e352b398892f7ef20f58471548d96e8d29d0aacbafbb88d19e049f6cd46764e44f30e059ab6d2cfa88679a81b7032876519e321a0d12325969a8023d8dd982";
+  sha512.doc = "d3233b9adb540c2186dfe92c248ea9dbdc45a1e229b88f420dfe5a1e053b87bf6ddfe4f4dc36be64531dee9957ca682e58338adb98b8d41bea39157463b00472";
+  sha512.source = "28a7811cdcaa63e9bfc33e110bc9c7ce65ccad2c86926cb236e511801ad11895f8b46cf8f8764f904f33fdf5616cc11a786fe2dde7effac0c274255797af69d7";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+  version = "1.4";
+};
+renditions = {
+  revision = 44;
+  shortdesc = "Multiple versions from the same content";
+  stripPrefix = 0;
+  sha512.run = "d206d6adff1e815093d50ef7539cbf48d66573c4755a4e76a672a3e7bb5c37028e6492a7f8cb11bb2deee4470654d7b6b11f5f2e891bf7e0068fde4b7006c0e0";
+  sha512.doc = "a1f9fac437ddd419bef0961b709e20e8fc31ac32f9f02187e73635d3f04d301907e9f6bf3fac1e513558f8165435a4fb42bade5a2354be8a61d3bb5883311fb2";
+  sha512.source = "29e2e7c660cd03a7969825d4b27154bf6cd503353ad8d2c83ca93d3693d74852edb750ff2c656bc884b594c2bac09f95e9abb2387f27ba5f33c27b76afd41a1c";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "0.1";
+};
+richtext = {
+  revision = 282;
+  shortdesc = "Create rich text strings";
+  stripPrefix = 0;
+  sha512.run = "c9349c85e91d7de81533a917146bd593155853fa63bba1871e80af7ad2a462cf693912c87cf6b7ddfe8a2f1e39148c9fa14af59f2fdf756e445a7ecbbdc72b64";
+  sha512.doc = "1e5949bdc7e7deb09412c1629dc91519b5661e31a0fc45c034105d687f7323563898b1d8f2c1c32e527c74c8251e0c80ebb56736c3c505981b7558ff0f76adaa";
+  sha512.source = "4a7cbf9f037a833181bd19cbc7d62d50dd2b47c69214970680872ffe99adde9c7f5df345d15fba90a873e237a13c493704647516219216e507d2996a6e868428";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+rmannot = {
+  revision = 320;
+  shortdesc = "Create rich media annotations in a PDF file";
+  stripPrefix = 0;
+  sha512.run = "a810f87ecb5e83e264e7f587533ee4810dd5a63ea4535bc0530cf8fd2f96eaa989fa55bb4fa47ef56b04b09ba4e3c6db53adbea99a9e537e1465713818bbe68a";
+  sha512.doc = "a50b8445a9580d275c6aabd16ad02aae213e6e84896b99a5c01e23f4cc36a401020bb96563edeaaee6c16b0eb2e9799c482b6a379a3d46fb0c14728900376191";
+  sha512.source = "4da93380b83ab2eea6835804d19697f1295e81da931f1258302abf6b5e809b74e3501ba261e428efa33ad44d8b6cfc2a8933b0e94f68bca34835ebfbe96edcde";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+};
+siam = {
+  revision = 365;
+  shortdesc = "Styles for SIAM publications";
+  stripPrefix = 0;
+  sha512.run = "0e7b4aba41687787c331ada7cf6bcc1964f3e977d24cba3f0b34562807eec3d2fd9b3382c89a413402e02408c697febe4232febf63a8efe8a150e25cbbb2e47d";
+  sha512.doc = "54dd772ebf368e590fa68656a7a1c0e7e3bed2fa6fe15e18faf08d76a88bdc2b07f59ce0d6831f281a777ebeecb27beae90ab5e011bf7c50cdc11a0f1a5fa26e";
+  hasRunfiles = true;
+  license = [ "unfreeRedistributable" ];
+  version = "1.1";
+};
+spark-otf-fonts = {
+  revision = 71;
+  stripPrefix = 0;
+  sha512.run = "8ea33be3385025a6d1c03409e833c942cb10169890d13bf09689b8c273b247914ade46153d81318cca7356280ad7527025934415b5aca5985dd251d1884b2451";
+  hasRunfiles = true;
+};
+thorshammer = {
+  revision = 334;
+  shortdesc = "Assessment based on AcroTeX quizzes";
+  stripPrefix = 0;
+  sha512.run = "af631d728001a4a238b3b317676a5c9c6ffcffab4fb9a8ce2a376a487deb816b5cfce1e0b5d5f037bffb82f5193f5bcd7dbc83fef39ca4e7560f9f76f8ec85a4";
+  sha512.doc = "59358ebbf1e0c1490d82d864ee1aa221c86d0ee80c2b5219699a9bbca7a1cc213875591c1dd76891b20f184f6dc249db07c83cca30a939dae513ad95f8bc93cf";
+  sha512.source = "986c22ff0264dd062c3dfbce0735f210fde614e6730032f9c7884ecf033d069f060ba1afb97b301ec437eb16aa73177bca2fe912eeb36961a161fb3fe9583ede";
+  hasRunfiles = true;
+  license = [ "lppl12" ];
+};
+thsmc = {
+  revision = 33;
+  shortdesc = "Metrics and LaTeX support for Sans Mono Condensed Font";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map flm.map"
+    "Map fts.map"
+  ];
+  sha512.run = "9ba3462bdc21c02109cff8c4c2a0d6a863050211e63466e8aa105f05dbefb38811b331e6e3c76add17bdb76a90550c839e8f61f9decba5a1398cd562a71c83d3";
+  sha512.doc = "5034f0b619eb1a5a08ac8ba270132a08c372975249da8dc509e21f6d0828b014e313f1cc2fb331fcae04fa8fde6cd5c847dade1e5cf178ee200ed615fd2a8995";
+  hasRunfiles = true;
+  license = [ "bsd3" ];
+  version = "1.0d";
+};
+urw-arial = {
+  revision = 17;
+  shortdesc = "URW Arial font pack for use with LaTeX";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map ua1.map"
+  ];
+  sha512.run = "e14c12bedee54a245293784756c8d9a757ad8cb13f35217f2c30f8723dd3ab435f7c168ac92abbe96cd9c7f088a055044229833f6c9836b46068cfc092f403ac";
+  sha512.doc = "2f242584e25680c747a41bd12b2912c370f1b96f09d47205fbcfc811c73c482bd38edff63881f4ac9aea93d6dbc69eb97bf44124556c546840bd232adef09ae9";
+  sha512.source = "c4d87c85281013d54094927c2cb67bc2b8c30d5dcdc17d90a667525355f0b3c0d46699337016c9d017fe8fc6316490000ebf6c0c37f8ff5dd9b210dffab97b36";
+  hasRunfiles = true;
+  license = [ "unfreeRedistributable" ];
+};
+verdana = {
+  revision = 64;
+  shortdesc = "Macros and metrics for using Verdana with LaTeX";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map verdana.map"
+  ];
+  sha512.run = "86d76a71fecea39c67d5378a2a05178fb1344d951a1f7bd7f289e6518c1bd5b23ff562b061eb2dfe42c25e5675ab8b70240af1e6e8b51aca47f4929c5317b179";
+  sha512.doc = "7cb4ffb697c5eb2c3aa846418a50709a969a037f1f652c3462bbf25c52c22b9814f33b0ddc47a1a99f096f459e7f3ed037f4174bde0b1fc75c2d3721d3b7ef1a";
+  sha512.source = "2cb08ea569563db26c182ef576e282f3bb89ce815ac8ebba0a6f87426874a1c5134d5721cceeace9025e9c6b92fa2f9e76dd40220ae010c98183507475d89191";
+  hasRunfiles = true;
+  license = [ "lppl13c" ];
+  version = "1.2b";
+};
+vntex-nonfree = {
+  revision = 14;
+  shortdesc = "URW Classico and URW Garamond extended for Vietnamese";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map classicovn.map"
+    "Map garamondvn.map"
+  ];
+  sha512.run = "0e61c25273396c8cab44b1f2c91e18a0a0f3154aac677b9680007832abe9f37246e52dd470af8680c6d8952fc211eaec3b839369957dbeb68f8b878d4e419d11";
+  sha512.doc = "8e056c00315e5806112437ddbbd00bf098f5c750284830055244a8a6ba1ae2d4c6b62b0eea7fefcf890a23c6a6a00870a241aca59aafbd3d8cb579341c74f61a";
+  hasRunfiles = true;
+  license = [ "unfreeRedistributable" ];
+  version = "3.2.2";
+};
+webomints = {
+  revision = 16;
+  shortdesc = "Webomints font support";
+  stripPrefix = 0;
+  fontMaps = [
+    "Map webo.map"
+  ];
+  sha512.run = "df79fe1f0975b436514a49cb57fb7afa53288354b89a7919d6b9f16057568cc61a9d6b6e5be7867b175f41d0d23462db9d8c84e2cce3a3128b2702bb54ca455e";
+  sha512.doc = "2af8e125947598015821d268cca18a3257df23ac98e7fbdab610ca78c39b242218fffc9f930b63c06c060ba094c737ff790faa6533a2cd9ba47e063e9f65882e";
+  hasRunfiles = true;
+  license = [ "unfreeRedistributable" ];
+  version = "1.1c";
+};
+}
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
index 7ec6eee1a7fc..e81b07611d80 100644
--- a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
+++ b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, tlpdb, bin, tlpdbxz, tl
+{ stdenv, lib, tlpdb, tlcontrib, bin, tlpdbxz, tlcontribxz, tl
 , installShellFiles
 , coreutils, findutils, gawk, getopt, ghostscript_headless, gnugrep
 , gnumake, gnupg, gnused, gzip, html-tidy, ncurses, perl, python3, ruby, zip
@@ -8,6 +8,7 @@ oldTlpdb:
 
 let
   tlpdbVersion = tlpdb."00texlive.config";
+  tlcontribVersion = tlcontrib."00texlive.config";
 
     # most format -> engine links are generated by texlinks according to fmtutil.cnf at combine time
     # so we remove them from binfiles, and add back the ones texlinks purposefully ignore (e.g. mptopdf)
@@ -357,8 +358,8 @@ in lib.recursiveUpdate orig rec {
   arabi-add.license = [  "lppl13c" ];
 
   texdoc = {
-    extraRevision = "-tlpdb${toString tlpdbVersion.revision}";
-    extraVersion = "-tlpdb-${toString tlpdbVersion.revision}";
+    extraRevision = "-tlpdb${toString tlpdbVersion.revision}-tlcontrib${toString tlcontribVersion.revision}";
+    extraVersion = "-tlpdb-${toString tlpdbVersion.revision}-tlcontrib-${toString tlcontribVersion.revision}";
 
     extraNativeBuildInputs = [ installShellFiles ];
 
@@ -366,10 +367,11 @@ in lib.recursiveUpdate orig rec {
     postUnpack = ''
       if [[ -f "$out"/scripts/texdoc/texdoc.tlu ]]; then
         unxz --stdout "${tlpdbxz}" > texlive.tlpdb
+        unxz --stdout "${tlcontribxz}" >> texlive.tlpdb
 
         # create dummy doc file to ensure that texdoc does not return an error
         mkdir -p support/texdoc
-        touch support/texdoc/NEWS
+        touch support/texdoc/texdoc.pdf
 
         TEXMFCNF="${tl.kpathsea.tex}/web2c" TEXMF="$out" TEXDOCS=. TEXMFVAR=. \
           "${bin.luatex}"/bin/texlua "$out"/scripts/texdoc/texdoc.tlu \
