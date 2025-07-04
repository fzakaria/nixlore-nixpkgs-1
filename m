From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: 2025.20250603 -> 2025.20250703
Date: Fri, 04 Jul 2025 10:52:00 +0000
Message-ID: <422381.patch.d8c58b7af0a6@nixpkgs.nixlore.dev>
In-Reply-To: <422381@nixpkgs.nixlore.dev>
References: <422381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422381/commits/d8c58b7af0a627f5885bc58ed5a8394e0673226a
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/texlive/default.nix                 |    3 +
 .../typesetting/tex/texlive/UPGRADING.md      |    9 +-
 pkgs/tools/typesetting/tex/texlive/bin.nix    |   60 +-
 .../tools/typesetting/tex/texlive/default.nix |    5 +-
 .../typesetting/tex/texlive/fixed-hashes.nix  |  838 ++++++-----
 .../tex/texlive/tlpdb-overrides.nix           |    6 +-
 pkgs/tools/typesetting/tex/texlive/tlpdb.nix  | 1302 ++++++++++-------
 7 files changed, 1234 insertions(+), 989 deletions(-)

diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
index 58898833b573..73861bb3fadf 100644
--- a/pkgs/test/texlive/default.nix
+++ b/pkgs/test/texlive/default.nix
@@ -636,6 +636,9 @@ rec {
         # pfarrei: require working kpse to find lua module
         "a5toa4"
 
+        # show-pdf-tags: require working kpse to find lualatex and lua modules
+        "show-pdf-tags"
+
         # bibexport: requires kpsewhich
         "bibexport"
 
diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
index 91bc1c6f49fa..78f9bd9c6eec 100644
--- a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
+++ b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
@@ -74,10 +74,11 @@ hashes for the relevant package, or for all packages.
 
 ### Upgrading the ConTeXt binaries
 
-The LuaMetaTeX sources required for ConTeXt are distributed separately from the
-TeX Live tarballs and must be updated manually (see `texlive.bin.context`). You
-must use the latest tarball at https://tug.org/svn/texlive/trunk/Master/source/
-whose revision number is less than or equal to that of the package `context`.
+ConTeXt in TeX Live is packaged as described
+[here](https://github.com/gucci-on-fleek/context-packaging). With every update
+to the ConTeXt package, the LuaMetaTeX compiler also needs to be updated. For
+this, we fetch the source from the releases of the above repo. Make sure to
+update this in `texlive.bin.context`, when updating TeX Live.
 
 ### Updating the licensing information
 
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 8aab494c29d0..327d5ed2a06e 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchzip,
   fetchFromGitHub,
   fetchpatch,
   buildPackages,
@@ -533,35 +534,42 @@ rec {
     enableParallelBuilding = true;
   };
 
-  # the LuaMetaTeX engine (distributed since TeX Live 2023) must be built separately
-  # the sources used by TL are stored in the source TL repo
-  # for details see https://wiki.contextgarden.net/Building_LuaMetaTeX_for_TeX_Live
-  context = stdenv.mkDerivation rec {
-    pname = "luametatex";
-    version = "2.11.07";
-
-    src = fetchurl {
-      name = "luametatex-${version}.tar.xz";
-      url = "https://tug.org/svn/texlive/trunk/Master/source/luametatex-${version}.tar.xz?pathrev=75382&view=co";
-      hash = "sha256-ou04WcKnyEJTkUV4HhlGwDTscdEJTflGv0cpN69qkWE=";
-    };
-
-    enableParallelBuilding = true;
-    nativeBuildInputs = [
-      cmake
-      ninja
-    ];
+  # The LuaMetaTeX engine (distributed since TeX Live 2023) must be built separately.
+  # For details on how TeX Live packages ConTeXt, see
+  # https://github.com/gucci-on-fleek/context-packaging
+  context =
+    let
+      # The latest release of the context-packaging repo before the CTAN version in tlpdb.nix
+      # https://github.com/gucci-on-fleek/context-packaging
+      context_packaging_release = "2025-06-12-14-21-B";
+    in
+    stdenv.mkDerivation rec {
+      pname = "luametatex";
+      version = "2.11.07";
+
+      src = fetchzip {
+        name = "luametatex.src.zip";
+        url = "https://github.com/gucci-on-fleek/context-packaging/releases/download/${context_packaging_release}/luametatex.src.zip";
+        hash = "sha256-9TLTIUSqA3g8QP9EF+tQ4VfLLLQwMrbeXPPy58uFWDo=";
+        stripRoot = false;
+      };
 
-    meta = with lib; {
-      description = "LUAMETATEX engine is a follow up on LUATEX and is again part of CONTEXT development";
-      homepage = "https://www.pragma-ade.nl/luametatex-1.htm";
-      license = licenses.gpl2Plus;
-      maintainers = with lib.maintainers; [
-        apfelkuchen6
-        xworld21
+      enableParallelBuilding = true;
+      nativeBuildInputs = [
+        cmake
+        ninja
       ];
+
+      meta = with lib; {
+        description = "LUAMETATEX engine is a follow up on LUATEX and is again part of CONTEXT development";
+        homepage = "https://www.pragma-ade.nl/luametatex-1.htm";
+        license = licenses.gpl2Plus;
+        maintainers = with lib.maintainers; [
+          apfelkuchen6
+          xworld21
+        ];
+      };
     };
-  };
 
   dvisvgm = stdenv.mkDerivation rec {
     pname = "dvisvgm";
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 9a2d14247992..b836687b7d9c 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -101,7 +101,7 @@ let
   version = {
     # day of the snapshot being taken
     year = "2025";
-    month = "06";
+    month = "07";
     day = "03";
     # TeX Live version
     texliveYear = 2025;
@@ -141,7 +141,7 @@ let
         # use last mirror for daily snapshots as texlive.tlpdb.xz changes every day
         # TODO make this less hacky
         (if version.final then mirrors else [ (lib.last mirrors) ]);
-    hash = "sha256-K8BoBuMRv5Lp5+trLF5PZOTjzW86i0ZL/jKqP6n7LwA=";
+    hash = "sha256-hTWTs5meP6X7+bBGEHP9pDv8eJTfvBZFKX0WeK8+aZg=";
   };
 
   tlpdbNix =
@@ -334,6 +334,7 @@ let
       bsd3
       cc-by-sa-40
       eupl12
+      fdl13Only
       free
       gfl
       gfsl
diff --git a/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
index 5d3404fce5b4..a65a4a83c045 100644
--- a/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
+++ b/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
@@ -230,6 +230,11 @@
     run = "1klri7b3isxwa9lpc2j857y8r9n9x1av865jm93ha6nrwlzqk7a3";
     doc = "09lcp9in9v7vxck9kaql008qmcvba3g8glbm6rr5iag7nn2vbvj6";
   };
+  aeskwadraat-75506 = {
+    run = "1digrdfh08h82824b2jyncwa52dw1xq0parilhp42nca5nlmb69y";
+    doc = "04r2f7wqmrzckc0lixl9ww5gjyzhj8zr0gyz2cl0wgjmhixlyn0s";
+    source = "1hi1bw59bar5syqxaf7vlbjc2y0wcv7ibh67vdxjbjax32m983zh";
+  };
   aesupp-58253 = {
     run = "10yd16v85zbkzkxb17gr4kf4li28ims33i1zrkpygbdf10nclxcm";
     doc = "1dydcjdz57kn3gwb3pfm4yp6hr69pyqhy5lhm9pnlcrycvqsn8qr";
@@ -437,10 +442,10 @@
   amsldoc-vn-21855 = {
     doc = "1iz0zjn1v7izwbsq0zb6cvpnkbvk0nxw1b24j7dzqwk3m9j43i6x";
   };
-  amsmath-75374 = {
-    run = "1ai4cdrs85cv8khhwp67hda2amsybsv6cxsil5sd3pyyj821acqn";
-    doc = "1v0945f17sdildmr3zsr24hi3c4jzkra0d0w6i6jmsm3zmxak17r";
-    source = "072l8fh40qnc6zzfffqcml1jqjw7g7n8j1cx8ckdhanhn5dq1ikm";
+  amsmath-75534 = {
+    run = "16wilqb8xnb2dixpki5vcmj7mw6lgpybl66dcff1wmbc1pyr6hni";
+    doc = "0cdk59djxq4hzx9bf0i3pfiva84g86428911hdkhczh6wqbgskby";
+    source = "12cv2951ds2fn40zk1i2xynipcgxl7vw8pd3bv4w3fn05hik985y";
   };
   amsmath-it-22930 = {
     doc = "0xcwsk8q9q3nsz8wbklgpbw0vzjw7iw0chffzcbp2zsk6rypqf7w";
@@ -641,10 +646,10 @@
     run = "011ap4170s675gshh9p8jfz58a0h9ll0121bjrayg2cibjms08fd";
     doc = "0m5icw0pwxx07baypxnpby26rs87h9kp6jllszrp4cdlflby4kcq";
   };
-  arara-71205 = {
-    run = "103jfagvahmwqnq58d1k3d8iyj3hjsk954sdxlg6ahncjx27j40p";
-    doc = "0jf7ww0lwrsxmw85hr3c4mnqxj3gihqb2rqjzdq31976ap20r16i";
-    source = "1747mmpfyxgnzv5fck7f1lrfx9yczz10qwyd6zbh38r6aj69x84l";
+  arara-75653 = {
+    run = "12xvshnd70g1021xzhzsxz0l1y2dlfqw3v5f3canm5cs732bgbqg";
+    doc = "1lgfvj66a649ax6l2i8nzbdy49nh3i5v1dwn5wckgr8f6ixznzn3";
+    source = "1icjs1fdni6l1xk3xg9bfay2q8wz29jg4nmn9rrk11w2ws9jni53";
   };
   archaeologie-68476 = {
     run = "0r2j9n7vbdj7virnmasqi9md81wbc5b53h0xwf4d6azh0isy0505";
@@ -743,9 +748,9 @@
     doc = "07n000aa7yjvx74vspqq1rrqw444z3f9pkwk3hdmmqm3p1rrw912";
     source = "0cacvd85rh2j0j6d1zjrisffwyzh0pphzsgb5bxfq3dzycsww0iw";
   };
-  ascelike-29129 = {
-    run = "039w1lm3bpfrrb5inrmzklmr9yic7x1fs0lpjl8z49mijvqsv1df";
-    doc = "1hb732idc36m86qgss7wwsyqj6zgirh9qvf7ybpmqz6arwsml46j";
+  ascelike-75662 = {
+    run = "173j8wsaisqa2f5gr1rkklx26c67gsdyf6yh9ra40vqqqp6yi8kj";
+    doc = "1sq51jj8ndm002bq07h0cssk19r90ljdpr5r5xwvkaixrzvy3hsa";
   };
   ascii-chart-20536 = {
     doc = "1m2x7iwz80plq6hbhp9xia6bp8wbi03iifs0pkr7ji3gn8hqgh1r";
@@ -989,10 +994,10 @@
     doc = "0sdr25vv9svm3r6yqyalqza4awr8k26g7fmh8078bbxkddycchkm";
     source = "0mbzrasvppl17965dmkp2f9cbi03539p83989d40kl5p11ih6dgy";
   };
-  babel-75212 = {
-    run = "1rxljg7kv95h138kxnv4vvzb3igf9wn8n7a7vm8c5bpfvbm55fwa";
-    doc = "03rsynq2md25bymqm8ypymb5xfhfmn8c8hxm4mscm1dyn4x2kv1j";
-    source = "11k4yhb1wib469hwd6vssksc03yw7902qxpg11hrm1v2jgy0wslb";
+  babel-75469 = {
+    run = "0vxifa2aclgbpsfns1xis9d09inf50klb4il9az30ls2z0zq1mg4";
+    doc = "0wm13iqxsnnmcgxby49bwh9ahjyaaa4hdrh8m4kqr6wlf21h7yi4";
+    source = "0s0wpcj5628g4mzm6pfbvdplm9jjd1vmjm9ji0dw14fa4mjqw3l2";
   };
   babel-albanian-57005 = {
     run = "170mxpwnnsc1g9s7qnlhjcryw79cy72d8c4m8bhr36i5c78my0zg";
@@ -1074,10 +1079,10 @@
     doc = "00aij1bdybgcg69995mjrdddzlr3hqbhmg8q9nq86cd29y1gx029";
     source = "1930zxk4l6k5q4wcbvpvijv4s0gxp2mkxvblczn4gcbar10vfd4x";
   };
-  babel-french-71907 = {
-    run = "0ccvp500avh0z5h69fag19w4mc8fxgmrnnhy8ci79c3g98g8022a";
-    doc = "1mrgrqfg73wbbh9a924bqp5hn30i3qmxxzp3qljdjhv16c6vgsbi";
-    source = "00jldj92w8ngq3vqxbcic4yhj6hsl3ai4a11cjny7yw2hjv5zb6c";
+  babel-french-75643 = {
+    run = "1gcjrjd4zrvayjv3mbn05bsjlq0rachsyxxxxwq8kfz5nak81516";
+    doc = "10j230yq96495zgr3f35pyy909ndsndak5rd0kyy9q3phrwkn73x";
+    source = "0rqyh3qrz85afi0iyr97vv6j4q8jyjys4imchzfarhnynv7yvs0a";
   };
   babel-friulan-39861 = {
     run = "0gfq4gyi720kp45vcbial0yrn9i2jyx1lzh39lci0ga77y01j3mp";
@@ -1423,9 +1428,9 @@
     run = "1rx0z4f23l22vs9lk246kff3cqznp7rzc2k6xn0nwphqxfap6965";
     doc = "0xcq3ypmsjzbkxivak1j48mzmiixxfgf6v5fnwk22z09c5x67j6i";
   };
-  beamer-73735 = {
-    run = "00dvfsabqr5shfqq3d6axxwjfqh16kv5blvza0czv8a6s55vdq4a";
-    doc = "1b5gq5h6j0v9nbhsxfwj6509sfs1bbzslig1z647zn6afip1jzdh";
+  beamer-75526 = {
+    run = "0rciq2xpf79xq4yfhw3ryixrf5x6g7xqhbm4pkj5mzgm4mvmkqh3";
+    doc = "0jhbn9hfgs3wxfqqprzqijynrb27g0m4x8jpxwz3iprsrmdmyyf1";
   };
   beamer-fuberlin-63161 = {
     run = "0w4asfzmjrzqqc8dsan461fvmkjn21181lij46rhissz273d9vph";
@@ -1579,9 +1584,9 @@
     run = "1ghhmr1b5riskhqyr7x8kqjg76kqshmykw4iji95ibhnz2ywj43w";
     doc = "1s4zb71fp3lss2wj72f92w1gzj4wlb1161cp7s1cc76nzacl00ya";
   };
-  beamerthemecelestia-75310 = {
-    run = "0r13ippbxlrcdy6gdygsxjwp9c2pjzwc0zpyzfyqgx3fnagdv9k7";
-    doc = "0rwbqqzlalj59n4j5ay5mz6yr81mzw78hw517m8yz94bk440zdfp";
+  beamerthemecelestia-75668 = {
+    run = "0sfg6h6kj41bais5p1567145vvp0g7rclhrg6aw45928v1gdhxnm";
+    doc = "001zgdqml7ypn4z578s4yrs858ib9j8vghqavp6v0wbbd9p27i7j";
   };
   beamerthemeconcrete-69528 = {
     run = "0661r339w4473i6d1dj1wyg2pc6b0539pqpq5zwqq7sk2c1y5dmi";
@@ -1624,8 +1629,8 @@
     run = "1xg2y2x69ghz8dy5mr1wqpdbjv7hsg2801ln9yr17zd7wgcip5lz";
     doc = "13b2bblzg7bfyxv7agc31ijgaifjxn1hx2jhfg9gzg8d2qk5h1pm";
   };
-  beebe-75238 = {
-    run = "1mi3s1vzm4ki7ixvyja4bqp9dbn5c2hffbvgc6fg2z6ax04nbvh7";
+  beebe-75389 = {
+    run = "1qcxw3hgkfa8c02sp55877rjhii1lrxrz41f6s74gl3yxzdgp5h8";
   };
   begingreek-63255 = {
     run = "0dl4ap6r3xdwi0kypp6mq171jp4hl9hrjlhfrw9i6pd31qh2bp85";
@@ -1848,17 +1853,17 @@
     run = "0iccl9rqf876rmn635yjb5n38q6d7lyyrpf452i924bg1dawlphk";
     doc = "1msv5fyqbrv3wdqlvpn694nla2412lj1hi2j0k8cykfrqvws75v9";
   };
-  biblatex-ext-74813 = {
-    run = "04ihxc49cbv6538f395har9r3733p9cdxbr0p1zc0agjrppy3zng";
-    doc = "0pvb6id6pxqsg9pb35gsn1lix46r3xyj7nbzvik65glmjc5iy4r9";
+  biblatex-ext-75609 = {
+    run = "1ywsv5w5cfq129v5jbg3bh9w9s0k0jadv5ldb3nsny2fpfyhlgs8";
+    doc = "0ljcwk169g47n8llj23vw7rwmi72dyqr0yfhaml795vjcvk2i77z";
   };
   biblatex-fiwi-45876 = {
     run = "16grb6hqmrhvzryijg6p4q4vf47a0lxa8bw59avlib5j7mqpg0wc";
     doc = "10skq20bmpqymbgxs47z8ac0q5nckyph7s4xwqmpfd7pi2sksb4a";
   };
-  biblatex-gb7714-2015-75288 = {
-    run = "1xgl3pmavf553r4d2vdpsm82r1h9vlmkhzg81wl4fxcy10dq7brr";
-    doc = "1nsmb2xq7psr2cxwn7g5qi1axs15zkcriwc3al9zmxkvww6mxq5a";
+  biblatex-gb7714-2015-75481 = {
+    run = "18chpjg5qmp4z037m1pn274rcs2mydbmvqx0zfvck7m9qrglfysw";
+    doc = "13kzs9k2kjsk6p9dc308zzd41v87pcr02a8wd9d5dkzypy9zx73x";
   };
   biblatex-german-legal-66461 = {
     run = "05wf0z91b7yhw73xz70nfznic6x4iy0ir5savldd1ai67iv6h569";
@@ -2254,9 +2259,9 @@
     run = "1x89sc4grkk3b9mhi4y1gkxm9pcbhg54j8v11mq2bx4nyl0bgrll";
     doc = "00950rlqysn7faapvg9z3knb61f8l5hyy9kjxisbs80z99mxh5rn";
   };
-  bmstu-iu8-74636 = {
-    run = "0yyvq4s2m0322j3z2wn06lnws68nifxmj1h8w2y07587riaxysm8";
-    doc = "0khhcf8i8i0f34vixjfbiifhpsfjfrmh3syrgffvqavb38cv6lj9";
+  bmstu-iu8-75472 = {
+    run = "1zzk2hmvrv8wlz7ydrf4vwnb6r825hrglvx1ancplilpkzzimwkm";
+    doc = "17y8v203yh2fh2xx5jgh192rwrl5xfklwdlzajw80plxjy89c5pd";
   };
   bnumexpr-59244 = {
     run = "06achk9z1waxr6ndcfplnvhvd7k4z1l9mw9plh92qpj1dn48ncbj";
@@ -2554,10 +2559,10 @@
     run = "1mqf3sbsrfjdg782sw9pdbdikzxpbcb2b47z3lmicx2bqfvdhl1i";
     doc = "0dxqvrdqpr7r3l48yiid3cvmk0mlxm3zyimcdvnlriqr9l389hcf";
   };
-  bxjscls-71848 = {
-    run = "1nvy0x44mgi2i2hyclqq0z9802f18x326q8kmmcs7nq75b4vdhf5";
-    doc = "16nnl9zb34ir5hnw0s6imlynw41f48lf7g8x0gl54dda73p22m0f";
-    source = "133150g8h6n03nnnxsvvb73vi7b2h24yg8s940pyzyqfs3g5kh6k";
+  bxjscls-75447 = {
+    run = "0h3gwsaw49hwp57jfrmpamggvahi6mb0af4xy2h6ajhmkg2r92g9";
+    doc = "0rc4r67rfjvqdpi2kx0cdgn7iky5w98a7gj8rwdr38icgknq8vap";
+    source = "16xkn557xzdzrpv1n61qnm0xx6s2qdnwhys3kv5ld8j82dzmb1n5";
   };
   bxnewfont-44173 = {
     run = "0mc8akfajlyl6vfh620h8rcyfv02gdg4ycqx18lhb9vfivi3j4py";
@@ -2614,9 +2619,9 @@
     run = "1j93lljbpwca363sjk5qmljrfq4f671kg4qrnfyv9zqcxcpyfmmg";
     doc = "00j7j75zq3wa6z1liy0y6wzxjv96sq5r4dh7kp9f9icmxzs0x8xy";
   };
-  cahierprof-68148 = {
-    run = "15cimc5inid5zyb221k75dc42gdkvzdvxzh2n6wdw0gj12m9y2di";
-    doc = "0qd8mlngn6p5pzwkhkfhk8p26d9dgac2mn2har0pwvkrppg7vsj0";
+  cahierprof-75652 = {
+    run = "02asdfkrcn3zsl91fsyhnrbfi3m9axkjkd31idkadvab7qlgzcmk";
+    doc = "1pimdrcs77gwz8j0cfw5w914wk0f704x2p1s3kjsxl5ipdbd1678";
   };
   caladea-64549 = {
     run = "1xvpf4ly47vn8askincn7wl8k5skhn5ir2wj1nba6mgf84z106v9";
@@ -2893,10 +2898,10 @@
     run = "1wf5lcqh3jysn0fbzpmh429gmicqhh1kvz26jfl37f1z53g07shs";
     doc = "1akblgsix6a59as4z5z6hhsncnsfxqh78s8gw0m3xqv6wrbv417k";
   };
-  cfr-lm-73888 = {
-    run = "1rd82hl14pczgl2xizmzf270qyrhg33q4g6c0x8lrp2scpyf4fhr";
-    doc = "0135yqdkhd2796y9378929z4vp0x5cl3spncwvqpcj9lndfy83a7";
-    source = "15kq6qrn8q9cnndm966a55kf2f98028qbkwra8arvadwcx2llgjv";
+  cfr-lm-75576 = {
+    run = "1vw8ynqfh5lyy9p34a97fkfl3hwr8vi0k88gzjdmhgaj51pygm50";
+    doc = "16ilcw4m2zs256sipxb1p2k9pkgj5yw9lkrdxqk5n6qb30h9r2z7";
+    source = "0ywp3gwrzdnqp08sh6k8qnx6iwiz4idz8ql9prnyqhgkyysp6qdr";
   };
   changebar-71847 = {
     run = "1cnqflpjsw3wim21ld1qdxm44qv5yc21pz9raw4sn9zllakr1mcj";
@@ -3198,9 +3203,9 @@
     run = "07cbpxyawy44ds1vy6kpp9cxgv2mlh78i1wakzw30q0bj4rksw7b";
     doc = "1riil4lgm6mdh1y1xb542xp0i48xc4l26dkhrpy1lk7sn7ab8sqx";
   };
-  circuitikz-75311 = {
-    run = "08bv51njsj421384p13cm2bblbd11dpfs949ddmb0l7drkxgvkxw";
-    doc = "14d8lms4bsr2wdhc98400zbmfq5g2y7rmlwlv6yfjkg7j8mq55mh";
+  circuitikz-75528 = {
+    run = "0h4qycjs5zbqhx1vhy1bw8f3bvnk6cw05gq2wm5y40pynvvp0w0k";
+    doc = "0p1b4v46dfgjgaqia62nyacjl6ysq8n8n721yc89524brc6ain3p";
   };
   circularglyphs-73069 = {
     run = "0d8hr1lns0973y61qmmz1hg9pc99j3w4x3iaqi0f0jlyzxc5j1m8";
@@ -3226,6 +3231,10 @@
     run = "05bxlkylmilyzvbl99nsw16saqjsqb4bcaa68qkz8m59wz1ji4rj";
     doc = "064c9zg2rhnym0wy2kxj0617mwb3mxpc1rr13lqpwb1f1qhghm6f";
   };
+  citeright-75480 = {
+    run = "1n73bhss661xwsvxbm5jgb7w6pzsnn0m877cgv1bgbbw5drwf4z5";
+    doc = "17lf70nlh625np81mblz8grgji0kpf2pwp9h4ll57w16sm7rvl83";
+  };
   cje-68656 = {
     run = "0v0pya3nyj3phrgy0vrh9psbgawp823li0gvhw84pp9jg0lss6vc";
     doc = "0w5lrlwzff9vcb0l44f5cj5763x8qb17j11kmbxy5p7zxz0j3i9a";
@@ -3329,10 +3338,9 @@
     doc = "1fi2yxxnqlwsq3m66b75a16hpx4vs3imij175dwvjq1nvfg5y8cn";
     source = "096whv58b2g15m6mzg689d0mp6p9yvj8z83w431zbg204h0kx0w5";
   };
-  cloze-55763 = {
-    run = "1w0wydk9kimnihll4r8nx1kp6fccgmhybxl3qzrqxk58x4imp3sk";
-    doc = "1pprx0mdxfn8gwdsi03ifscinnvj7p3w8nwir20z5q5121clss95";
-    source = "1ijnnfq0xrcnysc9sf54nc9a2xg42jqfiqawb8a5jnc62dx9zwyf";
+  cloze-75533 = {
+    run = "1xmxxzk5m8h2mps24y8ljw1lv5xpjm6zf7bk40hh49zj7jfli646";
+    doc = "01c4pi9mb5ashaps56i9qab5ph29j5y3gh0ga29i3sb4lmhfdh0c";
   };
   clrdblpg-47511 = {
     run = "0p38c8p426dn4i40wwhi5hisx3yc8bqdi7vwxdbya02smixkpp5f";
@@ -3433,9 +3441,9 @@
     run = "077f185vcrklhnchlw694113fpgaxy8paxms37rp2br8mbhczy00";
     doc = "13nd3vhxim71kcl2n02fcrm5vwakkrn0f5nfw8irl9i9r9bgy6ll";
   };
-  cmtiup-39728 = {
-    run = "16wg8nw15f1pfcrm49xnna6finbvl0jr0wyapqg9i2jh39c1gizw";
-    doc = "0rr69cqg5pblx5h8xyw1zkap1fj3pmdznycplxx0kd4wqzbdd47z";
+  cmtiup-75529 = {
+    run = "1g4d0ifk617cr7k3wpgrrxl8x0zp4bhp7f76hzhcg6l4gsfx0y67";
+    doc = "1gqcv92mi890ac3p6wnhhwpydbmq3c0y3c7zz7a52f78awaf304s";
   };
   cmupint-54735 = {
     run = "0y3pf2mbhxhn67skzy89850fhn17xr0b0ghcxn1ayq19qr66yrj7";
@@ -3474,9 +3482,9 @@
     run = "0s0145rdpqbbagc2klx2w5h6mlx4ns0qlllws31qbvy6byh65ngk";
     doc = "1pj5qnzfa7725v6cixkznrs7yybc2v0ik9q2pxa4d25rpfxap524";
   };
-  codedescribe-75357 = {
-    run = "17z91g0dcxqglxb3zi4sk82znp9qhgdlxyvvfngl1j3gvjvvv94n";
-    doc = "14mwijgjgc7357m01lgm6znnibr45jgwilcnwnxql9v2drhm202p";
+  codedescribe-75416 = {
+    run = "15yqkmgyx8ysacp7gp798nib1d1is99ra2ym42j64i8bwzyv4vwi";
+    doc = "1gg9nk866qrhjzx06d163b5nspl1dbv3yj0r3465h481rah12bk5";
   };
   codedoc-17630 = {
     run = "1zz70vp8ssblnacrqdsq9nwvf1lw69mlk9d94cfjc818szcgi9v6";
@@ -3548,9 +3556,9 @@
     doc = "14bw1g3dna2ykyv4fl32gvqjs0n75vlfpc9icdk09l7zhdspsvfn";
     source = "1bssn8rjrp34nm6qhmzcrcn6a0ah9lv5n94d1jxqhhaj4pmimd2j";
   };
-  coloredbelts-75320 = {
-    run = "0icdmgc50q2w13wbvvrs1ykdz5sjx80036fziz3j4wizx16r6sd6";
-    doc = "1rg7vmpcqbcv5y2ccrc38yycg0s81ajzvy4c2b9xdx78dp55ymn1";
+  coloredbelts-75621 = {
+    run = "0afhybx0q2sx4b9mbv7pxppxlam03cgy8id0smxx0j7pdfgl7d8w";
+    doc = "095g2rydx496ixm093d85jcq99l5mjbmc561f304cbi18ivphd2i";
   };
   coloredtheorem-74812 = {
     run = "1akvgwz3vgk0skblbpxi4js6icb5rmcvcdf6hzbkpgr0w67cq0zb";
@@ -3741,9 +3749,14 @@
     doc = "0kgdggc8gpd1h7kdbh3ala5kz8rs56bgmwgv9wvxsqx4sn19q2fy";
     source = "1y0g7sj696d6qhcw8vrpxr8gwik54slp7lijbxz64ksqbw5xjqv8";
   };
-  context-75187 = {
-    run = "0qcrz5r246i6r2h64ma0hbj7bfxwy0cy0k5xw31kxn5r43adxsxk";
-    doc = "1dlwrah0dsal9klsjjhpkvpxqyqm76va7shlawdcis9b3swyagg8";
+  context-75614 = {
+    run = "0wphyrbh9v1w5d65mr059kq3za3hzjdac1dfpfd50qii88mvri95";
+    doc = "03p715vaj4bapdf7gc6inrh4f1d6zvvlyaqg19dvx7k2wx9pahck";
+    source = "0dw6nqlqcpafcc9mskhcszkk02b90bnd6s3f4gvwvfcj6acsnhcp";
+  };
+  context-animation-75386 = {
+    run = "1cy0jc6wk9kfxahndf82wwns4dhn1nbrxqx8v5bfb57m23id8vff";
+    doc = "03mdp7233r9snsz5g43h3axyhcf4vgpivfhfv4fy3vh1ya5fx8fy";
   };
   context-calendar-examples-66947 = {
     run = "0asc49mn24ql4fk73089viy3s6wff865xk8af7h67ffsb5qjnld8";
@@ -3757,10 +3770,6 @@
     run = "12vqvbp7ns9r5nc7p7nrlsll3jp3hc4xi9wjyjq8lrmd8ly3v26w";
     doc = "0nawd3x4rl73s4mhpq2wd1sqa8i6k2n0a39sqcaf21zx99mpiqp0";
   };
-  context-companion-fonts-72732 = {
-    run = "10ic9wd239hw5sjwyi1dkzc9mah5vjkfnwh9w78i8amhvjf2qd6i";
-    doc = "0k4x5d6bmafj7dvdhqr4214gkj0gxzi0k1chi1pwm33zgk5nma9b";
-  };
   context-cyrillicnumbers-47085 = {
     run = "1gk4ncbfzilj98s7k7s43k6vb3il511k434aj34fsvqh5x9x4aw2";
     doc = "0f7r9qgfc8h92jprjqa24q4vpz4bqrrns3glhmwh3qmk1f2gyw73";
@@ -3777,9 +3786,9 @@
     run = "17sn4nq1fn3868xwnlg71fqx8cjfq92dsiar091635cl72f4fra7";
     doc = "1fgi9sg2392syill14msv8hib1k349pcvbldiq1a8g72giqkf5w8";
   };
-  context-legacy-74403 = {
-    run = "09r7n7lmn5kl8nasnwcxawajhhln3ymvmm5zbqbk8di1db7d7i4n";
-    doc = "1z61m0pbq2ig4nygcrjamvfawfbmqnshwf5c96rkfvms0siyrxy5";
+  context-legacy-75496 = {
+    run = "1rs33rz3c0b7vixqq1npp7hqmd5zr5sqfx94i2i1c9449h70zmmn";
+    doc = "144256sa2bwh639lnjpb9yi7wlm3sw77hws9xz29myq7cw3r9afz";
   };
   context-letter-60787 = {
     run = "0bnd56v120h3c235n9v2h6mzvmd6fy1g837gjim5fkkqd7jyzp2q";
@@ -3808,10 +3817,6 @@
     run = "0fnzvzpn2d24hdi5g18f1mpaqkyrcf8kvkprqdz1jvlkqld82kd7";
     doc = "0dqzxcljl1mn7qs7hk2pahvc5791m4c911j5dv85fwaladhjv9xb";
   };
-  context-texlive-74241 = {
-    run = "1amppkjq84z7kz9p8rdhp6b6xkb64nbn9282wis8n5px46z74k2b";
-    doc = "1hqpzb8786fdyv29cychqr8y7nmj0lz7an2hxyj4m7jbq8zlqph4";
-  };
   context-transliterator-61127 = {
     run = "137wjy0whfbwp95h4grypwxld7kxlx9h6l3bkd5bpfnqhg70j05d";
     doc = "1snnrk0h6pwg83qzsv6mk3n5fmirk6rxjih43rcs290amkx8i49z";
@@ -3945,9 +3950,9 @@
     run = "0wqxvh5mnrl59ry0qahxzlfajgpp0yj27h0falxnr4m5iygv7699";
     doc = "0l3z0fxsdlln0hjwkxf9ka9hw8zmmixml9lfy4kbrn88xq6z62yw";
   };
-  couleurs-fr-73069 = {
-    run = "1479gy549yj0xla35f7ryvh7vkxppisvi4kz7ji9v2219hx4vkg6";
-    doc = "09fh8d9bgh0gmabiq0d9l7flkk46w8yzqksnfygmbprib15b65ck";
+  couleurs-fr-75667 = {
+    run = "0cshm18x76an92x9d332n40klivl690bnr20gycyvarf3fg1ysr7";
+    doc = "0z4r0b43lx36dmmdks42lhin49510fs8b2p5kr82pnxql4kgjccj";
   };
   count1to-71526 = {
     run = "0ggjaqkfjiramhiljfwc6bggky9c36r8qi33bnajpvjbsn4fsvrm";
@@ -4022,9 +4027,9 @@
     run = "13pnxidnbc7arwzhwal5hvpk30xbmx8j58gfipqwdm3qbvm40gcq";
     doc = "0k5x9gy2fymxzv3vx5dqj5f3xs86sa486qzgv8xswyrbii6wplp2";
   };
-  creationboites-75117 = {
-    run = "195ns09scdd2pqq2mf1bl61m8ysycdxwpa993lvb9zjgr6wgsmhj";
-    doc = "111c2c8bj4r182hlz3f6633fp9f2mrzf1xak5jb2a0yz2j4yyfvl";
+  creationboites-75661 = {
+    run = "1vkzqlyz2w3fn30vmprpzc7kb2fz63ygp0vrv5kpdf3sgjs83f9b";
+    doc = "0n3f5m47cdlc0ca9n9hdlnwaxryfwl15zn5ars42ag4l6qhf0bdh";
   };
   crefthe-70156 = {
     run = "1kwl01gnfr8xwk2zra14faqq4in4wijc03g5sdvgh2c7a9j3zm00";
@@ -4246,9 +4251,9 @@
     doc = "1pq06p85kcki6rb5pvijly7h135mh0kwaxq8zz23l9c3lssjpj45";
     source = "1ah7iacvkvf9hmkdysyfm83fzypi4j6myg2a215hajda1fxir3np";
   };
-  customenvs-75362 = {
-    run = "12n63zwilgbsdrqfhhilvw8cnqpb9bqrsf3qissr1zd5j183w76g";
-    doc = "0dvy10mb03li5yiarqz33mk7ydmayw1vcimkb3d4yrwjxddxwjcy";
+  customenvs-75593 = {
+    run = "08hn88jcnlv78r5r03bqac19plpplafm37k3zrixa5fpgim0kycp";
+    doc = "1k35vcwhl9ji76p13rb270wn4vajzyfiswihidw3a0iffxnshpyj";
   };
   cutwin-60901 = {
     run = "0camjay52m2fbg4df7rrswfn30an4s40bvyvssdcmhmqlbvsh46f";
@@ -4612,10 +4617,10 @@
     doc = "00nksa78l2hi8dwp72wcz7b4sx1z5p88c9pyha975xr4l5lbli4q";
     source = "0pgyjb07flhfr0dy1rqk4j237wjskxfsldrl58hzdanipqn0jyyi";
   };
-  dccpaper-72097 = {
-    run = "0wwg1k9n7fkqmfmbsbzjszzmljrh017y30dix0r4mbyn64bhdglp";
-    doc = "0kvv67jhyr4i8iff1xbsk66l0m4zaxf0kw3m5pi89aikchiqngn9";
-    source = "1mmdl5hd804yfdf6pq6gkiw03cr2csdpmhss9nfgnsv9g0jybyk7";
+  dccpaper-75491 = {
+    run = "0zb6v92aihph0ry1sisn0z8bvvs8hyfq9mn6k1fk3pn3iz4j567k";
+    doc = "0x7n661vldh2gf6fhnzmr1kifaj3smiw7srrhgb6c22pbqhyzld2";
+    source = "0q1gjmwjkwanjbblrx2lrawn13q7a0r2xx2rla0ppjisprcyg9h8";
   };
   dcpic-30206 = {
     run = "0yfjhpn8hr3yk4dyjfzbc8g7cki64039lb96naacyv8mjhqdpgyd";
@@ -5628,10 +5633,10 @@
     doc = "0nyx01a5hdcc7hrxgfckbrbwqswjzb8fi1kff7np8641a7bpjp6z";
     source = "1iq46m8ygwbsdj05q9nbqh3ylsp6c05aqrbwr1dmv5cl6yp34d58";
   };
-  enumext-75373 = {
-    run = "1wzjz4i3n7rga5cfxblq5pxipjm53wk3b74cwfb3lig19shncdh3";
-    doc = "1h4a52cjzsdmzifdfma3fq2hqqmik6hjl888prm4sjakmy6cdxxp";
-    source = "0qi9pmmp6davhn6iqnag2m56nahb5xvc059g7i9y4cmpv72wq8yz";
+  enumext-75485 = {
+    run = "1dlk1fxaw522g6qhnvz60aahyaz77h3k9ggmw62fs5iah7v56xbg";
+    doc = "14nwgdpbbvv4vzyyc55fngllkwxlr338j1r3hl0694v9ipvdir80";
+    source = "1vj9ncv2y9mck5khnc08y64829y559givy64ycknbn4g0209wjpl";
   };
   enumitem-73750 = {
     run = "1p3md46gbg2q1ic1d3zhvvprngcc4n911rsxmb11r24yd41gm9lf";
@@ -5666,6 +5671,10 @@
     doc = "008sj172bzfaa4k6i20p2dz3dv0y966q9rfcj7gkh05i0bzlpzrz";
     source = "0l371f2l2mb95cxls5pxy596kvg8z7p7r4vgczz64ibb7nksc6il";
   };
+  eoldef-75593 = {
+    run = "1924sxzfsg95v51frw216rprxmyp5adayh01f9a39yavirhhhha2";
+    doc = "0qz54x2kk2lcp83lmv0di4mlppfhq8r5hzk4c6nd6h39gw83wnfc";
+  };
   epcqrcode-70956 = {
     run = "1mg50fy7gwvrxf4vyrxgc0sxljv136s7s3i4vnr3xw1z33mpg432";
     doc = "0k8lqjzmd8lr334zw4gg5rdgj6vpi6l30p4d02v1ggrpjj74pq2y";
@@ -5765,10 +5774,10 @@
     doc = "05vh8d0yyqhn7d45ykrql4dbn07f8yh4jmr6qmx1mkhyiz44c9x6";
     source = "109ds6zn3nl17kb4z6m1xpa5ds2iwqaxqbf5jmw54547wv34havy";
   };
-  eqnlines-75356 = {
-    run = "0hm64hfab0p1wfyr71icnkpxb303c5icffnk1fbxbvvsmf05mlvz";
-    doc = "045zp0c6cb3d4mfdgyhvzqpnyapv7qczqaws3wjjgacgzy851h5y";
-    source = "0y40z4dqmgv6ay01dkjbdv13d1fgl6hkqblzm7sn80dsxhwn213m";
+  eqnlines-75593 = {
+    run = "0inrbk8miph7l4dhpggq6nq9j8pjb2n2vajc2w5izf7yvk7hgxmb";
+    doc = "1sv62wbbn58r399f3vx3lnb3swhj3gkhpz2svr0jhxd9wgrhkd3r";
+    source = "1fq9qnn2d7l8pssvi4l3nz2yp2n3ja9q1x7d0wmw58zaf6593idk";
   };
   eqnnumwarn-45511 = {
     run = "1mv50r9g43si8kmdmf3kgcjmw10kzipq67ssd3vllja4pn9yzmz6";
@@ -5784,9 +5793,9 @@
     doc = "0nv1yqxjmp4mfksmxm373pmy3zzbfcfvi683dalpslzq2qyz20yv";
     source = "1vpghcpm9a2pvi3plh7pjki7sna3hkzvq2xj9gzmhqxcpw3jskwx";
   };
-  erewhon-70759 = {
-    run = "1nw8y88z39wm0f312a8r0hwmdy85nynrpq8k78l1iabq9i03316h";
-    doc = "1xmbvmnp0nl00nqdyql41dql0b856cabym2cq6yyn65s2prgxgki";
+  erewhon-75452 = {
+    run = "01x58bx32m1xmlkvbp5npyby9yq81z39g66l53gilz37316707vg";
+    doc = "0f0gdm9czqhw9809bfbrx84k7darwval6h5d7f49zgldvk9sixcd";
   };
   erewhon-math-74006 = {
     run = "10gb58jnm5cf0m1f9ki51n8sg412qd2avxq4s6pr74mf7j9rglsz";
@@ -6136,9 +6145,9 @@
     doc = "0a5kdxgkzlf5rm4k71qg66n013pfmhd453pdy3s4dkf3b88p6vrf";
     source = "01wm7aly8fsrxw8psnhg7kp53qjyrz3sasiziv0qgs4qllp8ywz3";
   };
-  expltools-75347 = {
-    run = "1kkr87791w7frvh7bk2rdjn98kx1wm2y1g01w1hi63w5jkdria9m";
-    doc = "0s7z9xr4026hph06gzxbfkril6lll88b59lc9mky6dnzxjqc7zxk";
+  expltools-75612 = {
+    run = "1g38siiw07iwxfnrylacwdpprpimjin8b3sgvab1g585wzy3kvqk";
+    doc = "1n2p1ccbciy94yp30wlnkjpxckamqsfj2vsyvsqwg0zznwhn0lyv";
   };
   export-27206 = {
     run = "0la9v2m3n15hgds8mmp1c56dz0a7iqygjk2qnd99n5924n187wyd";
@@ -6211,7 +6220,7 @@
     run = "0n8wwl82w7hn11l3c3fg7nr088v2mv4s2d3ynwahgy18k6953pxm";
     doc = "10yh7528nms60ypc2zh9viamk9cihi0a67jcvwzb2i8f88sx4cfq";
   };
-  fadingimage-71190 = {
+  fadingimage-75447 = {
     run = "1745w26ssz72k0rijahwg2n0b5p35d0rrfy7dir4chk7187a50d2";
     doc = "1sjabsaiy21hn43dzhmglb5vfkh0mvy3jsirasg3bxcd2nhilcm1";
   };
@@ -6298,9 +6307,9 @@
   faq-fr-gutenberg-73163 = {
     doc = "1ap9kxsrfvycdp84mfq0pl3icf9qrzy093gxviv5969w8vpvqf9v";
   };
-  farbe-75360 = {
-    run = "1scxvh4sh97k8d5ki9wh3xldws325yddk2268gjak755fmkmvniy";
-    doc = "1bvjnbmzxpnrhafancyls77gac3pngfcv996s6gsrdad06i73lkg";
+  farbe-75449 = {
+    run = "0yyyyz97i2klm5wh2527mm91i37rkk5p6m9mwf28sb9arcy6wh0h";
+    doc = "1jgffgj4rivjycr61cmxa3gglyxcs64j064mx381g5a6shcskxlj";
   };
   fascicules-54080 = {
     run = "0zlkjn8kg6vb58xp2xh7jwjk6dmk6knzqh8v7lrdbmzhw9j28vwb";
@@ -6537,10 +6546,10 @@
   first-latex-doc-15878 = {
     doc = "13ngk5pia5vbrbb4jrrlq1lmyja08m7cy4ydcjasxha8kns001ss";
   };
-  firstaid-75374 = {
-    run = "09v1rkbx73wg1qh1n8qq7h7j7ag26yw05xdvsvjyax0a3zvsgwhp";
-    doc = "1wz2sx8yyln74pab4rz8v5cbx5rqr06azdbz7dbah58izv9sk010";
-    source = "14nigr1q44138xv0xifjn1vi9cvab8ypn7w5jwq4ca0bpki83l6c";
+  firstaid-75459 = {
+    run = "11zmq9vnqwx9zh22gmmpd8zgzv6fld1vcj83y4bc2q6yjy8ffmrj";
+    doc = "0yy1gvvcmzf9bc9cp4fx2cdq3n06rrnvkwz7lhidzgp4lrdy3n1w";
+    source = "1cpadjb0x5dq3s37wraxxpl1q6rdd8xyjhv6kwapj8vbsh7n996y";
   };
   fistrum-70187 = {
     run = "08cp0igysf8fiznhiparcc8w1raqzm7wwmz2havsjwy8qy66zn54";
@@ -6808,9 +6817,9 @@
     run = "1ccfywcywrrim1hk7g0kg0bljq034fh27qrr8w8ypcyjdnafkhxg";
     doc = "1fcsrwbn8kiyw4032kkjg2668ax0kfcb6g4kzgp6bjcmqzy6q1zc";
   };
-  fontname-74435 = {
+  fontname-75544 = {
     run = "1mkfjhhck9i2yiwlrxz9prqfsnrgggzqgs8p878kf13aiyhvlcz0";
-    doc = "1addj139z99v6si0fvlxf3yy8z1gihhrj1vf23niiwp0xiwvwcdm";
+    doc = "1hwzqsr7wqd31z0n2brbk65wh6a48qqf6xwwzzz4r8vx76hrg4cx";
   };
   fontools-73362 = {
     run = "0flcjgr08acs1vgycsjbw2ppya9i7x22hnhvsmshx9hfdn5jbyiw";
@@ -6974,9 +6983,9 @@
     run = "02m23bx1p090m6w1frb2k6m0cv6jk8d9fdbmjscwa7c9c55qh5gd";
     doc = "11kj5gczbhb0imfsf30hc74s50iwq4zfs79j6kv62ib6v3p32mm5";
   };
-  fragoli-74788 = {
-    run = "1pmg16djqbkv05r42jmjcwzxllbggc1vw50wj9dn3wbdv5m82q0p";
-    doc = "18sh76pz3a4vk04k4jvc3v0qn0j28325ywcy7155ng4w4sszfrzq";
+  fragoli-75517 = {
+    run = "0h3b0c855wlh2q1x0sxxrbk2hlr98hd9syfxf8siayfgm0ismp0p";
+    doc = "1lxdqk5js2a4yl6z92a70wbig5g1aqn1gyzbmyyziw1sks2b3g1m";
   };
   frame-18312 = {
     run = "17r35x914f3h72drsszy74ir5phcxmkrcvwlrfd11li0lsmiyj62";
@@ -7172,10 +7181,10 @@
     run = "01h1x9v9zrqyyi88iznyfhjizcslh0g3n0cwwlqxdygajm52lp4p";
     doc = "1g1xmasj3pmk6vy76bfkp7fnmhivprs813mn1gg979gr5ya1kap0";
   };
-  gbt7714-74594 = {
-    run = "0nlwck58dm5cbd43b9g3i3xyn6ckg34kz54lhw6d7794bz4qn4cw";
-    doc = "1izxz6hwryp0xsgrh8rs302b167qv1ymb3gfvsc9g5k06nk1c8aw";
-    source = "0iy8css8pmbj3ziqd0mgwi8y151y1p06gbrca5nfmfy8zdasdjij";
+  gbt7714-75577 = {
+    run = "1ndjn9q16b5y13jy2p4q67l31b6g35xz2hjv2mg4vlqy39sqha4z";
+    doc = "161nc7j2xs7hi0bb0617w1lph570x1jbqf4zxby59w37cj27qzby";
+    source = "0zjc602yhi9nlkb4iz79ndr8vz5zcicskzxvbjacg3zskpv2n6p0";
   };
   gcard-15878 = {
     run = "1pcxw9mg6hadr5c6m4z3pdzs0b9jw22injdlk46xxhqy5gsafa7v";
@@ -7233,13 +7242,13 @@
     doc = "0826rq87q35knzmwkhz6ipigx3s3hkzcypy977qa0r3ibcbdr7ap";
     source = "1na3aqqjfp9p9zb7hyzz6wdd0biiigih9fq6bxygcwflbwbhks6z";
   };
-  gentium-otf-74545 = {
-    run = "1hps3bb50079k1a8bj24vrwmi82hj63f61pblhs17h7qjbychrgz";
-    doc = "0xi2gccajxp7maribklfdvwj2vql4g4vbjqilfssm2czk7iip6zf";
+  gentium-otf-75417 = {
+    run = "06gs94n4kh2jivghzvaygpwb3fnrdda2yffsij8hccqwpcak1szn";
+    doc = "19bq24ac5hzqiw7n3p1hqgqb5yasim5vhiykr1d8h79lxd6464mq";
   };
-  gentium-sil-73571 = {
-    run = "03s590n4w721ph1mv7k3q8nb8akl6v40whd2xz0pc8hb4qy7nmig";
-    doc = "08nvq6frhj78qwspnx8wkhyq8lhkf6zcyqwy5zjj51mnjv8gfvfv";
+  gentium-sil-75403 = {
+    run = "1zcbppck171rn8msmn2r8wy6b3bya2fbkyhalmzhgc5wlzfizbdw";
+    doc = "1cr11y3j8lljis92nkdihqhiz6z6nsl47v7rfgv05izmmyzjk446";
   };
   gentle-15878 = {
     doc = "1l5fyfdbkpqlgpgi1hrnn2sz8hchlnp7z5s5584czafvs10jg6vx";
@@ -7285,7 +7294,7 @@
     doc = "1m2wfxyqkbfk7zk1czmqp8wwmqd091zijqxvanjxf7azxfmlnvwz";
     source = "0njzl590bsmdnvm1gfqfjf5xpj9mj5ijjxjjxiya0741ylhwv6p1";
   };
-  getmap-50589 = {
+  getmap-75447 = {
     run = "158fwravmqda1zwzw6qzvq7lrd1xsjm9cdw3qgif2jjq6zsrnjqd";
     doc = "0s9djdlchnp6w7wr7w2b4jj6iq3v6f8r1ri5kbp5q3hfshjgah22";
   };
@@ -8136,6 +8145,11 @@
     run = "06mhmmw8544s25n8b71k70gkjk41svx56mhbbaalvylrcfisz8z4";
     doc = "067dyb73ra6s04wa0nk5jjs83i7ihcn8ipzvzwqnsq843y073v16";
   };
+  hideproofs-75514 = {
+    run = "1nm8d343qkiprv7zggymg7ipw1n308fp7g1n1k1v2kh3ff37zyba";
+    doc = "0qivkcrv29k35zyvmc981q18d8lhv7jxs0a2bw3p4zr2g8rppksa";
+    source = "06nblxgr86y33bpv806snn6vc7pdigsimxizn1qwbmag8mdp9i0g";
+  };
   highlightlatex-58392 = {
     run = "1pmhvjxp5038nnxd9bnk3s30wgzxvbzq6z8cfmvz0k8h1nzkc1a1";
     doc = "0q4v0dvr50wd0qbk8xvn7bayyq00kj8b8wwyn6axia3mpjmr7a41";
@@ -8330,9 +8344,9 @@
     doc = "1rg3rikk0393c4bzz3gzrm99g34pb4w921cm2n3a3nllfyr46bmz";
     source = "13drx7mgynwmzjzg2mnwyfvn3hhvnmkw21sl6frkd575916k6z45";
   };
-  hypdestopt-71991 = {
-    run = "10q9b2a3i9fdqlgxhsl4gggla2p7hkw39fpv9mpqllbm8nsk2x5s";
-    doc = "17faz3aaq5m329l28ind4i30q5bjk98jx212hwwrs2lc7l2b35vm";
+  hypdestopt-75593 = {
+    run = "14y9az5748mbsiaq2g1vwga32di71crq0aa4yxsi02icvm8a2z4z";
+    doc = "0llvmpqlsdjfjfbi75jcb8fcki6xrybas8qahplwyg57vrqh6ydp";
   };
   hypdoc-68661 = {
     run = "0xbsmzlj9hf5y349r4mvvnzc4k183fzr8lp1f07r1dc0nbff1qvq";
@@ -8357,10 +8371,10 @@
     run = "09lnsw7ycwkk71fyjk8zwgzdjv8ff3k028q7hr27dqsiyg4hjg7a";
     doc = "150ayv12ym9h68a09h1xakdfzccpix1pff9blkzjq6iz5imzzpr1";
   };
-  hyperref-75281 = {
-    run = "1ccv829i08lrq2ic2ghfh6kmrjg7d1h7030kmg3xgm1rvl206w2p";
-    doc = "0n5d983n8qh7ym0bg6m8sffrj52grgybgs547da0ddpdgfgj3ksb";
-    source = "0abff5rry92lbfm9d03dgy6wp438sncrx6dsm0hwihh2gjw7d1sv";
+  hyperref-75562 = {
+    run = "0cpzr502k4cvj2cjkh1g2n56x1kwapqcjnn1s2sjmwhpfc6bbir0";
+    doc = "1z15cby5vp8vb1b6dvczaky90k3wvfmmb62w9xk8pqb711ddxfzz";
+    source = "0jzfk86p15kwkmw2bkd6w1fk9yih15vg2ahjclfvp8xjyzy2sgpv";
   };
   hyperxmp-70694 = {
     run = "15ikvw9kfarpkqymwz8cvmfkz23zrx8iqd50kdhl4r0rv1cn5ly6";
@@ -8544,7 +8558,7 @@
   hyphen-slovenian-73410 = {
     run = "0hfqqww72c8lm3qn353qf6nmvd8rv8yklfi2s6jls9hfpibcw94v";
   };
-  hyphen-spanish-73410 = {
+  hyphen-spanish-75447 = {
     run = "1aqzyd1vrmkgja3b3lshkci7cs1hz4i9m3f1ag9wnd9di227h490";
     doc = "13kmgf0lwxm54gs39lm8vgg2hhajvqwviql1chhv2l7d66mxrcrm";
     source = "05r3c2m5xfs6yl52ms6kc95v3x82zbs4py9ip6xznshfs5xakb85";
@@ -9199,9 +9213,9 @@
     run = "0wh74hyyd0jrw3ijmd02skk2pv9nmkrkxn2k1mqyd2b9rhq250b7";
     doc = "0m7sfp4r6mxdmrgspwp3fpy3a6i125r2lvh9x2bz41zsmcm0rsdc";
   };
-  jsonparse-75335 = {
-    run = "01z2qb3h432msafjyckkag42qv3950ma8aa63ym3hlp1a52ipwhd";
-    doc = "1y1d1qiazvmizvmpwnwcc1hs2r56w0f7qbpgxsji7p3zlzs04p6b";
+  jsonparse-75660 = {
+    run = "0ia7x123wgs081n0rx5dq0ibrz2j4yvvai6pgdzlza2c3c5whigf";
+    doc = "0m07bk1qnadksnb7yhsxrmfzl1ly632qhzpm74a6aw3gmc6fgdrd";
   };
   juliamono-75211 = {
     run = "1nrc29ywa0ivpflypscyaambwf3y3fbkpaqv067rgsz55jjmw6aj";
@@ -9351,9 +9365,9 @@
     run = "0h0ci8pslybspsnpmv73qml22592vp5lr50qqppyhw8qkng22gsg";
     doc = "1ig565mxjnji3ng8vsc2wa3jyp6mrhma4hnb3shwnrj9g2kvj84w";
   };
-  keytheorems-75264 = {
-    run = "01c6cwb82w7b06qx6gy07zy0dl09yzg7bcqk8ky0jd1m4vfkr4w5";
-    doc = "17i93d7m48fgsprb7gp5zg9zj4mw03z215bsnnx3k0ldiz7xmv71";
+  keytheorems-75561 = {
+    run = "0la1rvvr5wh0v624cdjv7knh69q1hmfk41f2c2mmq512y1g0q97n";
+    doc = "02li01pwxmvbz6gjv0nc4vgy3y53aan5zmh1jwhjk1rfm5w97mnp";
   };
   keyval2e-23698 = {
     run = "05ssgrl08d55in1wkam99bfdfkjhjrda6j96b6nmj61sp97yg3ig";
@@ -9422,8 +9436,8 @@
     run = "0kgsbg4is158j1ssjwabicw38mh2cd4n1ggxinflb8i18xsmlgh0";
     doc = "0f070dxww75g36il70gmrx9bn0f0d3mmh26fmzqb5zmf93hyhcsf";
   };
-  koma-script-75378 = {
-    run = "1l153nx8nlkgnlhr0ybqzn7i11vp7rlmr5d2kqfcjr4886pnj46i";
+  koma-script-75394 = {
+    run = "198v94jnyj9zi97qd9bljgzjl706vsqcff8j0q6fchjvm2m5a5ir";
   };
   koma-script-examples-63833 = {
     doc = "1s95a3vgjxrn34cpcinkyr1yw2rj8s2973np71yxrwzi9dqdjpn1";
@@ -9462,8 +9476,8 @@
     run = "021hgi7iw47b3c637mk0g4v52h5ygx5w1060bpcknjlbg0qb09aw";
     doc = "0l7dby446xxjwk7vl1h3w4xsid4dqd8zdspj1f457jy4qwjaqf88";
   };
-  kpathsea-73918 = {
-    run = "07i6v342jdcjxgixz21f6n64wmhjk5nyh6srmdli7p5z5rmg0z6s";
+  kpathsea-75425 = {
+    run = "1yaiqx9zrhw0m464hr4slr5zk758h927mjsaa7f9vvrag5j1ax0r";
     doc = "10xbkrzv6d7d10m09sdg811488601lkmilc6n7p2if1pfmmbmj3y";
   };
   kpfonts-72680 = {
@@ -9536,15 +9550,15 @@
   l2tabu-spanish-15878 = {
     doc = "1p83xflgv8x7nq9mylh468zn3hz5pv3zxprc63q51fwx0ylxfdbk";
   };
-  l3backend-75045 = {
-    run = "1x5b82zhp0kxpzg8f17k59r2rb88nqvq52k6ha1d4cwq87jc4qcv";
-    doc = "178nd7m04ad31g96a4c0x1ingkpl7v4svzyks073w8a2kj0cq6pw";
-    source = "0gmlchyjxmx65nwdm0xxyiwkcm0wvbdbwnmi1f5g6xg3fagziqi6";
+  l3backend-75628 = {
+    run = "0bfdv4ascpwvzlrp8l9cnnrb6djszr2qfx32sz9pr9fnvnapk5xc";
+    doc = "0n7q0jm3dwjl65lg3hbxjh9b8y62359nhjwbjmfz5hf2w45h38nj";
+    source = "1q7vhny25ivcqbygrdypbppaaa486b7q3fc43406nsww3a5nh8lk";
   };
-  l3backend-dev-74956 = {
-    run = "1b77399w494bq4h19dshi84i729wrbzzw09n6v1fwdwmv4q3jys4";
-    doc = "08qgc1154zbag06x0dijfb16i404b1i5n7vc1rdg9b2lly90szqd";
-    source = "0daw20y06gr65zs2g0pn9yh4wbzixgdbwyw2cam96afxqn02q0b3";
+  l3backend-dev-75463 = {
+    run = "1yg3ch2s5zbi7caw64kfbrhjqw0kwr9mnyjgzmxp2an3khnvx814";
+    doc = "0r8plv35kj62mrp6r7ldvap03cy83sz8rd478af39qs98in4pblz";
+    source = "1h2wzqhqkkgi2cvizk366z52pj73zwvqzkl5h8cg2z61mf0hd9wf";
   };
   l3build-75155 = {
     run = "0rf4g8i1ljk7s8dncvlm4wilys0fy7ln6c67cf7k4jnj7d861s93";
@@ -9556,15 +9570,15 @@
     doc = "101b2qjs6gm7rq5zamk2x0h2jygl5cql0jbrc8a62wfqq8z47z7p";
     source = "1y19gpqr8fyk4rjjfpkanizmd0qwvqky88f1ipair922k2ggcv2v";
   };
-  l3kernel-75374 = {
-    run = "10nbr909y4pj7d887j56rhf7g4zsdwmg3whw9wifyljgawl049xg";
-    doc = "12v50fdlx7dx4aqkd57ldbaa5cnl1834dzsrcr5rkxxm8nzcxl26";
-    source = "0jcjlf95imbms482423nxvqknbr7insl14xcbk5dq4pbfqvyfgn4";
+  l3kernel-75627 = {
+    run = "1jhf323n887hj3k80qnhhciw2x0yxvr3fjn6wx1k1k9xg7smny4v";
+    doc = "06vhlch7p2gb4cf7rhx4j7k2gcbzai1j6mzln8wasvalnn41x2sg";
+    source = "01w944bz7x4ny4m0a48lbq0v88yvadv88ngrf5v6n0x8q8pz271i";
   };
-  l3kernel-dev-75322 = {
-    run = "0m409im8cc5d9fcr7ci95qc7f2msfq7d8k9nl5d2r7ihv170la1j";
-    doc = "0zwgyqbpvd13cxyhls21g9qd6zybhald9n1cxl02yhmi8pl7jcly";
-    source = "1fxg5kgm4wx9blfcnv17ak7pbzmb7v8rmxa46wcp6n4xhzx14a09";
+  l3kernel-dev-75655 = {
+    run = "081wy0ls812nzy2rfzfb5jzbmhx7b6kyjjby5xhdkrd8jij1p62m";
+    doc = "0jg149h1qc1qhfhdr7cjfqqph1i340l63rxgxz8a8q4yllhq4hpb";
+    source = "1wh712d31n99ar7i4wim8zdz5hg6bqm7xkyxlp07z828fy1w4p17";
   };
   l3packages-72128 = {
     run = "1h97bi83k2c66kh8zhymcsma28nypd8galmam8fc2ywix6b7z930";
@@ -9649,15 +9663,15 @@
     doc = "1123lz0ki4kww93952wqrhrw9l2cnk4wrrwyi0dxc5w1yfn2gg87";
     source = "176fk84mbb6w5ql94381kz05lh8q8im7ri6rfjff7f4ymfjnh2jk";
   };
-  lastpage-73639 = {
-    run = "1f6c79my2fja1jrj58z37yxrimfqnia4c1lqcb6cs8ii2fy6g8jb";
-    doc = "1897y8yvjm8jqyjnjd1gffq4wrbyhqm9dx8alnxw8amkwr4y6p6x";
-    source = "145lfy9sv524lghkn1gnf1chljzd4vhzhq4r0fwijbrc5hri640l";
+  lastpage-75414 = {
+    run = "07wir9vdqr0wgamrm6ijl5nqlw0mw4yx8vxg6z0gdsic8pjz886g";
+    doc = "1ymhpg1np3j5mpjx68ji0rsivw68dd7dswmcb6vvdppgvim00szj";
+    source = "0nx5f8f991c8cskk2aav4xr1v939nqzdvlq2s4n1j64xx13fz0hk";
   };
-  latex-75374 = {
-    run = "0yzyzf4k4nri1a78wwb8f1n2g6nmrwjz4vx1h06cikkvnhk0rvqd";
-    doc = "1mqfxx2c085sb5nxhc7sxk6v00zic9x4f30zpxn5fvkb5crkk38w";
-    source = "1l1jzd4vdf2692af97ymzbzd35wp05bmsjj6nvdnhmvd7y33wfj5";
+  latex-75474 = {
+    run = "0rjg52am3y0mw0rd1jq99cwzg7qfsiq52gbva20x4dvf7s1gbcq9";
+    doc = "0lawmv8y51h8j6vji0dm0nls0qc6cxh7ilmw9r52x5lki7vsrxaj";
+    source = "1abwzg901d9j262ha4g92nzjdnpci5c179691ifjg4xkfn3hfp1s";
   };
   latex-amsmath-dev-75379 = {
     run = "1144vaip04q034p7lqbdg1bizjyba55pzhw0q41zmqa4bj6f629w";
@@ -9848,9 +9862,9 @@
     run = "1njnvwf2m1nhxzmsscy3d78m8w3jm2ij72bsmfzgw604pw7s4cqs";
     doc = "16zx2858ffblfs2p00h3vrnsf16q1718q05kbcjrrvygi3ncgzcy";
   };
-  latexmk-73224 = {
-    run = "0dkji96rcig99dcv5imd3gnnigwiafk2wpjsikv0fh4jvnk5bh7y";
-    doc = "16r30a06ngsm665hpmv8f6a48fwqd8x1k2kqldp4rzx1im25k55j";
+  latexmk-75540 = {
+    run = "0f72ri5ry7grfqhvz9cj4zjfb02ykcr8jncw3m00bipgxplfgqqi";
+    doc = "1z0z0yj76aybsxk97d1c8f2rj8avkirnalaiipbn24q0wr3hrmc4";
   };
   latexmp-55643 = {
     run = "03rgabck8mcxnbg1avl638nhxdk6smvyd21v2ns61hx3jn09cpv5";
@@ -10057,9 +10071,9 @@
     run = "181v0g43g18ciqqba3h8ii0knh7dnfjdwn7y8a82rx31asilgfnl";
     doc = "1lkgg1xwp5ngd10r7gyr5jngif1xpfb67p2r1f37jzlh7ni4fbmb";
   };
-  libertinus-otf-68333 = {
-    run = "1gxgz9lgiyw9n00ss64bb5zghzb5hzli6s8znkaq6fcgnvaf5ra5";
-    doc = "08xig7pz9322x5kz8l4dgqc74hsdzrhnxp8kz577gbkg8mi5rsf9";
+  libertinus-otf-75637 = {
+    run = "1kn5asfv3mrnnjfzss3c0h02q5pqkdl0gl5hqgfiv25qr8lia2r5";
+    doc = "0sjs3blsck4r7zdhjvly7rif7iw19inclr2l4rh0zbiprpv2flfr";
   };
   libertinus-type1-73445 = {
     run = "10a86ihcf69lxiypzpb8h9j9nx03fc590jjr8k6n9cwgnmg2cg8c";
@@ -10169,10 +10183,10 @@
     run = "1aq5sz202hipjbimm2n8krb78q54ybjyxbymmv1nxdpjxk0hixz7";
     doc = "08pbwqz6rqqmw814c54g124h6ni6bpb39gpd2ibp5gxn21agqa2y";
   };
-  linguistix-75352 = {
-    run = "112v6b4crlw59fik2rvshm8s8k0mcy93miclwn6504z0sv3v5bap";
-    doc = "10ny9rvpycfdgjxia1jk7wj3mvyl9r7waag6adcvpvgcnx6p2zn2";
-    source = "1sfbwmaflngv9vjl9mm04xhcrnvknhkp8acjhl0afc9f7s5ijk3q";
+  linguistix-75546 = {
+    run = "0zs6p95jqvj6x7g00v4iqc5lk20czg8y77nhpkbdxsbz0642kyh0";
+    doc = "138nw0arnb257qpfhsh608n221lngapkbrvi5kfaamgrbazr04gj";
+    source = "19piim9p6bqhf7rx46gdvr0p5xi7gb4ig480kgks9fabgxqkakyx";
   };
   linop-41304 = {
     run = "1dff205vbsayq2jfyk0vvbz5yks6gy2bm4ylwwk28wmi55fqjycp";
@@ -10253,6 +10267,11 @@
     doc = "0rhyz3162nzh43nrxwkynr45i4w5pqb5ip53x5j2k2a4cb4k1z86";
     source = "1hn89rf3xi66bfc3kzwbvllfzrxr62gx60ywbh8gkrw813n18lll";
   };
+  liturgy-cw-75384 = {
+    run = "023hi33kv799nwm9p8xc4kwzlf13qgc2qdjl26mq462slvi692yj";
+    doc = "13sb1w0inwjzzyjz388dilhgywp291967zyzslkv3lxi30vn9p0l";
+    source = "0pk26fbqz6f69ajgp0nvb4j0nlxmcgyh0blim46vpmmcfrziv5w9";
+  };
   lkproof-20021 = {
     run = "12bj60lfqlqvyk020lv1l6iinvqx4cvd6lfz4vhblfx3gs3xmcqf";
     doc = "05sppy6q0c2iangbzmxv5qxla8slc2k0fx62f6n2fg1ncgvfl7qh";
@@ -10366,9 +10385,9 @@
     run = "0hml4j8l5gdz1c2qfpsqdpha5dqjqx545am8x4vzs57ga7j2va4h";
     doc = "1jf63snh8bnyi1j16mjs14nyqr4bj4rjbwd3bs1xd30i54d5584s";
   };
-  lparse-65693 = {
-    run = "19zvsmv6p650qrblallq9krwajdabwrkhl45723226nvrszsw0r1";
-    doc = "19j769yldcx498ycy0q8vkgpmaj8zyn9inhix6cpsrg42fz3ijjx";
+  lparse-75547 = {
+    run = "0914ya33a3avmhxa6k9pvdihfhii32zdc2yhdcn4lzpiycs8winn";
+    doc = "0lbjnfvcg5zf42zw214bvv0l0mlr0kmlcl5xh46ajdvk2lrwdr88";
   };
   lpform-36918 = {
     run = "033w5cd8z7r02h4r2p8lha6z81qqvky69a7aiahjpd15smss4wjp";
@@ -10492,10 +10511,10 @@
     run = "1w5n9y7pqy5zmn6w9bx58nnawvhp5467d150qxnj3c92gh0qbj5i";
     doc = "157y7a7gpgm6dc7hawdhxr0v3ns5kibykhkg3wfb5r5fay47jj4n";
   };
-  lt3luabridge-73139 = {
-    run = "0g9z8rqd2yfgcx6rsa1bngrnd8v6snivlg4wqq2m1bl9zy4ap10s";
-    doc = "0xvqxymfxcqq2630091y81il1nl5akpingf48j0w139gc46rfn35";
-    source = "00r0fsl6p4my1nm4ag9nhb7xy9mbwsr8pn4wsh9vkj8423rc8fx9";
+  lt3luabridge-75607 = {
+    run = "1j64410m95s0lv9hv8035gi2xg8glq2q2ps6cd4377p2q4cf2xv8";
+    doc = "1zq8wax5xlnly3qrclz0rhnx7mqabszchnga3rsrfy4rpr1qdq6j";
+    source = "05pf8aibc9yl1ymk085x8g05gayk8v0wqhphqjv69a5ncy2pjsny";
   };
   lt3rawobjects-66619 = {
     run = "1k65hvwwqqw26mqm248fd23xk4bgm864bqnyc759faya84ib8n0q";
@@ -10676,9 +10695,9 @@
   luajittex-73848 = {
     doc = "0x2rc02wn2cvpw82g1ig7bvacxbclk78vsgskg84390sxwnhpx79";
   };
-  luakeys-72484 = {
-    run = "1465bggqqjp0qdz4ffhcx4xywm5bm3cwnkrk9q6i8dy0b9lx98j3";
-    doc = "08ii8izs96gy8x8r96irl85dcyfykpbzy75yd4h6klvxg75vbap5";
+  luakeys-75658 = {
+    run = "0nhfaf8li2xcr3cy8b0lbjmsr36v3iicj15xaj0qi0y0zr2rvhzh";
+    doc = "0iygbsg6yc3a4vafxjz8nakpvji4iqlfi0q63kc36zbi05yjadkr";
   };
   lualatex-doc-de-30474 = {
     doc = "0vnmgs475bzbqi14m9sm45cwjfsbvbk45wkb8m73j1bnk7wg7hh4";
@@ -10715,10 +10734,10 @@
     run = "09ldwjfa0dfhgqv2clyqzd8nzq596h9fz72b1jh7vqjwkn5774y7";
     doc = "0xnk2mcw24v6002v523m7amj6qc4w3h655l1ss4rpwvv6virp3kj";
   };
-  luamml-74512 = {
-    run = "1fks1zvy8p2sj52fypbvd7a9ywf20pcqfw3kfba71mdcl32n0krp";
-    doc = "1lwzky154nj9g47ci05hyb9f9d2v7837ykhfa641j5k1xdiqf2c3";
-    source = "0xidqw4fv7ljkiz7kyqv2ysk65548lqjdb88pywm100dzzm27pjm";
+  luamml-75619 = {
+    run = "1gxy75fqc2q72n9y43ydr7anc6inan4rprpnfi103a65s7m5n7gq";
+    doc = "0qwhgphkri81rgscr87rvrhw3yc7jbwfqagx3bvyn6ja9hw63znj";
+    source = "04zd597j2h3yvmcd89v4qyrlsdqgdm9n37ff20kchxi36jizqbvd";
   };
   luamodulartables-68893 = {
     run = "1f250s8836j4kgdzii56c0248j5sp64f5wbqkpd6p69wjz7pbrmx";
@@ -10779,8 +10798,8 @@
     run = "1grz2vhkcmpkg8gw0vd7860pyqpfakna8ah20a0xghn5dd3vjy8j";
     doc = "1kw033in9mqlbinvrgnxs1isw8q4b2pfsqqdxnm07ji5g99k9pxy";
   };
-  luatex-73850 = {
-    run = "1zw0z7dx2vz49smv29ksjydd3ci5s3vzjwcka91xbl2bq9lll4qd";
+  luatex-75423 = {
+    run = "0m1lv6in7wdq6rgq5s3952rx5nbgbxkr3mvzd0a9w017af9jv3la";
     doc = "1cs6zygjxny4gria2jp2n46hy2idmrxnsbfvg2f1z9n8y6cimwm1";
   };
   luatex85-41456 = {
@@ -10793,14 +10812,14 @@
     doc = "118azb2x20gyaj42r5w0749dx8rzhhri1nz3szy9vv64h0fig603";
     source = "0vsg8q5k8l66sy3d0bskr6cv1f95lnhap3b9yl754x7ynv272xcd";
   };
-  luatexja-75136 = {
-    run = "066v9s959734n96arsanqhjfxb1afb9313k19f5avi8v1dy1z4v0";
-    doc = "02b4qpiq2yvci0nzanrcgg6dkzvldnnaizznr63h31vmii22ywq6";
-    source = "023715als0xw4dn4rh91psvsgzhkica8ylj12zmzzs76nr11vjp9";
+  luatexja-75507 = {
+    run = "1cnc5iqfcbx2g7l3wbvsj0brk8rh4nlld0lanc0npqx62sn4ypni";
+    doc = "04lcwrfkiwwjz32n20ck1ajvybznrgwzm5fvn81psngyz89bif6y";
+    source = "0z9j0br8a5kmis62hrc96da5pz9swcnmvsa0h4n7iba8r9sq2cj6";
   };
-  luatexko-74349 = {
-    run = "1myaxz99f0k7sqjnmbfc5ajph1g7nz6zxsw0gmd24svrp4gzphs1";
-    doc = "1a13if75k55gv52zjrwqdf430prm94r6cvm8alw57x24idmfim0r";
+  luatexko-75508 = {
+    run = "06bwvmmldia9hn22ficgkb9vd3dj48bid34j7qlkdgsgincwki81";
+    doc = "0cbh1wg1lyb7y4k2qfdzcn60v655i0jdv5qjfbq9df4kg1nhvzrw";
   };
   luatextra-20747 = {
     run = "1dx2hc1md8csvb37lckxj4987zaldfd73c86y0ni8fzd4zg55s7z";
@@ -11043,10 +11062,10 @@
     run = "0xbb1d0zr263k7cazq9r3j6gg0c0n5444b18r4gvk684ckza16gn";
     doc = "0g3mbirvvvnn0xryk4gvngizbmnxzhyf67m43zzckr9rnhi7k6i5";
   };
-  markdown-75340 = {
-    run = "1gmrdjkadrv3l8n51af5c8qayrxnqhk3chg78ycr7arxa1xk6hbr";
-    doc = "0rq3xf3ci01xzrp13wyr7d57n2n4j4iv03csc2nn6xcbs78fbgav";
-    source = "16v240d4sspgi5s1bha9sc35fxafbp5gxy9rbg4b780b3n25ikvz";
+  markdown-75608 = {
+    run = "0pqsyhm3zcaac9511qw82rs10rlq2721hav7cpy4ky16nwir00jw";
+    doc = "0894yydc2qscxd6m24p4n6yx1c0hfv62rlajr8bx02jcp17glrrg";
+    source = "1xbpgbk03rv9370i9p5nh280w4i6vd4027bsjanblfzm9b2l63vs";
   };
   marvosym-29349 = {
     run = "14i2alqxpz0imgdlx03gyg2nn56wrhlc0rziyx93h4ya9nz6xzbl";
@@ -11091,7 +11110,7 @@
     run = "14qi0ida4x0diajh8ynwifg53n92s05gpd2dh1ardirm6nndw38c";
     doc = "15zzpi0hagi0cwh9sid4acllxd0j70ri4w9818gd58irsfiwwqv1";
   };
-  mathastext-72671 = {
+  mathastext-75447 = {
     run = "1bkdwyfmsv34m58rgncz45vkr7sdjq56bl3nwyn62ic02ym83sn0";
     doc = "15spad734n0c97bv77haxhah1i27abkfc0fvmwsypxv7xr1bjff7";
     source = "0rpv6azh1676qg2f415wpmli6x9v49qw9crh2aqi3s7dvgmnic85";
@@ -11129,10 +11148,10 @@
     doc = "01s81z5zk4dylmki6c95nzv8p38hmn10nqcx5g7hahr8kkg1yryc";
     source = "0xip7hpjppkihk0fh92wngnpnfnmsp0hla35f088f3cl5cghyack";
   };
-  mathfont-74846 = {
-    run = "1wxd7p67sqbr44rc3ry010q89nkwmhn04gwb2yx32hs6xzhl8gy6";
-    doc = "1944pd9pqg3ihmjbyvpws92hbbx40kcmpxf2q8pidwnnpxj133x0";
-    source = "0dglwjhg3j4d94wrjkj62yqxmiax362837nz4qa0vialmg1d89d5";
+  mathfont-75413 = {
+    run = "1iw33cq073lr319h40r5zzq1nfxhvkfabg2cwpjr6073nj7kd7nv";
+    doc = "1gqdx42sz9wqampgjcwxz4iabmapzxgs8jnvp0i390r25cxhx3pm";
+    source = "0q13dbkpxc07flxnmj37f99vzxl2bi6gn8jglpg67vzr1q5k5x1w";
   };
   mathgreeks-71248 = {
     run = "0407xgzx5wrc1iqw0wpxicyispbx8c33mlfp9clqxvhsdsia416z";
@@ -11211,9 +11230,9 @@
     run = "0ixgrxw0fzaqbkif05lvd3z6zlwhdlyhfb372b98ypyfp7f7v1mf";
     doc = "0wi7zjiw93hv74scwz4w4prmy00x6n3ncwfrxjyxn2p7i2hkws6x";
   };
-  mcf2graph-75368 = {
-    run = "1965zvcd7zv316v1im4jiy1gvc7p7qw5j1k077xzsr5a45swwak3";
-    doc = "1apv95aj82lzkzi1d0q3cla69ahcyw28zj52agh8xmv2qja1l7bg";
+  mcf2graph-75645 = {
+    run = "16pba2a2nbynvi6rn660a6chhkyd39ycmphwclq4l8cf5hrk8sp1";
+    doc = "1sw6c25ixwpngybmr3m7yhp1xjxnzya228h3rjh1v238d4c9q8lj";
   };
   mcite-18173 = {
     run = "18did9achsp32k7wq4q75a9q43jxdm8k40q41j242gndnkn8axw1";
@@ -11260,9 +11279,9 @@
     run = "1l8ncn14k3khzq4pvy0var7j7nr78vll42bfz1m3cxi5i144ygn9";
     doc = "1ws9j415nkj68ypgmvsc3384dqzjrfab0bb8khz2rqq98sv6129l";
   };
-  media9-72299 = {
-    run = "0lnjnc1xz32p0rkwliipczhs74pcs934d9k7m2i7d5m4167mzs8v";
-    doc = "1s9rdjd0qxqk6axmh2ybinx63sjln6pdha6bzb5k69rq6ql6gj48";
+  media9-75597 = {
+    run = "0r36n4x6jc1lla9zvgg7j3f98xqy1x8k8dy9hdmkjfa586i1z242";
+    doc = "126qcmgdnicpzps7pkdbs86mrl188vx92dzlvlvcz03q9ck5pxnp";
     source = "1h3p9v4p4kr35ixpwwv7g8fwgy3ky3haa2ypjlpzbci7jcb0ix5f";
   };
   medmath-74208 = {
@@ -11532,7 +11551,7 @@
     doc = "1vvxnbbjn325y9s5h7qp6v2z1xy6wwppwqv6iwdak7mf47gww2gf";
     source = "0jpyvjpaqz1x5avqy1dzf22qwss7ksbp917ncmgjdxhj82jhy2d7";
   };
-  milog-41610 = {
+  milog-75447 = {
     run = "0v5rxsa182n28dzd3l3y4qdsz6rinv3r6p94iy73r26j7jgsqd5d";
     doc = "04z8ya5gba7f5q86ch57zqbiz81s62hpdbn7b8jmkyy953g5l8vb";
   };
@@ -11885,9 +11904,9 @@
     doc = "0qrr8fdsklp4lzvsf9dm46qqgiil6ci01rjy28gdh2n6vd4c2b8y";
     source = "02nf1h102s65hylabmp4qk49009jvvs2m3i1smp57pj4sh5ryvsb";
   };
-  mptopdf-74241 = {
+  mptopdf-75495 = {
     run = "1l2182idlbzci9kjpii0zg3c7fpmzf02dz5kg2zcv529mjwwv91f";
-    doc = "02nw94qqlfx3i5n2cc06jv2bwx4z8qclj4lzhgcynldp03drsvzj";
+    doc = "0h1fjda52v6an8rhkcc7rj2ic8g9bpzwagzgczwkrqxdkfsacm1r";
   };
   mptrees-70887 = {
     run = "0x8k147fm7hsx5vhs1y8r6q78bdylh3248n5fhsa7lbah060ci4q";
@@ -11993,6 +12012,11 @@
     doc = "026d5yxli87f2svfyqmfzbhydwd4c929n2v11wk5prg4zc3vp08k";
     source = "1v4ql5jxlmpc6458qcqvbsrb9pf3dss60z3i3ylmyp6mx0kjmchr";
   };
+  multinotes-75610 = {
+    run = "0fa44igyvpv5fy9srx5l8pgkxa2qp97168cvqzkfzqlzk3gxgxfi";
+    doc = "0m08wnlvva969dd59sqj7wliicrp09x14qxala1ihiq8rkdp6ayp";
+    source = "1j90qrbqr25r94zibf2493r3jmx1bybpkblsf8qkx3124a04lwvm";
+  };
   multiobjective-15878 = {
     run = "072zpfc1achwj0b1dv8yskdcbg92a2imnmn9z492l7xxyz889n5x";
     doc = "161nkl1q2kc91is8y6h2j71hnbly6hv1fjfmlhb50xypjgrv1ibs";
@@ -12059,10 +12083,10 @@
     doc = "1z9d4bcylv4sk79hfzgy36bza0r9lkzw93mis2m6ypgdbsaa3n2a";
     source = "01dbma0p4lhygs64aym66j3vp3c0hpbci4x42mpr0yvjnglymbj6";
   };
-  mwcls-44352 = {
-    run = "13a1vldimwdjq9lna63gy6gcc9gnwirb2zrm8m4g170q9r2b01rw";
-    doc = "10nc7ai9brm36hqhf1czs1vvhp9nqvbk4h8r9l02jsdjbf4rrml3";
-    source = "1fdg5j1jrsdaavg20sai9ffrq4qyffkkpkij5czab5zkbmiz8kv9";
+  mwcls-75513 = {
+    run = "1hhjagzp247an36rqxrn0rbpzjkdf8bpyx40znx0lzg3ya0pq63f";
+    doc = "0pxiqcz2x8dnq2805n0qnhinxjcqzxk2414pip57n6ixjpkbglmf";
+    source = "01ww8k79c1j2w6hz2vwmzhw61kj4q4zrip6v16pr3swa37cima68";
   };
   mwe-64967 = {
     run = "1rk5530j3cnmf46i3gb6wc198ay99pwlbb80ynj33dypfiwsvhcb";
@@ -12228,9 +12252,9 @@
   newcommand-18704 = {
     doc = "1vlxm26393psl4kjfh533q03sb4klnfq84nld9ggs8l5x08dks58";
   };
-  newcomputermodern-74592 = {
-    run = "0w371rr89syl9cl4agi3pill52v53nfgyqz593dbsyxqh7pgrmd3";
-    doc = "1hb3zn2yixw0xj8vd2gbl69jpir4s6fabfw9qsvv5w1q9ps9ik3p";
+  newcomputermodern-75536 = {
+    run = "04nir7yih7pgr6z2xjbraqdgk84wnds8y26dasfgsdgkkhpc303g";
+    doc = "0knci3br109dh8c2mcgif36mdwh43p7lpyqdmrirhkpy104lya48";
   };
   newenviron-29331 = {
     run = "0vij59qibxvl81r367yxfl4mgp8fjzd99x3aq008hwh3g1d8ciaq";
@@ -12256,9 +12280,9 @@
     doc = "0jcx3lvc1ay9b2dmj9f1kd7kxmyql95dn4xw4syp45ivqsag3p0a";
     source = "0i7ilsx73lcifvzcffjp3n1swwv1af6l3qwn46mykxyv8c1ygjsr";
   };
-  newpx-73887 = {
-    run = "1473cng3a8rhra6rap31znmy3i9byixrbsab5svccc00z0vmkasj";
-    doc = "1p5dlv1rhmvssk1xinixc1wwm6icx78b5fqijds2k2s5ph8sxvvd";
+  newpx-75462 = {
+    run = "0bcpizwn9nsbvp23vk3ns097ywv7amgm8mzv8x9nf2r05qd42lvx";
+    doc = "1gra88hjs2rvbp42b2f5z1b516ihz63563bbjfm063l5wzpikn6i";
     source = "0larcp5lk303p8bryaihfdvzacbkzmx4kldira7k42sg31p5hlbj";
   };
   newsletr-15878 = {
@@ -12300,10 +12324,10 @@
   nextpage-15878 = {
     run = "1p9dvw7fqspkg6hk6rdmsb5k5m9mkj0kz5a47wg5dgfqgrqpixf8";
   };
-  nfssext-cfr-72454 = {
-    run = "1b4gwsirs2fpdny2943gzgj5nl9cjpff0y0anfwy940h96i9wyxz";
-    doc = "1km4d08z3q0dy8c8drz8anzp6aiz8w9yd63z3mn85zipfay9n8r3";
-    source = "1mcppzgn04w7xhd7fx0sn7kifx3qixm9b4ww70lx4y4fmbxfdl8i";
+  nfssext-cfr-75596 = {
+    run = "03fkji0axbys5fhrsyix6hbwwwb3yqvsc4ap67jsqn7swk8m9n6s";
+    doc = "13mz114csb0pnhr2aa7k1vl6r14xw8v6cpc5fq2kj6bg3ijyvcmx";
+    source = "0bz3jkxacms40zg8iy6wwkr08f5bk31y0qmvq82w8y664w3a8ww4";
   };
   nicefilelist-74999 = {
     run = "0hll2mqas23za35fzqqxi6p6rziqzhjkqrc6gd263hpy4x9j7k6z";
@@ -12319,10 +12343,10 @@
     run = "153vw1af4p2zxp2r4l3f2pkw6r19mzyf9c80w2p3zd5vb3xi6wan";
     doc = "08dgjdcm294hlpfdnfyjchvyhgwx5kfjp968p7rdi00a7jjnfk6r";
   };
-  nicematrix-75044 = {
-    run = "0vbqshjpzxlanyfapxxiacma4c7jwp304gd0n1z9xzsgarkfnr48";
-    doc = "1s0cb5yl0rrdss5cspr2vf48kmc7x3icmq7b16jjkrqywajgazcy";
-    source = "0zyim2lsi5azscgzs81zaf65wc03q1vlmmj6amj2gvr4rrzggilm";
+  nicematrix-75573 = {
+    run = "1ys0wlqy626f4yg8rqi8cz73ypbjbpnb30a444znp3b7c5wgn7g2";
+    doc = "0dv2npxsz8m669f0xf7sfag7w5dgq93jlbb0z5wfig5zph7fq162";
+    source = "1cknakfkqmfcc8z09rg5a92gc973yydlvvx96b7swfxncx0cjm1x";
   };
   nicetext-38914 = {
     run = "0aqfg8phvhlgvyy71flqsaqwmmc6lsl9vsxpxd61v69hp2qhvggh";
@@ -12411,10 +12435,10 @@
     run = "12wzhmq7x89dwx8i3sa2i2766rgxrcyj27p0snxwnvz4gls328ik";
     doc = "1plakn6xhh361zhfq4plfli06qwdafn9ijhmz879hzflp0lm7r5f";
   };
-  nodetree-72318 = {
-    run = "0j49s6jzvhq35axmlba26xasxb7rlczrv187977wqjqa6w4v78vz";
-    doc = "1y82gabydc7mv2fx087rybljjisn75n48ph27sa70fm6db75w5rz";
-    source = "1b2wqwd7hrzjx3l0jfalfl9pf165hr41szbl7qnfjvgdmiw6z3xi";
+  nodetree-75447 = {
+    run = "0rgjmwwvhkags4a9ywnfxfha4c8i9jymqs7sah0mqmba303llb3z";
+    doc = "191hv0pxm5sh2gm650p4smmpc802km9db7k03hism38w8x9y2vqq";
+    source = "0cadz26rxzqvnqr2pap7m0vy7jmmqjmwpmjq1p288cfz0bi4pw8s";
   };
   noindentafter-59195 = {
     run = "1gp4zyqwq07f85qp703iwsa0351yp49zyjrzrhfidw456whhl3a7";
@@ -12966,10 +12990,10 @@
     doc = "09s7r6dzv95689ysdw442gyqsd2jpdyr8hkrigmn9c4sx32alq5n";
     source = "177j2s6chsdhhw63q9g6ryc06vn6rsi29n4prrn2w14fgr3wnhcc";
   };
-  pageslts-73400 = {
-    run = "19fah1iz13mkr71vzzr9qy8w20j44v71h0asxsxlhjdwkl9kvi07";
-    doc = "187py3k96z4q1z7dly8yq0l039kz8ygi22k8drmz62a9ll2l74q5";
-    source = "0hgf20awdzfw8c7bgann9p3hk917pnyqdcd3badlpa40bn629k1q";
+  pageslts-75401 = {
+    run = "1z8pa0wnmzis6a3dpfn25wb91sx72089cmnhg3hj229fhfscrbzc";
+    doc = "183a26szbg47ypjm9dx8vadf8r4qymbdxrabhi6ymlv768514y1r";
+    source = "0fc5z7gp3whi8fl0rxvpqq9ya3rwwg3yx5lybm19fzmz5by0w7cz";
   };
   palatino-61719 = {
     run = "12jc0av7v99857jigmva47qaxyllhpzsnqis10n0qya2kz44xf22";
@@ -13196,7 +13220,7 @@
     run = "09rqw5csr4c63w5z5c019rm8h4plqzwy0icxbzgap048a7x02kqh";
     doc = "1nslm2frwxqcrm3spr601p2r6ga2b91d7v1v0rbi7h06h14mvxa6";
   };
-  pdfcomment-49047 = {
+  pdfcomment-75447 = {
     run = "13cknk58kksg605m2jjkvmkfm47sdk56irj8xa3p0alx8c4cn67m";
     doc = "011l19b3lhc8zn3dn071gnlg2300174xaqkdn83r631zz45yriv7";
   };
@@ -13226,15 +13250,15 @@
     run = "0hicwwhgaq9dja4fj3a4s0lfx4iy2bar26bpi6zf4vdxpy0wax1r";
     doc = "1gyyskfy9xgm1r66wm9h0klmc9n4ji3wrpdxsk1q3mpz8ykrkflr";
   };
-  pdflscape-64851 = {
-    run = "07bmajz9ggwkq7pz49qipy3nmaqd6ypwhpxilsj9qw4bk5asxclw";
-    doc = "0s7bv2v7hcs90fvgk12ff3q89nhxp0v8zjv38wc5inhvhk77jvbd";
-    source = "1cx870l68mch1hg0va4g3vdjw4d508bw1kw9f3x9b4wfi7dqfwrh";
+  pdflscape-75593 = {
+    run = "0pahx9s0711ay1b5ry8l0jxyb04zai6f3i24d0yx3llfxzsqkgcw";
+    doc = "137mwic8bms7s2k1mbl974k3xws2q21z6adllb1ks4a7jm3c5kdh";
+    source = "1ffqabflvm9vqpnn50n8w4yg08xzrdllx5qjq7hk2g25hp8lh510";
   };
-  pdfmanagement-testphase-75222 = {
-    run = "1sm45d6r27d3aczsl7fl8p112chavaqyxiazrvdms3jlv1kmnnc6";
-    doc = "17kng8dpgvm45bjvijfd3zvw4cjd3djaa38rim2bidr8pd2in950";
-    source = "0dik7inkm7gn10hnjbsd19c2ccilf7bw8vnzf6yqs2jr04cmwqk2";
+  pdfmanagement-testphase-75642 = {
+    run = "0656z2wp0g0fxr8g0cgff3x41ij22204ni4ryqb8pg3q2h4jsyyy";
+    doc = "0mz56bilx5bmbhd0cl1c2mpr86hzw9rq82m5znfg089dh2bqszvd";
+    source = "0b4nvn7fsmv3pkvv90x1p80v93s3lvdzrm74d7ilhw2qzy6dmb82";
   };
   pdfmarginpar-23492 = {
     run = "0mhf21dcz4ndhbh1g0h3kcqza4ni6iigrkif0iryyzg1zcx60d19";
@@ -13423,9 +13447,9 @@
     run = "1y1c70a9v9zy8i58j19g5c8nc7f00zcdrdjmdcbm19r8vi2r09fr";
     doc = "1r1rgd313fijmjqy468j25d55p76vxmcrgkp968riknych16y1pl";
   };
-  pgf-spectra-71883 = {
-    run = "0x7ry9i2gagd1pbwx05qjp3k8xp9hj29225xfq9pq4rrvy184hbm";
-    doc = "1c9w46b6c7qm17f9s3mp7j9lfds2y6jmryzbfrkms2cq5242hrab";
+  pgf-spectra-75535 = {
+    run = "0bxibfbmniahlnnj21n9b2vscdclyl1i8yb1r0xfiqpspmrvlih9";
+    doc = "0cv8wh6hlj8rnqw6q46z34wp9xkfwknqsr50l1f31939i2vcp510";
   };
   pgf-umlcd-63386 = {
     run = "1qsnmhb0jdn5qnq81zx7gr1a1l93a3f2z12lfz9i2c0cqbjnpxl5";
@@ -13615,9 +13639,9 @@
   pictexsum-24965 = {
     doc = "00yd0945qiss5jizkxncg8a9bdsld7mkhaipi92bbn1ghqicsw5a";
   };
-  pictochrono-73069 = {
-    run = "136apjhvd031j0a1jaxwkdm6lhg4vi173wgcdkd61phahc4xzss1";
-    doc = "0sybhyczmjjhi47fxqz88y98qq7w8nibxij6ai6k3wzkhg9iy9hp";
+  pictochrono-75622 = {
+    run = "1dayddzbiicj3qcccn3lxn0fnsxbyccqss139xrx7hsqws702kbb";
+    doc = "12hjwklzfpi8c0dl9k8v0y532nkx0nd19qg8w628xir9s20zirmc";
   };
   picture-54867 = {
     run = "1i2775x39n5vxspy555rwn86384yyapl70kcfir96prp1846rfjd";
@@ -13648,10 +13672,10 @@
     run = "1g91l1z71481hlwz8vmdac0g4vm5d6940gy1ly44qny626k9j079";
     doc = "070qn9b6bq4szqa9wqfmb3qbfxcgif79dzbb3qqhvs7fh9bivqdv";
   };
-  piton-75207 = {
-    run = "1pcsiwh60qa4b6a8s6ibg9wchyail8jjrfcvrngd9j3zpxqw5s2r";
-    doc = "06hkmw3ad3l1s0am4x9vpdpj3bdmnyz3lyjinrhkn2gpgs2h0xib";
-    source = "1a558s5szidb39cbfdbm5b569ldw466p1xapzxck16mhz104qnpl";
+  piton-75626 = {
+    run = "0r98jyd33l5yzn4x5vs6gbj20x6xh8qspjcyzl3iiji42hnnlj08";
+    doc = "05nzjyy9gbraflwa7wibvkzd61y42paq0pigj38cfavcpj6qxg0l";
+    source = "0jjm4nngsdc00n9r4zhj4c8gvndkj9f7m948rx4x463j973fh96l";
   };
   pittetd-15878 = {
     run = "1s8865g4fv04ha7vls9frkkmx8dyn0l7z1rqvh3dkyy7fdgq4vff";
@@ -13810,9 +13834,9 @@
     run = "0mrvf2r4bv4qa9pzv90ardy5ncq2kgy3y89pgr1acsm5cspgryr5";
     doc = "1pizlqyb0n20apwb6rvh6yfncyxnh6vfhnvc10il9j4894rii6mw";
   };
-  pmhanguljamo-73884 = {
-    run = "0scgpvaciq2419qh27jci6aclcb49718lkpv9a9wxkm130rdm81y";
-    doc = "02chm350d64i0xx7d48dwz6igw285qbbnfcfvc8gjl2jbqsrwagd";
+  pmhanguljamo-75644 = {
+    run = "0ph0p4mgz04d4sbiprpnss4dswav00brnmzpyb2gsbqr0gpqyz5j";
+    doc = "1gl20i359v3pqixxyr42mzm6rg2i0ikw5m023raybss2n472zd6d";
   };
   pmx-75301 = {
     run = "0brg4xinn6sg8c9jvh3cvznqhlg0l8hfqv5whsh3yaajc5pn40rc";
@@ -13857,9 +13881,9 @@
     run = "018iqwz4apkj8pwc3ws7k00zldnz4k02h1hv0ry9d83z34xswfsn";
     doc = "1kx83mgwkxd0sv2xjzvn6wdsbdng6skw71z2xc3xk16lk356q8hc";
   };
-  polyglossia-75194 = {
-    run = "163lpx9gfc77w659bx4y61wncymzvpy0ffavxm3v1dyf5yrpdgga";
-    doc = "0bdaxbcs6vhx1ai20l3k3nfrl1mnykykbkx734jnm026b1b88gxm";
+  polyglossia-75651 = {
+    run = "14sadwp8vfzc1rny6m5p37640nw0794d2ahl5gq8hgqar3ljsw4a";
+    doc = "1xf6zmh6shh8fcm1klvz5lnmwdy8kvfb5qqmfzdxbb00jh1y22dv";
   };
   polyhedra-68770 = {
     run = "034zv3j4ga0xqkqn504fdwrcbzjh63v8zzfchjwcsbb2qn1x2rix";
@@ -14027,17 +14051,17 @@
     doc = "1pzba2ymna70gflrnw6hs35dgkv17qfjs8gh4g6van44wjykhfvg";
     source = "1fnqp2sx0wmyd9130j5zbqw2dk1nkajp4qs46qm47b90wga8pkkj";
   };
-  profcollege-75361 = {
-    run = "0r6h3xwsk0dxkairwgr9wkgvbifiigdp36g7lxrkgk20abp8m6ws";
-    doc = "0v2p505ngs4hi8hvvgbycbygcsnlsq7mhypjnzqa6br80i4lbgrf";
+  profcollege-75490 = {
+    run = "01ca98prinmq31bp9krc2pd7ik4yp1ddk20ihh5yimi8yi47h931";
+    doc = "0gzk0jg7shlrbw24p300477pxihrjq74arr8pgr0dra81517rd96";
   };
   proflabo-63147 = {
     run = "0rj7x6s9afn5yid3pqd2vz9qn21z6n6m5cahq92ygn1ix5xbw3dg";
     doc = "0z56g41bw3lwi32z0imja6a4nls406ck3ic4pibyi5ajcb8317w4";
   };
-  proflycee-75317 = {
-    run = "0zmdgpad073pdyjbmn1ig1gyvr0bm8mfqcyrhaq28z4xma9ar16w";
-    doc = "0wy656i5v2zd6j0xlc8ikg6zyandnjvfx4qi3j6w0n3sbjqyjg97";
+  proflycee-75638 = {
+    run = "0z5x6gs7lxn36fj28fn8avwbfc5jsm2j6jm2d3rcf9r7x196s9d2";
+    doc = "0r94r3444siwfmg9bxlw6598ky4c0xgk7gbkx2x1a9650vs409hf";
   };
   profmaquette-75354 = {
     run = "0lpss1sy14jnnnvbap4yp1dl747rilp4qzmdpsvzv5fmw9ja88i4";
@@ -14068,10 +14092,10 @@
     run = "0n8kjjwyx2dsvsjdlphnq8fg4390dqy9fsb4h771s0fbz1py5vsl";
     doc = "1j8p0b8gmqs3n5kspli9ycys08ha77i2n65zhsfxji16jv1702dz";
   };
-  proof-at-the-end-69602 = {
-    run = "0nxba2ck41yhjl5cfjhjj34l5srkh1y47h0byx61wqzphdr2y9zg";
-    doc = "0k1zfg59sdknh6az19821n5qvpcxvlr1wr4qz0wrghah8h6zjggg";
-    source = "0y5r6vzzvi7my8qs90kg8pvb267z6ly3nf4ski14yxa2fgr6ab1l";
+  proof-at-the-end-75479 = {
+    run = "03fjv22y8i7fy8w43lch0p7a42rfdbmcw64n7fv6kp734xqdp3yx";
+    doc = "1b3sfib4q842q1al0nhf3ijhhs4axnqi242sgyd7bf4h4ngiyl0c";
+    source = "0jada318zsdq0pf16cbxcmszd3pnbg7an1hki8wdfqc0hq2xa5jc";
   };
   proofread-61719 = {
     run = "0gnn7zkzrszglcqcwz8c4i13apildg7s93rkp1z3h5m2gr9w9v42";
@@ -14587,9 +14611,9 @@
     run = "1g8pmd13f73v8bsrcpf4a6hh00pww6isz00gj8cxnj0xnd4p9xwf";
     doc = "0vwxrcm29w8fiw4mmr5jcxrlc122k4s1wg1sqvmzqypwpvyls59c";
   };
-  pstricks-72868 = {
-    run = "00jp87cg6mijrphaig058sxqj4xwkc8g3mla8zczk0pd3vcrq43j";
-    doc = "0jlm3ammxign4slah7hqw2h3afi7sqcb97mn0p6blj6c62x6061b";
+  pstricks-75486 = {
+    run = "1ks04qfghhjg9wmxpl13in1mpd9r2wmc5bp8l6gpbs6srmxczcvd";
+    doc = "1vrir556i9cy9ja3xkhhzfgx8dp1n3m1r0jyzmwl48b7yzcz65hq";
   };
   pstricks-add-66887 = {
     run = "1h1y2r0y3vypygcczkqi8xpxc0mdcgqm1xfscspqw9ifndx0rwrm";
@@ -14736,9 +14760,9 @@
     run = "171ahvh5ii2gimcx0a2g0dn7s87a58yff7g2dwbw5hi8vyqksfi5";
     doc = "14sxmfsk3lrzcv0k8rkrq7d5dirxmy58i3km6bkahigk5iryq38p";
   };
-  pynotebook-73069 = {
-    run = "047gvfm3z7bn20qr2f50ppi1k0wchhcmlri9z4hihzanrs8rc6pm";
-    doc = "07vnzf06sc3kjrqrjla4x9i9d5hsy5is4k52k690msq29xl98dpi";
+  pynotebook-75593 = {
+    run = "1hacdsnrxva0jfpdxq7is5a9bw74sj7fr2sawnph49papfihagc4";
+    doc = "1nia878wgzv5pvzjg9rcnj74hnjl0by78z48jwknw899yyls1wm9";
   };
   python-60162 = {
     run = "0brs0hydf9vqwlvxipfrfxqjblazgb8ziy4brp2bi16bnsz59ykm";
@@ -14820,10 +14844,18 @@
     run = "0g7zjkgfw814wn1ddsw2yxvcv5y8ca66cz13hmfa61p4kd8y0x2q";
     doc = "1rla8zwpmvf5wwd6bp74dimm49aa6m8xw6ix0ahcnvx03vs1yibi";
   };
+  quantum-chemistry-bonn-75406 = {
+    run = "0xjs3s8pcl512h0pqrq8f5kkq6n171zh4nka5y7ggmmj46qwhrsl";
+    doc = "1jn8c82vdsw6n6n6xsx4z8z0xfgqkm1p5jm98adzfqg77g8c5s4p";
+  };
   quantumarticle-65242 = {
     run = "01w948cabqlnwyv0n1wzs97hhfknspx2596w79ipjy1aka4w6304";
     doc = "1k2xwacvm6sks0qj1psskcfm002haa734fqysr4cggckwhf6n7wk";
   };
+  quantumcubemodel-75387 = {
+    run = "1kyjd0ddqck15fv55c7lj7l8d767vxrmmfhi9fadsjwxldax83bw";
+    doc = "04lbpzj43b7cxmbfrnsl2zswfl7gzdh5c9vjm9sddlgy87r9snhw";
+  };
   quattrocento-64372 = {
     run = "1jn29sl616p97vf81krg8g94zqsgvw40p1mh664i3sfkglxlag2v";
     doc = "1v63bbn4yd799cy55w7j6isl53ngzngq9jlzi63nd5bmk4lqcq3m";
@@ -14836,9 +14868,9 @@
     run = "16qy6rxxkdkkli1knibhbm28jg80l0qjsn9lsb36b7z5xwxj9f21";
     doc = "0ic0lkhj3rdpwfsrysm5qidw0gby11kmfnzbh5k2fpkfarwfhxxb";
   };
-  quiver-67779 = {
-    run = "1nakig6vyj6fmzpxr7xv79wx75f2dq42k5q80fg90krxm65bmbn0";
-    doc = "1jbxdisyxla5s8qkn19ayj0iyqdym7n6xlspr0vjmbz0nmh0nxd7";
+  quiver-75606 = {
+    run = "06hfvh2rsv9z3zk1zgxj47yjbn0wpd4z97jaf9j80vvqhg2zg1yr";
+    doc = "0vxbaghlnyllifg5430na9bqa99xx851a6rzz29a00rbgsps45k8";
   };
   quiz2socrative-52276 = {
     run = "1s6g0svlkg503r5mqn3iw90qyw5lwpv7dj92yck7ymziv9p59qkz";
@@ -15039,9 +15071,9 @@
     run = "0pj6xvdd30b4y1fa01vmhczinw48d6psfd8iy0rpzpaq89rbjrvq";
     doc = "0sylgv7viy4qgl0krhsf8q1gkxiz91wpn0l5jyq5y1zg92x8jk1b";
   };
-  refcheck-29128 = {
-    run = "0v82jjddvis01n2ngw7yngv4kh2impw77s1yq360sxqjym2m34ng";
-    doc = "0ckmd4wnjl0zbyqr5q18whb927sjbz1xgdg1hg5w4ih0g36sra63";
+  refcheck-75629 = {
+    run = "0cw0ycdc7h616qspnlkqps86xlgwa29cvyvib84mv6ir20rhdyvp";
+    doc = "178q47rlyir828qc3p4qnlsg5gjaxmwgnqs4y9bva4b9zb1glz8y";
   };
   refcount-53164 = {
     run = "1r4lv6yhybqb8wkqyaysimb79kbdgvv393kn7dkjqr46b5w4fzcf";
@@ -15127,10 +15159,10 @@
     doc = "09v827yg0h6h9y08yq1gvf059hxv6m0ii5v27gxm2sg9fzg7037k";
     source = "13w84rfl9x24njqr0jrrfq2080i7djacrimsrfq2ybx812gmcy69";
   };
-  rerunfilecheck-63869 = {
-    run = "0i06ypv9hgdgmsv2idx8bfpi9xfrl1m17ly6cg8a1x0v6ns50fwr";
-    doc = "16ryk4k490pxdli58j36bgrbmfi4gfc5jm8y0pnv9fcj07da7wpy";
-    source = "17m0dig8vddgga28j5raavq8aysy3kdgzapyrciajj0j90q14sss";
+  rerunfilecheck-75559 = {
+    run = "0gbbbvkzffbb6jnd28pp4f9rvakqdvc4zrg2pdr8idrfk5c7l2mb";
+    doc = "024g8q7c4f8adr5dv11fdlm17acvshi81vvfricbbfbflqglsyph";
+    source = "0hvz2gxh1cxmik34cv3ip9i0ynbbhnlvlg57rsy89s3wgwk6138a";
   };
   rescansync-63856 = {
     run = "1qdcw7zi965khz3n3xrwg9x84hi58iv8sg9b3dwn36cjdrxvvx83";
@@ -15145,10 +15177,10 @@
     run = "0nw9g8bn4i57ws9xk954dw5qwzcc48mz4dbwk71vzc00i6r3gxwn";
     doc = "1iv3jqyg74nlsm5ahk780bidrdkg8jbvmfmzgd7yxw5fy5qifxa6";
   };
-  resphilosophica-75163 = {
-    run = "0668yxjrsjlay9ykqy5awpnd7qphg9qn9k7r8089fsnnz7vk6wx5";
-    doc = "0ndw96acvqj01f7n8lq1wq4m2c6l0bd5jv3245x1g61jy048gyv9";
-    source = "05kpbg4ljw6gzm4zc0c3ndcrr1rwdv7iarv5fqj7sfl0h67lx9xb";
+  resphilosophica-75654 = {
+    run = "0q2i6c9l93nxvsygvb390dlics4ya1wkyd2qd0yvyv7vfj3337xj";
+    doc = "1rywlnaznxn2zil7rsskl31j262v2a5gmp6dskqk6xv0bmyy5kgn";
+    source = "12yz7aay33z9ri8jayp8y38pbx6q30zkz7q5sm2i7xhb7vrsz65s";
   };
   responsive-71800 = {
     run = "1d3n31jdxh4ndfrzcmxz8sx6pm109liik42k9k5jm7axc0brl31c";
@@ -15319,9 +15351,9 @@
     doc = "0sg1ck97k8pbg2fjf99mhpvd251plphr5pk1dywmjniy9vmhv1ih";
     source = "02kk3h77drvkqanc04bjlfzg0scprcs78z3m2zf8gs6q8w95k7pv";
   };
-  rpgicons-73609 = {
-    run = "064y5ksaz7d0rxddm50hpn687v95wl9y0gw7xa022v0adisnydqn";
-    doc = "03jn5hacnl5hmppncz9gf7hp6m4ijwdry99bxaw6xags3zzzspav";
+  rpgicons-75659 = {
+    run = "1cdb9wlmsqwvl7fp86i03kgp0pliljrgwc69y9gzvicjn6izf6r9";
+    doc = "0kn7xwlmmwhn9j5c1nk2rbcy4lg63d45d96zwxbn7gybl61b9i5r";
   };
   rrgtrees-27322 = {
     run = "0jihs23929pzbgpgnb2v9i16fcil9kxkggdv1dvg6xq9f2fh21md";
@@ -15553,9 +15585,9 @@
     run = "0f2qrrk2xp6g1rb4r45vdvs0gc21hcqnd2cvc15hzv5ij6fxyyb5";
     doc = "15z08p5m3ygl9q8y2pq7r33d5x6hdhndpazplyjwj5qsdc1l9b7w";
   };
-  schulmathematik-74961 = {
-    run = "1f3yscabnpqzyhcvd2c2vi2gvblpxygvi57aqiyfvi19alp4yi7k";
-    doc = "16dalf15hh5d54mbavxw7b7m8njfwhm1bmba5mgrrl88jhaz3r2j";
+  schulmathematik-75635 = {
+    run = "0h4yfp14479lqkl5413aybvk576j83r21qsgs9b37sbpqw7fg4h3";
+    doc = "0saqv2s3lgnc4p2r0z0k8l1q8lnnpdaqkpnrihv3zkjshkyddg0l";
   };
   schulschriften-59388 = {
     run = "08dsnba3p8nz3hnzh1sd5cd09ngg73vl8yq1h5l8qcnynwwbrcdc";
@@ -15909,6 +15941,10 @@
     doc = "13nlpmb1asrx8vi08kb6kcqg6szhnzb6667crj9xchbk3zm9iyil";
     source = "0a3hl98rl5qadx1mqqla9hw6i1s3324i4la2kwdazhxhvi6nxm0q";
   };
+  show-pdf-tags-75482 = {
+    run = "0b32mkqmxy7c7cr2hkjpp3hbpjx4snifc28xbcflva1h7jn6k5hz";
+    doc = "0rpwgsp330i1zsg7wyx8xr7pdvmdrvs6w5rja732zavcgsw3nbqm";
+  };
   show2e-15878 = {
     run = "0mhpxhvgfnzwwzd9ahyzdhqxzqz9sj6vldrnbjy4n0r4fv6c67pi";
     doc = "0zfir9yzh3mgpkldcak7hzal0mwls90h1m5vxiax6h2izfkrixfm";
@@ -16014,17 +16050,17 @@
     doc = "02x3nwmxdk9spx5crlaw1xdqlwah04m88zrrw4wdg0qjnhvv4mvr";
     source = "05ikxmvflqz5m3qallwgyncda49dzq4fibllgc1j77pdh99cy3vq";
   };
-  simpleicons-75301 = {
-    run = "1009gcpj0ipbrlz680hnv3z9nlnxgvji19hdy6sihrq3j7xs97ij";
-    doc = "0db2i5c43rbxh7k8q3n15jaa29gpmahk28g1ds5pkhs7b0yxfxg7";
+  simpleicons-75630 = {
+    run = "1dc270jsg8yg9h8grlnj9cw2rwrn8n89hb6l385w8rg29zc6fccf";
+    doc = "1iafc61ari5mgqdxqzb2fcza1vr6i1iqazmq86myd5ibvh5l4mlk";
   };
   simpleinvoice-45673 = {
     run = "1mdc6aij1id1jxlbkwfdvdv87yh55v5qyazfciffpbf91qm87z0s";
     doc = "0lvk87l3xafl4s303rhmksfajnw77qd90yvzhdk126dp1prh7i6p";
   };
-  simplekv-75371 = {
-    run = "18wj14jfy7n24qrgd4fyccwsc049f0p6kkbjwy702cmcipdwblph";
-    doc = "0sdmyfwrzawkvbfvp4d0y7350x8gr9y6bj645l06qlvykyy7wr4v";
+  simplekv-75515 = {
+    run = "0lx6hms937ybjvia0cly8lg62y1jpxsnmfm9rv1d0kml8yv40p3r";
+    doc = "1r3mrmmak86cyv4xhf079abacd1r9bkz5bcag0r5vnwa08rsp7v7";
   };
   simplenodes-62888 = {
     run = "0rdmcmj583i81349m2hwdf0wl4glsfkg5vkmhlvzndh0n55ivj3a";
@@ -16286,7 +16322,7 @@
     run = "1a0a4mwf14f4076gwiqhgdq436l5fxw588rigif0mcpnmmmlkxwz";
     doc = "0b6cgkwb4v4v78nvwg2n1zgc3ww9fnkh43s4qb3g3pdjc399dj3s";
   };
-  spie-75301 = {
+  spie-75447 = {
     run = "11s8phbfna7wwx1gji1mpl93arvxlgfpxif4c46xia5spn4i44ji";
     doc = "05myxi72wcagb55fk8p8461vag4yl79ilyhfri8il4i72419ip22";
   };
@@ -16551,17 +16587,17 @@
     run = "1l28ljkgzxirg31ai7gb3m71kcdzn3gif8w9ssiawaifrz15wi50";
     doc = "1rnmrjpmzzidykm3al7sqb2q7m435lpjppv7xyl9a8zlkjgvwnlc";
   };
-  struktex-47931 = {
-    run = "0qkfh53rhy29zapn4zr6n14nmximfyv8rbgxm16qq3l6mid5jnyc";
-    doc = "1nbbqh3g42qvrk478q2v6snl1lbmfjnb07jhx6z53yk87pna8gmb";
-    source = "0j3bprncnkp7iar2dh46bqr3v9zdvkk9c2w9kgj523bcyzw48zyx";
+  struktex-75565 = {
+    run = "0vwba678k9d0icjd88z179jbni16ggwnjz6dr42j9x9kcmcqqsf7";
+    doc = "191661pf9znl9yw70vd5pnycb9bz45h9f9gl2szlap6a2f56rr6g";
+    source = "0mx9cy3pav9a9hqgqdcb1gsvykvhs9plvgivqg98kg8znmd4nzwa";
   };
-  sttools-74941 = {
-    run = "10yjcjwicw27hgisfnyva8f9vi6y2db4429fl2k3xj6ydwq0lw39";
-    doc = "1ls7q85cqcb2ld6xrip9llzrvdjym2y358i12pxapimxnvc0mjkg";
-    source = "1p57vcn8czavvgm10vc7crfvqdjlgdd5n1z6q4f6bhh9946fmdr0";
+  sttools-75613 = {
+    run = "110bhqaz0xlrclir7gzahjhg1sb2d92v3ryqwbdvq99bak91b04b";
+    doc = "0w2g94l6i1q1g216ibkspqnm62ca5zdy65jbzlc78l4xh6my8q0m";
+    source = "0dq1342cp7ipmiq8kfmidwkyssfprnnjhkwk3ys4mfyfn05mlrsd";
   };
-  stubs-70341 = {
+  stubs-75437 = {
     run = "1p454rfdp2v4zq3vx1716x2w1cr1a6dkcwnj2hx7w2jn8118vqkb";
     doc = "03la45gxcy1l1qik7kgcb518n3yvzwgdi5x3ffzfpj4yp2rq994a";
   };
@@ -16797,9 +16833,14 @@
     doc = "0rnghg1459nlliwbcy8r60rc9si3ya35c7sl5zqh67sfwla2ixps";
     source = "022b2sn42mfdnska1cvqjsafakah9a908rvyw0d326d7lxx8wrx3";
   };
-  systeme-75349 = {
-    run = "16i7imfffg2bh1jghs25vsq3w422sgkacxp76jkf2432f0m099s8";
-    doc = "1gwi8v3238srfdcdg2pm55qawd7218vyxx9w1mrm7kfrscym4kah";
+  systeme-75527 = {
+    run = "0xpbx5nlbsn3bsgk6j9274hchibc8pls9l96d83hjl1id876xbfn";
+    doc = "0fgcn3rc06dwd9swshnmc45lcf341g7m6xkc43z32abhrfd7prg1";
+  };
+  sysuthesis-75666 = {
+    run = "0rkvxl9ksrbqkj3kdlw5bmw4zf5ynk3bmhp182wwafqnmfasmzmv";
+    doc = "192d9kbjd0kwlnx1zmvxz5ap68vg8wd3m31na96x1dh69kl41z9b";
+    source = "1yss3sa36rp9bihn38rg8f98ifhrk6iww6jysj481clg0m06v95j";
   };
   t-angles-71991 = {
     run = "1p1h0gz1k4lr7rmadhdgb7l3gp55w12m3p88hy9d4d0ryzld299q";
@@ -16918,10 +16959,10 @@
     run = "08qjcwyjs90sg8agmpmm3122h20898hy6dwkm0lk3dba1j3w5drj";
     doc = "1dkn4gq6zxfqw9h64h7ggkbyrk9vzyax8gmnk9qk8dccdvf5n2sv";
   };
-  tagpdf-75244 = {
-    run = "1yr1arczcdwvd8najgkz7j0ng9gn80ap5h4gr0dhbi2dilnvza3m";
-    doc = "1fr5w6hyqj7z1gxrmmwfiwgi6z0innz15c8zyadp7vixsprdp50n";
-    source = "1hpj38vj6cjm0s382rpbd1qgsh7zq2dawrmb2br4gr106xsrbwvd";
+  tagpdf-75634 = {
+    run = "04rxrwaxv9c0sq9q91abg4yxwpf6z9mmi434gml4irb0fd32d549";
+    doc = "02nszwvi6lk97qgq01yws3jzx63s3xirz8hwk94bg8n3ys645c8g";
+    source = "1z09k2k25dxhdg9x6nsl2rnyiyfm1v0avlnwanfimgmf72vn1xzd";
   };
   talk-42428 = {
     run = "0i9whk49bahsm2kbj53pjdh3fpg1ixfyxmfvcp563ylr8j2ibimb";
@@ -16973,9 +17014,9 @@
     doc = "1vy7k0f6ri4kbjrhby0napsas9wwlq5by2q1dakbz7r80zr7dc3k";
     source = "150p69vd9465icda6p0wp37gg9vl8y3c2ys3b8f9ij9a88x5775j";
   };
-  tcolorbox-75269 = {
-    run = "0033p7a60wh57a21p6awpy76mxhgwmkgrssy4pkcil2nhrrd4h10";
-    doc = "0h2638p7xg1v5fkk3j1faswrg3givyk6ga6y28l7vhm7pvlf8pg7";
+  tcolorbox-75393 = {
+    run = "06sjm47d0kbk4lli3rxcw2mail3334db5nkik4gmfjssk63z6sj7";
+    doc = "1wkn0bfi718n5zvi0r4ckrss7ngwj2yhn0xkpsav8qcc49axyvk3";
   };
   tdclock-33043 = {
     run = "05w49l1kvs73sxchbwrlfs9n6mn7qshx102gkjk4jslhnw9lc48z";
@@ -17143,10 +17184,10 @@
     run = "0glyyp7d3ymr149iq9n1n78d4lazdx1w3ighq631nc6q20k4jlsk";
     doc = "0xija5gb73m99g7jwbkcr8h26lkk5pv8zibzhf4bbknyj6d3sjmf";
   };
-  tex4ht-75380 = {
-    run = "1n82z0nify26yp37q1259vjxq3112dmz9mmvnyhy1xspki66iyhf";
+  tex4ht-75646 = {
+    run = "117wm347mc1an2hyzn8a9mxrjq4aiqg7qvy75shrkb86sssw71hv";
     doc = "04z1bsgy3lisx7ifskxzna5jcbjkbwwjlqfwbfppnmjp5rwphxdv";
-    source = "0k78zyxmvijabrh08jjxfxjcdxzq6py5sbfcddrs5kn0hkf4hp9m";
+    source = "0cpwaf64g6z08znk56xa0aimy1c2wqq6b3cgjcjwlz64kl6iz65i";
   };
   texaccents-64447 = {
     run = "0kq5432kl59pb0q1way09d527afjx5bh2y7jmv82f9y5cz7n3kyi";
@@ -17189,8 +17230,8 @@
     run = "0q2m138gpk9cvfp19jvsw746mkxa613c2204qfxw1bxw8b454d7m";
     doc = "19iiznql82a34d2yhzqcp339zszbhfz9fh0h4mb11696mj8rx3v7";
   };
-  texdoc-73876-tlpdb75382 = {
-    run = "16sg7illwgvj87db9xw3qswda1i1mpaniqvdmh5040012h5awj7z";
+  texdoc-73876-tlpdb75669 = {
+    run = "15dx0xky15hq0zkq4s64xs6dh25qxp4ycvnkhjfx43v4kg2yal0b";
     doc = "001cx48nlipnrz3c3fkhq1rwf0blmgjmyqd5jx2awcp787rs8mjz";
   };
   texdoctk-62186 = {
@@ -17216,8 +17257,8 @@
   texilikecover-15878 = {
     run = "04bljvhvmrxh1a4sfqw57yysaw03c5ldi1bq63mlqqvd9p3hmyck";
   };
-  texinfo-74726 = {
-    run = "10qjhvs7d6ffz1b4rj7bb5ilj5na4bzc0mjfqwsm1i4qvg1qym2a";
+  texinfo-75615 = {
+    run = "1kyxk1kc174s07shalhg3462vw5nwrwqfvp1idz05zgma6nad42s";
   };
   texlive-common-74241 = {
     doc = "02j7gzr1lk0sxnx16sfkq3blls3fqvhmm78rm932185m8z31kpg1";
@@ -17243,8 +17284,8 @@
   texlive-ja-74739 = {
     doc = "177pi6ih64qmpx6zg0ps75w7k8nzdpamj3s9nv8fazs64fkrnig7";
   };
-  texlive-msg-translations-74865 = {
-    tlpkg = "1lxly0ja7wqf59kqf4j0br3bmjdhc334agfkf8p1v54ki88vkrim";
+  texlive-msg-translations-75420 = {
+    tlpkg = "19q58ank8f2pdc5cq69iqswdj7mx6hh04lb93kihd7l3rd7idab8";
   };
   texlive-pl-74803 = {
     doc = "1a8n0afgbryz72y6fg88n7b3hk3afmw2l7z1lqfbl300lja55py9";
@@ -17252,10 +17293,10 @@
   texlive-ru-58426 = {
     doc = "0c77yyfj87fajran8jppj0x8krk6b5195iscpn8z2n94spz2fcc9";
   };
-  texlive-scripts-75382 = {
+  texlive-scripts-75669 = {
     run = "0imqr4qp0m1mmvpyi5pygjb1qic18p1m7w1g35r2f70vkk0nrbmn";
     doc = "0rskidsln19k8g67y8mbq6pfzrlknsg50rmz7xinjhxjvbnclj4w";
-    tlpkg = "05qy5dk46bs8wd3iidbhs5i6xvg2f1f1326hh90b5f0q0pyvz2jq";
+    tlpkg = "0rsdsplax4yxr5b98x4byb4j2q2lxn4d9w61362ick8r3ipq6y7h";
   };
   texlive-scripts-extra-71746 = {
     run = "029ha9bkayfhxypgq0ld3psrf0ha80xvhf5n0jxdgz5hisx3bjqy";
@@ -17267,10 +17308,10 @@
   texlive-zh-cn-74098 = {
     doc = "1jx3zhrclf8nf1pv56xh9ffgi5dlcggcxgagxp1xnwm3fm3q0mh7";
   };
-  "texlive.infra-75215.tlpdb75382" = {
+  "texlive.infra-75590.tlpdb75669" = {
     run = "0phi8xpxyndykzhyf527pqdf7pxh8hzhncqmz2jj3jy34acyllm0";
-    doc = "0jqlw8mgwff2zqv9s7jq9yn37p8qf155q9c2vp5mikr07shp8pl3";
-    tlpkg = "12sn1ki80nlir57sb5gpncijq4fmq5aaxsiag8wy5wjrqsn9ykki";
+    doc = "00x5hxnbalwsyscqkwqx291p2i71z11lixwn3a5wgwql7zz8w41d";
+    tlpkg = "0lpr6hq44gw486hsfi5d4icscs2lk5n3vd5fcxvf0r6vr42pms6h";
   };
   texliveonfly-55777 = {
     run = "03i9pzqv2dz4z9nlq60kzwiyfvzhhaalhczqa9146jp4wvcib9l3";
@@ -17539,6 +17580,11 @@
     run = "1mivwaf3ngmdr1zdkl9xif1rl4fy0b062r43064645idpkk4120d";
     doc = "0xy35cggk34ziagi1m60ymckknls2wwil0wdzlswn0aw2zca9lc7";
   };
+  tictactoe-75564 = {
+    run = "1lymydkxmk27r2xzrn9a9sqbjd9vkfy41x4ny73zwp0mk24gsfl9";
+    doc = "09rrs46bxidvmyksa1npr0vbn0kqrla1s1ngb56y4g5b52f75389";
+    source = "0rxkyddqfg7jh380j03k5q0i8n4nv6lwgmjxgf17iwqb7vvcm6cm";
+  };
   tidyres-67738 = {
     run = "1lnymwa3hbfabxigxfqkhmczigswqn84wdw8jdzj7khsv4zm47rk";
     doc = "0gb1aayki8i14i9zl450jmy4ybbcdnv54l5s1b34ma7vw9nbng5g";
@@ -17578,6 +17624,10 @@
     run = "0xv75gvwlhax08mp1nlyy2kgi0br7wy7aahbaf9rfbj0idpcl5ip";
     doc = "0dxsixn2n0irfqrgcp63h74fss1ldqlcvfv6d9v61asxsjdrzf0v";
   };
+  tikz-cookingsymbols-75636 = {
+    run = "1k1xzqszdv9b0n49043p9qr75ns8p4mmypg005rjy4iahqsb46qb";
+    doc = "0yxd58jbqs3i99jbhwc6clq5hwapf9yh768q7rprnr69kzixgcl3";
+  };
   tikz-decofonts-74781 = {
     run = "0a5v377pn4fm5bp7lzw7c9kidx0v0nxzb3q4k873yrbi2qh5bw5m";
     doc = "1r6w04zjx974l5nsj8wg8hgjllqxysiidg518mblh7hbgkx7dxkr";
@@ -17782,9 +17832,9 @@
     doc = "1530vkp14lpv0hnv8qcxalibsi1pkcj9xp1pa87lisrillxs7kwb";
     source = "180cp8vp26shmnjxg9qs9n28v4xy0qhqgm1bvbkqrpagykzzhsrf";
   };
-  tikzpingus-72990 = {
-    run = "1wr1kg4i45ac4daydh8qizb3rx0y2wkibn102xs2v52kvfkdy95s";
-    doc = "0v0amg6nsxn2157y2iyavdkib3xi190zg4gw1x2l0r03bqc5sbyf";
+  tikzpingus-75543 = {
+    run = "1mciqlzjz6fjn24915jsvn1hvkswm4jd80a9h1nppz675rh2bvyf";
+    doc = "1xf09v1h1cvmd97ynx2fkq8lx8h58py1aqmsr77zw5gr7l9km8fw";
   };
   tikzposter-32732 = {
     run = "1r6pia3sjl9xcixnsr5pk8cma4f18mvpn60dxmpzpn2nn1sk4p26";
@@ -17918,9 +17968,9 @@
     run = "0gf3zjnqng90kn9341xdchm1diav93qlv2910mrl1cc7vqfp47wf";
     doc = "10p4i3xnbpyhzj32j3mi59pzaisjhj066m9np4ankzizgwv9x5in";
   };
-  tkz-elements-75316 = {
-    run = "0f6675crs2xvxj437wj3xi1vxs5xnpangjc6ipmlm5kv0icwabgn";
-    doc = "1790i9nd343jqqm2kcq9qvjfqb9xlvlaxqqjc45x39ngwldx95cm";
+  tkz-elements-75523 = {
+    run = "1fk1r5mf087scm1zf4w37h8hc60yf6zj900v6243nns43cnp91rn";
+    doc = "1ad6q3cbqri1y07zpml6ribdy1y1dm6n8j6masx24li5azk69vqv";
   };
   tkz-euclide-71131 = {
     run = "06wsyz2lq7hiflgdmz1ig3jnmfl8avp98pmmv8p4dbcwaxxivb0a";
@@ -17971,8 +18021,8 @@
   tlmgrbasics-75236 = {
     doc = "1v23kwmb262lqirdnziqi2f7d09bacrqmnmf8jrssbl22gqxa2cm";
   };
-  tlshell-74646 = {
-    run = "1700yzi445a63l0hqqqzpb198pq0pwx506r2ykvb2v0xr3cnr981";
+  tlshell-75412 = {
+    run = "078vm51cacirl0wxkx6kdncyd70bzvvk8rxi2044r5y7pbfby8wh";
     doc = "1h5mk09sakbmgsppl9fnry28xnzqya3bmp3r1nkzg44cv7kl98vz";
     tlpkg = "06lb0a26mm4qjq8dr9cwn3yy0nh81dv50jmrndxvcp7py6z3c721";
   };
@@ -18019,6 +18069,10 @@
     run = "04b3jy76qdvbq9c6yc0lmq99jqcprmcfd602zm6xsr0lwmxrp1cd";
     doc = "0lpbfdvmib9ykdcwrcd5inpibgkm99avqyn94zadbasr54k62gna";
   };
+  tokmap-75599 = {
+    run = "0dzxdgmkzqwq9mwjz9k7fblk9nhp4h0ljp8zg07zavih1j2lrcww";
+    doc = "0cid3ciny2d66xyi9n45igxs9psa4wy6zz7njwqxn5wnzagv91hk";
+  };
   tonevalue-60058 = {
     run = "12jvvfppr9zqaqkqm1g1nqvxikqqg493a1p10z0k123cw11877xq";
     doc = "04gvjaxqhqixs13x9y805dgsxr62zb4i1xmcgwr42n2a5qa4dv2y";
@@ -18028,10 +18082,10 @@
     doc = "17n7dxi0j8razw5s12s4drz22wd63xffx1x6w0a4jhiq87na4jq0";
     source = "0l9w43kp3h1mbas4pab9qk6b18ny5r1k8vmm9nq2j95gm7z5p77f";
   };
-  tools-75374 = {
-    run = "0pcmsa1bqj8cg5d83hwdk8sh5k8nhcadhbnmx25kyw0rfiiw6vjs";
-    doc = "1qx6cvir1y38fgs2w7is7dz1x2cm0pcxr1bm12fff8bzqvzq7jnq";
-    source = "1yxf6prpv10yn18i8469qgqsddbga8hb5n70nsy7zcbrczdqp2n6";
+  tools-75470 = {
+    run = "1b1497sp43ycc45by4fwirg91q6i3v11h8iv3bn77w8gk7x4048p";
+    doc = "1sgy7xs054l31nwg2q98m80vrf7wl58cwg6njh46bhfyh7wwah2g";
+    source = "17fml54x75icxrmkmnkajr8h8lzis89cni7q6az8n7vgikm37yrl";
   };
   topfloat-19084 = {
     run = "0md1db8a7ifx2vg269y2dhcf4l07qa35jg57x4q9nsn8ac9gy4v0";
@@ -18146,10 +18200,10 @@
     run = "1cpr6znw0nkavqxr6bv8fkb72ygnjhl1ap0wbim75f1gmwn7k4ki";
     doc = "0yk617bp6c4wcr6mqmyfsh9lirjjzlg6fiay3fp3g9146p567w4s";
   };
-  transparent-64852 = {
-    run = "0rq67j8rxjcxp8kwzfzb3ppxbb74sybl58yzq318b8663g65jws5";
-    doc = "19gpcw9z3jn9mfmb4ixijyh4xv420is978s7d15crmn3vsk6cygn";
-    source = "161qwg68f5nslk49sdibmxvgbsn8qmq0ivmyknq2ghhffr7g40pb";
+  transparent-75593 = {
+    run = "15n7n3k2zy6cyi9sgbq95g365a4zw89cnj6kg58g4znmmc9p22gy";
+    doc = "0xnfgf87qxsrf1zgcl7y93rbprd65kzm9qbp8accynx07n8wp5dz";
+    source = "0dmvwjc6jwivahvrqbyn07dbj1r70kr93i3lrkaskzv424glr7qx";
   };
   transparent-io-64113 = {
     doc = "04zfmk25qw2cnja1zqhafabsy26zalxiawf6pm5zqx4x1jl47i6j";
@@ -18185,9 +18239,9 @@
     doc = "09szjgdcy2fc4ddkw09vsa2am5m98mgm606i6s2nrkjgldm0x4ap";
     source = "067ab9d2vc3m950587iqcfismjnl8fp0jxw0ssdsz3gqxys6vgz8";
   };
-  trivialpursuit-75119 = {
-    run = "06pffs6yyxsl83k22qs3p5cv4hicvigvmmy44dbvz16q1caq6wd9";
-    doc = "0cmglvj8wlbvdnkbknacxmhlkjh01ka0d6my94ybrjfsmmgwhhg7";
+  trivialpursuit-75600 = {
+    run = "13j3hd2qw19v26p6m8l2p77z552zj87fxqry13kh0qqm6v5b9fs9";
+    doc = "0770mm8057325l4kvkq81lg065sj1sq67x3s14jczisfx90313yk";
   };
   trsym-18732 = {
     run = "0crl9ik3bd9jwvy6x9sl102bvp5pgj2rq9mywlrcpbxrvvffw1ab";
@@ -18237,9 +18291,9 @@
     doc = "18znxra3hhdqvn0ik06nb8az352jzcnv01p6g1y7rj29swakg0vv";
     source = "16zvpl8rwhx722vj40v4rpcg97m0yyj2rhpw1371ba42zryvlr3p";
   };
-  tugboat-plain-72675 = {
-    run = "0q40fyv52vqa4g58431j8x16131q28zcvpgbb6km3xw9xp12ia71";
-    doc = "0f6vhnv6vrpqq55rwr7csvq71yb7zbbbi2fgg13albfpq5l79lr2";
+  tugboat-plain-75521 = {
+    run = "0576bmzdf09nzm8lrkffakfrbsky07v0xfrpkdjrmhya0xcbqanw";
+    doc = "1i0n0pxk3hglaksdjws1q5dmb1nb6kqc3fx3syzv3iwsmd6xajsl";
   };
   tui-27253 = {
     run = "0liczx2jcdks6r5040r7dqcyrcj225xq0035ccdb9kjmp0rmc90b";
@@ -18386,10 +18440,10 @@
     run = "13ksa5ln0pcglr222ijrd6qcbgvqvq496igpf9ay9apjq4g298av";
     doc = "0fcdb40m0s79s2z64wjy5n4m41mmpafcq049lmgbaavbyziv6xx2";
   };
-  uantwerpendocs-75353 = {
-    run = "1qfzyrr45jz0xbcfknd5ymgrp6x8zpfyybfyy3y2y4cpf2k8abhz";
-    doc = "1xnviswsc2d0fzxpf92pygvkskgq4bqr3raliii71sgxl908nmqb";
-    source = "1dzsh51zdgkm72vf91vnb19m09bg6lnmhcal1y1x4m6x25ca6vwi";
+  uantwerpendocs-75385 = {
+    run = "1mr189rkmxs7mdb554jv1y5fxbcnf8251xrx83nprg8n8xf68rkv";
+    doc = "1znm6vxz66p7j8jfzqzmpasphsd24c81d9v294k9qpphsnlly8lz";
+    source = "1gkyl2wh46m7z518xv5fr8ql4rdaw0bk1rs4ykfprll5s9q38m70";
   };
   uassign-38459 = {
     run = "1xwinmh3a8scfgxm40505zn85r0052pcykcs0lcvazn91007dl8i";
@@ -18597,10 +18651,10 @@
     run = "1i7skyjqlprf6m1pnz5l2hn67f1cix4n3pai6v1a8adrrx7vcfdx";
     doc = "0d3cxfm110lg12n3c9hc88lqmx77rcsil1s6yph384scxadlg3bn";
   };
-  uni-titlepage-68917 = {
-    run = "18s5vidaarmpppdw12ynb6fjc52sn5i5zr5lglvgfqmxnwx5i3d7";
-    doc = "0djb52kfbp3nn4prj7x613g58qqjf1lnmcxg1rq2y3kam4g63r37";
-    source = "1jhvh4aj2z3qzf85wq3isfvkwlf5cghrkhqq82q371zxaks2fd0c";
+  uni-titlepage-75392 = {
+    run = "1v0gcvich5xdzdlza0rw325263ypi9q74xghnh0i60rc0xlr85rx";
+    doc = "011yk1awm7nwrgl7b5p28fwvazpjy7w81pdpgbslmjigaxc65vrq";
+    source = "0cypgd8axy04bcpqbxwk18k72dqm5k21fzv4vb6hklcjbpm3j7vl";
   };
   uni-wtal-ger-31541 = {
     run = "1jyba7g6qmngn4lx7mrmk0j190zkjv8lw775w13hxr2yky31cf1z";
@@ -18750,7 +18804,7 @@
     doc = "09x7aqy05pgfkfggkb1dxnsvw0by18lfpbsivmipqinawb0mjkva";
     source = "01gpwxp81hz8824y1hffq6b035l0pxa8wyfkjm9kh5m58j52s50w";
   };
-  upmendex-74401 = {
+  upmendex-75593 = {
     doc = "0fi6ndcvmx5vn1cyc59nq9jry9f1ym62jx8rjzqzckcdic8d983c";
   };
   upmethodology-75054 = {
@@ -19028,6 +19082,10 @@
   visualtikz-54080 = {
     doc = "1q0a1mhc330z8cnhghp2p46bxsmzz8cdba8hcvssglz0gsq5z5fc";
   };
+  visualtoks-75574 = {
+    run = "170gyb3x3sayp6gb0bhvb4q90nxnb6h0nr1grjiwamapzkw5fy3y";
+    doc = "1lcjysmmlvk22kiwcp71cv88g8f9hv2s0zzz9a59v1b385zm90i6";
+  };
   vlna-73908 = {
     doc = "1fzwqqpfzk1qsffhsqjcmj0ncfg7qq0949xsaah4phf4rgm94a6r";
   };
@@ -19074,9 +19132,9 @@
     run = "01lf8nlga2nycr23xpzl6xas2nlgajjmia4lk4zvjdgcxqnipfrq";
     doc = "0m8x6plkry0p3jabvhgkccb2rvlsz941di4ihfc8schkq7iyjlxq";
   };
-  wallcalendar-45568 = {
+  wallcalendar-75649 = {
     run = "04rck2mzvzpm2f934iz4nni9s5w9g7a0qcp3kvp3bsqa6nhhcf6v";
-    doc = "1b2nn4cwsb6vi29a49cnnazpzffwbpyw48wffklv11frbmk74dnj";
+    doc = "0v0hnpfavnacm104xwgpy1m5zh63w0lv7i82f75mr3b6wc8qidny";
   };
   wallpaper-15878 = {
     run = "00cixdnwr4vpfpqfdcbra4gwz0i36kddak8ywv8l4q4d4yd567c9";
@@ -19129,7 +19187,7 @@
     doc = "0s3g2ymfqz8acrqgb1d375bvxmb21sxw16j9a25xaap7wz27xry4";
     source = "0fzj1cyxj505vf82kzjg7jy6ifk3m5pwsvmh5m6jvr2s7d2m079d";
   };
-  whatsnote-72966 = {
+  whatsnote-75447 = {
     run = "1pb221hzij46c4nw89vxjv6n8vsr0jcfpfkczn4jncsjkqkw870w";
     doc = "1ry5p7sjnj2b1dnp4p07zpylw1ar712yyl57rsy4hym9mhnasgfd";
   };
@@ -19462,7 +19520,7 @@
   xindy-persian-59013 = {
     doc = "04w3h65215slnakk5w19m94xmj9cjx01izbk9xijifv5l6dqh447";
   };
-  xint-63562 = {
+  xint-75447 = {
     run = "1nhf2g00742yzjzl6hnc52cbp1y97l60grgjhjc7j80w91g7vv35";
     doc = "1340cagm5hxif3qmfwvhy6izkhg1awazg971a9ww8xlnxk70gmp9";
     source = "183llw3pmalq4ylndhnvbfc74h57xl9q6pcbr9bnrazlxkjmfpq8";
@@ -19732,9 +19790,9 @@
     run = "1f2kxbb32hxwgin5bn7b78r8sqdj4v1q80sh1c87425zw8jyd73z";
     doc = "1ls02mng1jwihz8s505brmaqcjn4abqys6bwl22dy855bw5rgr5k";
   };
-  yquant-68997 = {
-    run = "0xlwjgc0lwls7zpgbd0v85cij3a66vsv2vwlr6a73s0bjyjy9akh";
-    doc = "043yq765f23rdhn3pmdwzy0q3x91hwaawfwakq93acwbx4mqjz8h";
+  yquant-75563 = {
+    run = "1fzkr68x7fmlc7vkb8wcjd237ng6x28lgzhjjhj19byjyc6dkghz";
+    doc = "0qjddn0yf2ybbnpcpwcdnsicr4s7xvb922fq4371cjd1w98gi00m";
   };
   ysabeau-72800 = {
     run = "1kc7sxh3lh1adfcgw9khcbf0r3pxlzr0vs2prh0nywrwfafbfwfq";
@@ -19811,10 +19869,10 @@
     run = "0lwin7dfd3nk0r3drznmhkqd7fhfvizxqy3z2xv616spg1jh9sgj";
     doc = "1s4v9azi1pvvh1fizp2azkbwh35xvqh8qcnnn1xwi0g1xhcp38pa";
   };
-  zref-68278 = {
-    run = "1292p3hmhlngwnhl9lnppbvn4fqblphxmpmbh1vij23v64acv3lk";
-    doc = "1xnyvhrhcnganvdzilljdn6x5yh7srijhdd63fc0p5d7zn5hccc1";
-    source = "1dbzxl0rc3xwcn2bwaghywsry8q2q34npax5zrv9xak24gplv72y";
+  zref-75450 = {
+    run = "1fzybkl72hrxcniwxcl7f3jn9sywfzxf19pbzq161y2hync70qrj";
+    doc = "13s9lvlj3xvyxy48d1qj90mgf3f6bmppxp7w0dh6zmg4m6pmwvrx";
+    source = "1cpdj25s3qy85mxf20xr2c6mllqzx5y7y1sz4avamk4s056cadhp";
   };
   zref-check-72994 = {
     run = "16h8k4b97m5rvi5y9dsx81mj0qlpk35dz7qjkqii8wld7mpmkjvg";
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
index 556397b4b84e..6748ff7b63d6 100644
--- a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
+++ b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
@@ -57,7 +57,6 @@ lib.recursiveUpdate orig rec {
   #### overrides of texlive.tlpdb
 
   #### nonstandard script folders
-  context-texlive.scriptsFolder = "context-texlive/stubs-mkiv/unix";
   cyrillic-bin.scriptsFolder = "texlive-extra";
   fontinst.scriptsFolder = "texlive-extra";
   mptopdf.scriptsFolder = "context/perl";
@@ -518,7 +517,10 @@ lib.recursiveUpdate orig rec {
   #### dependency changes
 
   # Since 2025 OpTeX is based on luahbtex
-  optex.deps = orig.optex.deps ++ [ "luahbtex" ];
+  optex.deps = (orig.optex.deps or [ ]) ++ [ "luahbtex" ];
+
+  # Since the packaging change for ConTeXt, context-legacy is missing the xetex dependency
+  context-legacy.deps = (orig.context-legacy.deps or [ ]) ++ [ "xetex" ];
 
   # it seems to need it to transform fonts
   xdvi.deps = (orig.xdvi.deps or [ ]) ++ [ "metafont" ];
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix
index c13331e5fb63..ee36b212b159 100644
--- a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix
+++ b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix
@@ -3,7 +3,7 @@
   "00texlive.config" = {
     frozen = false;
     year = 2025;
-    revision = 75382;
+    revision = 75669;
   };
   "12many" = {
     revision = 15878;
@@ -539,6 +539,19 @@
     license = [ "lppl13c" ];
     sha512.run = "b75f41c1d179b63d1807ebfa81e9e656bb43433a3291b9e29d5f0f76667868d26840dc6ce7f61f0f959cef724f0b5738b96af2a371f949daefc4179de1f861e8";
   };
+  aeskwadraat = {
+    revision = 75506;
+    shortdesc = "A-Eskwadraat package catalogue";
+    stripPrefix = 0;
+    sha512.doc = "156f935c0ca1bbafeb305388cca4fbc7db781052b427e93e0a7e6b23194b1d0a1d6aa6a72fd2540874e84ddc210388efb383037c3b2a06f12f8d11b801bb7b5b";
+    sha512.source = "6c072467c5e047ba1e7fe30fae23bd80adc79195e9a5d3ac6f90810b63eb845558a6757b586399ed87811e76dc87e09ba0d9ce1d765b0b1b00639ed09d47056a";
+    license = [
+      "gpl3Plus"
+      "cc-by-sa-40"
+    ];
+    version = "1.0.1";
+    sha512.run = "24d6cbfe9166eb228d29f4d03bb50d81f746fc0e0610307fa0b67238d7e0f2b4152ec4ebf4236265ad8c89811037ac853be0a10494055a48ef4a4793ef423387";
+  };
   aesupp = {
     revision = 58253;
     shortdesc = "Special support for the ae character";
@@ -1060,14 +1073,15 @@
     version = "2.0";
   };
   amsmath = {
-    revision = 75374;
+    revision = 75534;
     catalogue = "latex-amsmath";
     shortdesc = "AMS mathematical facilities for LaTeX";
     stripPrefix = 0;
-    sha512.doc = "36e483dba0f45e66b204ceb4e89b582578619ab1aa297c0a55a9dfd21e16cf4d377440712960cac231925e42d4ef3c000d8b52d28a155ec6c2b4ab471ca94c3a";
-    sha512.source = "da71533fd0f248921f7fe40acc9acd2db37b6cacec1a89b3d0e99036a1b2c09a27be6f1dce303c5261bee03283f40edfba64e2e68aa5f4d4fd64f02aafeebf80";
+    sha512.doc = "73174257137b2a1d87644cac10024e494471d375b243ae151646e0fa1d1b94fd9878bae0ad67c95c3ba4edfe3cc953366f0a26a44290244225998c09eb4f2f91";
+    sha512.source = "9893f0b686b8ee3f0d771f798471391854635e0773429ec60d6e8dd94b005ae6031c59a0d4e733d4de77eefbc2dd967127177f04279e822b33ba4b04ea6cc76a";
     license = [ "lppl13c" ];
-    sha512.run = "c64b380b9e01eba4c1546661241f5c993a64cfa82990d4dda595acb2e0da3433279198a76afa0b15608039201ceb1c56980e94a7a2b7ca3e15656639262a8224";
+    version = "2025-06-01_Patch_level_1";
+    sha512.run = "8977712bc6016e1b6a13e753e6817b67db7f5e6617c3a9829afa25bcb39b97dc4959c41ee9e6ca183ca71c4d363ab6d4b168bcd9ca9ed0cee054cf586f9dbd08";
   };
   amsmath-it = {
     revision = 22930;
@@ -1554,17 +1568,17 @@
     sha512.run = "a01ff01e32ed89553fc59e8a1d34da25c94e766b498d41ebe974a7683718bff38e12dc70489167c1b9fe14ff14c14bda0b000dd47c11d65c00b654822cf29d10";
   };
   arara = {
-    revision = 71205;
+    revision = 75653;
     shortdesc = "Automation of LaTeX compilation";
-    sha512.doc = "b3be8cc33056fd2d9e3576fe5f9a92cdd9582e94e4c46c05669d8263223e8c04cc8654009dfedc40e1c958cf634e9cff9dd2169c17a5da4536aaa55c1d97659b";
+    sha512.doc = "994cce0ac0ec447e526342f702df9d5f87e939c94f533e0b0049f36a7505c0100ea5176d66738dc12135dde9ff331d1dbab31c771f690ec4b1902634252b2433";
     hasManpages = true;
-    sha512.source = "fa8a1bba7d84afccc5c80307a4c44f3689966ef8184d4831e8dc5fa6ed333728fcfc3e2861f3ff5809d334c31a28c1522de7fce40bb6e27d016e13bcd5bf7394";
+    sha512.source = "cffaf5b3fc8fe78e5c4cfb567eceea194c34eda1fc60fa9c621b793cf3dc58462dbc16a1b2ab5d8e5be634663e4db2c09ed2586e0f5b40c55cc3ef7b18e44b2f";
     scriptExts = [
       "jar"
     ];
     license = [ "bsd3" ];
-    version = "7.1.5";
-    sha512.run = "193c64a85d9304eaec2456cff3b674916f1b459a29bcc535fddb48a41f4790cb128ef238ad9fecf2dcfbb4d553325d63373a761aa0a8c283058e16924ff4ab1a";
+    version = "7.2.0";
+    sha512.run = "340c6b8ff750e684955d07e167cfb77f4b60131166a38e6fcfa0d3498e9281ca51e954a492fdcafaf01ce103441d87cc0330b849d000a0a788812cee8d6bc365";
   };
   arara.binfiles = [
     "arara"
@@ -1803,13 +1817,13 @@
     sha512.run = "9a683044f23fdec0547199afbc0f0c6c9de8faf01f09df38de324f53e91f446de867e951e187ec77bd63cc65bb92ba2fd7bc290d54650ce24e02b682cd10a941";
   };
   ascelike = {
-    revision = 29129;
+    revision = 75662;
     shortdesc = "Bibliography style for the ASCE";
     stripPrefix = 0;
-    sha512.doc = "0283fa497b53dc3a0d60960bd45945dd9b363c53a563139e911b8bb017a6f0ea7f46a95811812a679fe1ac5327c52e73f4aba35d26160041c61a1cb5597c880d";
+    sha512.doc = "72bcfbe2cf98559b1cfb5df7796cedfd882b9c955577717255f7b0cf311320a07df4c3d1a19def1cd60556e6d65c72dd052a893788c0ff97df3b0cf0b1234240";
     license = [ "lppl13c" ];
-    version = "2.3";
-    sha512.run = "d8c9d69ac49e632b7b303c0fcff53762f6d40a490aa1655f58525e192481b65b50912867b1cb16c9aba1d93483a6a2bd31e586683819a7f2b3db7439d46deadc";
+    version = "3.0";
+    sha512.run = "bc1344bd04909f5fc99f0014ba69110707e3b1ec10c294d1daa8a0680d7c45fd1017b96165582474772dabaaf4e2fddf2d05b5ba3e027e802acee287528aa84b";
   };
   ascii-chart = {
     revision = 20536;
@@ -2385,14 +2399,14 @@
     sha512.run = "b33280f64e37f300c92f9bad4372c13dd34e3dbe5fe47f2dc9fe0e270f33eaf5bedf9485293a74a6e0eb87b65f44fb66a286fb279a3d2c390c463e6aecfacb57";
   };
   babel = {
-    revision = 75212;
+    revision = 75469;
     shortdesc = "Multilingual support for LaTeX, LuaLaTeX, XeLaTeX, and Plain TeX";
     stripPrefix = 0;
-    sha512.doc = "70bef5d41e6d2c39ff9f9c2be8c0a706b41526aabc61cc92abd7ab0e9c2a109db24eadace39b242637db9a65546ef29cae4f40e94ea88159f3568ba9960eb8e8";
-    sha512.source = "9fbddc6793818bcc28acf69518a49cd937f8326e05a6e9952143df04d07e821462b986c0c493ff548a318c2c35b99354eb9b3ebf4ff25b14b3e4cba21dda9715";
+    sha512.doc = "6ef50f861d921a987fd9e8a1d5fd51c394bc6b2fbf8183642eeedeb6111c447a51864a17bedae45dbd8cdcfb5500cbc2ee7d272f0c5e347b6fd25a45d2f2d75c";
+    sha512.source = "225a61b56ee8e5c6217a5ba392f5c0cb74b5506542f552df5ef07ecc2585cf3dbcdec1f4cfb928ed70a0ea812e267a84b1b14c2f2908aac6a75519c87c918e6b";
     license = [ "lppl13c" ];
-    version = "25.7";
-    sha512.run = "715ad440efc93aeed22a5b8c6040454da533a755f2dad8b9866774b432444afd116bff9e32584ba4a4e4634be248b4a356967f51be0a40c06cbf203a81cf87b8";
+    version = "25.10";
+    sha512.run = "c122310ed2eb4a531f0eebe8291a83ae9e623353a245f3a34309bd79ea0794810864254dffaa34af42ac29ebcd860eba36ffd991dfba38a0dff9b5c239e96b42";
   };
   babel-albanian = {
     revision = 57005;
@@ -2558,14 +2572,13 @@
     sha512.run = "ed0dc79fbf6cd992bb5ff3df46f93203ffcb3ade34c6a613b5b22bf5effb98f78fa85d9b915130b304df71629c5a8bd68a4bab23ee772a1068f7184fa27051e3";
   };
   babel-french = {
-    revision = 71907;
+    revision = 75643;
     shortdesc = "Babel contributed support for French";
     stripPrefix = 0;
-    sha512.doc = "d879962eb5199467dfdacac4bc53dffe9b5f396619a61edc5503cd43684f0419559009cbc082a838bcc9d2613339267f66ed9987fba04906268c9713ceb379d5";
-    sha512.source = "1882b8a698b0b652173b33747cd628327fd930ed37d5908de32db09d70d04946e5987508a5f1cbce5d345bfd09fe35660cc580e3d056874cf393e4b02d45b51c";
+    sha512.doc = "34454a049a2ef2a5fe9b6fcaa1b7cf6aabc4d4b71336da62b59c8ef345f5dd8c650576a5a518b578086a24aad49ef8433ceffc09de148a70c52795aae52acfd3";
+    sha512.source = "8f758f6b9568280a47f7739f09a7bb2a39896899eb4e193e6179e74e56767a61fa97309ed7f59653e0fc332eafb42f42206be659341ea659ff3c2f63a085d0da";
     license = [ "lppl13c" ];
-    version = "3.6c";
-    sha512.run = "9072fbdc7d0571e22d7481dfe61f8bf947829902bd6cb09680fde7aa9e450880ade40d9775f157ee906432495d1979ac95db7ad4c8d452e8edc9d05bb68dba7c";
+    sha512.run = "a5dc907348983469c86fc5e3e4b436dd6e2a9678d43496432820f1dff19a233dfb6ec2d66318e93fe574b719d38a2f3ef47a25099e11c0f751a29367c325c0b0";
   };
   babel-friulan = {
     revision = 39861;
@@ -3301,7 +3314,7 @@
     sha512.run = "d3f060c91f1ec7f8c836e22b21dd735895055873807690c4d8fd3b90652a7f6f1648decc23f66a6d51c4970a27817642ea6e66b74b2affcf5c938c4707568018";
   };
   beamer = {
-    revision = 73735;
+    revision = 75526;
     shortdesc = "A LaTeX class for producing presentations and slides";
     stripPrefix = 0;
     deps = [
@@ -3317,14 +3330,14 @@
       "translator"
       "xcolor"
     ];
-    sha512.doc = "d95d642ab065f85ba9eec5903c5b910c1ea10215f2bae83c8bdf1d1ab932aabfdada5b35b262ec969e32a9a25b9800d3236c519ad4a43b6e87daa292851ce9a9";
+    sha512.doc = "103bb276eda89223c0bce34e20f08986ea3ef1251b9b5115cee8ebe62a8a1f2a6873cbc4c2195d17a7035471e24790f86df50e13bc0f721184022e04301f55c9";
     license = [
       "lppl13c"
       "gpl2Plus"
       "fdl13Only"
     ];
-    version = "3.72";
-    sha512.run = "bde75c691f92694a563ff10463686fa35bec5716c5fcfaec78a2185c49a7cedb76af3f6d4a76493f86e5db147e997637f2674b18289df185f42988eaa3d563b3";
+    version = "3.74";
+    sha512.run = "a3546f07000f7ddf582bdb7d8b1c9fc4e79b7f8fedf93c6ce280942da3eb08e44f12e8e58528c2e2859594e452573c32dfc2eee948bd6564d74ff3110aa73693";
   };
   beamer-fuberlin = {
     revision = 63161;
@@ -3683,13 +3696,13 @@
     sha512.run = "c325ebeec7588caaf8966e9b8a71069f1613d694537298afeeb8d01c6c83c7991e874bc5bd070e722e15ac83eb339581897a501dd187ea5ee4919ba9c14fb541";
   };
   beamerthemecelestia = {
-    revision = 75310;
+    revision = 75668;
     shortdesc = "A modern and elegant Beamer theme";
     stripPrefix = 0;
-    sha512.doc = "d21623a6199935c0a293e511c2787b4d6a82de68e9005884ce3ecbe54e4b873997af18cc7140eb5bf9ddd40c975e7af490445e825bd3e1f928f415322d35e2d8";
+    sha512.doc = "033f8e9152edc94b31f80da6c10ae5f2f3347e453d415a8cf10687e41394b7b7dcc1c7a3ef281ab4b45206bd67d5117384f87996e5f0a6b43da738dcb9d7a9cc";
     license = [ "lppl13c" ];
-    version = "1.0.1";
-    sha512.run = "fab2e4ead8e7d786fbdc68e731e6751e6e7aaafd97f8bf40d40156ec46e004f5770ff428b6d69bd302ed87c982308883eb9bc140f9e75dcc1114ab595575c894";
+    version = "1.0.3";
+    sha512.run = "6adcf91359be28bae72c05b04a229da668f0e11caaf07a5b184a9fc86a5a31c2f1ca60a264c690c9b76b8a6cf92dda414209fba719d59db641e1481d907aa150";
   };
   beamerthemeconcrete = {
     revision = 69528;
@@ -3783,12 +3796,12 @@
     sha512.run = "53f958bf7d21c4d6a75be83e81832a7360ddb357ac6dca55400d70431828742f311445478c3b1cd1f8959e245c3265b47cfb244f1b500e56ecb779dec3d20357";
   };
   beebe = {
-    revision = 75238;
+    revision = 75389;
     catalogue = "biblio";
     shortdesc = "A collection of bibliographies";
     stripPrefix = 0;
     license = [ "publicDomain" ];
-    sha512.run = "5d2d4a49e656e45a5c343dbcccdea3e432562f7218804795c3837608470db3a87bcdd998c4db45014443d22a984f4e79eaa5bf426e8c8974d3f2b91ea7c9a08c";
+    sha512.run = "50ec205cbfce92dc6e92a68a132733fd7dc63382dec5873eebc6e6571e154f1968664041c92976a9b8070eb160b229a77c3fc01442fb5a151e7c8ef5b78703d5";
   };
   begingreek = {
     revision = 63255;
@@ -4340,13 +4353,13 @@
     sha512.run = "ad7a289752d0efbd551f61b4ddf34f61b212e2083285e748ee545837b7a4d2ca2d555f6e74ac891a25294b19bece6b0c7c6acd4439c4ac0d663154bb623fcc7b";
   };
   biblatex-ext = {
-    revision = 74813;
+    revision = 75609;
     shortdesc = "Extended BibLaTeX standard styles";
     stripPrefix = 0;
-    sha512.doc = "15aca0b6cfede58f1936502db6253935c42810859ee953578074c1272184b5941885ee29761d0a3844b04dc482e26b2e583d335d2281f9fef6519e4612a69082";
+    sha512.doc = "4dc01e77ff351c324dbf49e87b7f55bb581722325ac3695c7f85c705cb1d738de6a88e9098b2e8a0cfe326841ba177a6388e9393dc236cc9a13ec1141a3cb112";
     license = [ "lppl13c" ];
-    version = "0.19";
-    sha512.run = "4f734f07feee904a3ad5d326c1ef205e8d0cf90632a22186ef7ee612d88a8709407386107ac1de7ce084af149aa696d900c0986d553381707e24a51317e65c78";
+    version = "0.20";
+    sha512.run = "bb78b35ec220c333d644530ff16fee528593520be9fecad18832da6fa96378131e8aa0af0f497e609c5edac817e7c7c6d90a6896341400e0c006d5d81fc14628";
   };
   biblatex-fiwi = {
     revision = 45876;
@@ -4358,13 +4371,13 @@
     sha512.run = "72b1e41ac55403f144529fd5cbd88f51dfd61cd637bd8e6427a2714d3684ffa37774c698475994f1481442cc8eb336d8de398d55b3df28e5e1615b9cd74cef27";
   };
   biblatex-gb7714-2015 = {
-    revision = 75288;
+    revision = 75481;
     shortdesc = "A BibLaTeX implementation of the GBT7714-2015 bibliography style for Chinese users";
     stripPrefix = 0;
-    sha512.doc = "ec84ceb8ae91931914b181df0d16f10cffb7790c4a6c285d0d8d6514b4420545232d6d5435c0f52186294458d23e86d8ec371a27aec8167544deebdca5b41bf6";
+    sha512.doc = "3ea6f4dae0ff735cd6d45e0b7d1fa19e37aa1b08c161886fdd3e81a87f9e35fc0842d14ab4fdb51b0bfd51feec3a4645694d2a88326409bdc7b7b89742b1eafe";
     license = [ "lppl13c" ];
-    version = "1.1u";
-    sha512.run = "15ac7660a834200c2412eb09508307caab7ae8c98a2b732c576fa7a71c74fe4c77ce09dd44af2b3ef4a6b8e048ffbefd2b2235a3f633a89df9c9f625be125081";
+    version = "1.1v";
+    sha512.run = "10d26ccf8d1b8dc40a976bb7b29723c95b7f6304b6b89f0fc9bb5939b006f3d164ed9bb4d1cc9d562b58a94ec452d6740fa26db2ac7c5369e124ff70014e1fe1";
   };
   biblatex-german-legal = {
     revision = 66461;
@@ -5260,7 +5273,7 @@
     sha512.run = "e8e2af194ab8dc10e88543cdd888438d6dabd37651fcb331df2a2372c863884ee3ff77344d14a79608ef6e87d3b82042497f26045db3007b4cfc85fa33831667";
   };
   bmstu-iu8 = {
-    revision = 74636;
+    revision = 75472;
     shortdesc = "A class for IU8 reports";
     stripPrefix = 0;
     deps = [
@@ -5303,10 +5316,10 @@
       "xltabular"
       "xstring"
     ];
-    sha512.doc = "2ca59d22e5d5ea3894640539625cfb451d57d7d4d10e1b19895e89ec8889c5bc627afa838dcd6da6e52d70807093d54327a2c0192397033eb09481b1169fcefe";
+    sha512.doc = "9e4cad5fdd38b456cff865af86a0d559392fa77741e50c701debfe830d205074b3912fca4206d186485b8340d2c526c772905c2e9af62cd14c7d33903935fbda";
     license = [ "mit" ];
-    version = "1.7";
-    sha512.run = "847c37c985014c89e0d62023efdc6f9d3f11aa509f723df3ca607a35cbeb8f8bdc3ffbc9a11b77184c51650603dd722048c6e2f34ae2479f4c664cca1216a0a6";
+    version = "1.8";
+    sha512.run = "a98bb071e6738b400bbdc9dab34c68167b5ffdd56093ce571d83cc7af63dd254e1517288b2a6cea1807cdb90645aa9edd688ee01327e6bf7a79cbb7b36a10451";
   };
   bnumexpr = {
     revision = 59244;
@@ -5964,14 +5977,14 @@
     sha512.run = "d31cd50019061aa932d8d53d27be1fc6652d2a8d57f2a9b0428e9d2479a3ca61ded2d276ce888ffeb1ab7cc32e58b2be3c067f0db1a9c31965af502d83eac9ba";
   };
   bxjscls = {
-    revision = 71848;
+    revision = 75447;
     shortdesc = "Japanese document class collection for all major engines";
     stripPrefix = 0;
-    sha512.doc = "287e3806d45a0a3a9445dc44bbd138e99864d35413de3f8fa44fba2947833c779eb19ac72113e592109539a30f8a90e63b9a635b2ecf9330dda4c8ba05723bca";
-    sha512.source = "192f88fd063a7d098fb752831707cf2c6d6657c997f9398abdc4526d605221b1b1866829b2e3a0a36c126d7bebb5d8d5db6030aab1eebd99e37ccbde0fc98fbd";
+    sha512.doc = "26134ba2a9a8404a94c9c8ccec7de09e51765b9f24adbd10056c25856c50f2a7482ea904a8d8633fedde3650cede5d447d91d340c810d30f9c4809ee7166253d";
+    sha512.source = "7c9e8bf5a8e6f0702166a2fd87372ea4dd228bbfcb6683126dafb04a10c8ccaa9b0dfc113ec04814e6c69a965a674f485c01dc834b52234f1b7637e7de742371";
     license = [ "bsd2" ];
-    version = "2.9c";
-    sha512.run = "ba267bb0d0f9357797e00e4e07bd99d1a72e11b3538329d03c4c64f48b90e2cd3b4fc912f38a4f5526206839f9d497583b4c38579b8c94785aa4a3b461a74f66";
+    version = "2.9d";
+    sha512.run = "00504f440e2506cd5632859f2b5e363419f2634b81f6da87b3bcf914e7186bae3b52bcd6e1d6204da1ed32f394dd3a251807f0573643b946f197ffdec7184787";
   };
   bxnewfont = {
     revision = 44173;
@@ -6106,13 +6119,13 @@
     "cachepic"
   ];
   cahierprof = {
-    revision = 68148;
+    revision = 75652;
     shortdesc = "Schedule and grade books for French teachers";
     stripPrefix = 0;
-    sha512.doc = "1e203d56ace798bff086a9a3eec3a3f110c5e2c4ec56be637ffc70edca4b28ea8e5bcd8804b087515431460b48ad4863d3c15a1496724e5ad814cac79dc5e7ca";
+    sha512.doc = "4788b03d06b0c70c9f33a8ed013c6f9a3599674b8249929773090918058657113583585defcb801f5b71fd8d7526a5e37b68eae3b4dc0d3497c4b6f551382b66";
     license = [ "lppl13c" ];
-    version = "1.0";
-    sha512.run = "c152dcc24128f0f6e9424012660f2620e385f470d92dc9ed530eb530d11b1fc3aac6e9e3466fea3548d16ac812c89743865ada67a3bd820cd37601f754506939";
+    version = "1.2";
+    sha512.run = "1a85b62db78e0f12f80901216b204b0041e472b537b4f91f7ce80d32271b574db3caa91629145bcfd586015a5d70a5276def587a3afc80162360f046ccc6a278";
   };
   caladea = {
     revision = 64549;
@@ -6726,17 +6739,17 @@
     sha512.run = "b4799007822a3bc82370b72ead503661f70cce1beb7a27bf1bd2523283a248045b0ef863ab1dd9bd93b39441e50d51fabe11a12fe6528a7966219a2da2618141";
   };
   cfr-lm = {
-    revision = 73888;
+    revision = 75576;
     shortdesc = "Enhanced support for the Latin Modern fonts";
     stripPrefix = 0;
     fontMaps = [
       "Map clm.map"
     ];
-    sha512.doc = "e0ed9d38b33bdfc4754158a5377204dc7b581970c06c1b948acc49aef4fd7e715698b1aacd374a70dd48343f99961c2d2bff0bfb1d805aefb5ef7ab9963707b0";
-    sha512.source = "a9674cc9a0d080aae5f145e38b8e74ce43f227c71319284f280dcac62efc967e4d20b90170a5824acdca0890302894c805645c1ff53afe3a3e9f7f156112f2c8";
+    sha512.doc = "15adb5e0ea65f35b25aeeebc6082eea1fe295ad1c749eb839464e766e11a5a735aa36316929bdd458f23f995e3fac5d8c2fcd59ac5b62108d2341d7e2c832ad4";
+    sha512.source = "4421a017f671364c7ead57bb2abff89bf03ffc8beab6166e9f5bbc536fcc4dbd76fecb8a9378557c8297036b16a1342febfc1f6cd8aabdd1bb1addefafd61da5";
     license = [ "lppl13c" ];
-    version = "1.8a";
-    sha512.run = "9ffeda5337730998462d5c12c4d5ae25cebba56cc51e6cc54dc3bf90efe9ffaf5c375b05960701db2866e002225867e35df95b4d89771b690297bd5179927599";
+    version = "1.9";
+    sha512.run = "6155c5c2781583b1837534c0cca531a481b64f6618e2d138160f806a1f2f232b2a017586dd2deda42ebec004e83c61bdbe7aeaaeea08efe5e2d800fb2b03f0e4";
   };
   changebar = {
     revision = 71847;
@@ -7427,16 +7440,16 @@
     sha512.run = "9b15ced511df3b041a18d9cbeebc2d7857f6e5f470bb3d351b6925d4b9f6eabae031b6f3e73c79a551d7806224730757b6223f7a66959a781cbb20f4a9c4b919";
   };
   circuitikz = {
-    revision = 75311;
+    revision = 75528;
     shortdesc = "Draw electrical networks with TikZ";
     stripPrefix = 0;
-    sha512.doc = "2c9b9dc1dc188323fd6ea130d7c4b0a0642af6cba51f02e7ef251376ecc6ade95c6f3fb7321d7e8240efa9eb22d74f528746fe12d98d6ef65bb39a42a3b4b080";
+    sha512.doc = "051794d4aa7290149c7c42dde18928957391c988bb4fb07a1461f32f4b36d1814762f03f8752f8d709b0f4b9420d00118decfd411ab0b0c0f6d94ae9775da35f";
     license = [
       "lppl13c"
       "gpl1Only"
     ];
-    version = "1.8.0";
-    sha512.run = "f411f1b07fd6fbc2a69826160418bf8255154d2401ae640fcca4ab053ad1575bba581e6ff36a7fb1412fa05318cd8ba3ba665b7d3efd943df1b02ccea4b01bbd";
+    version = "1.8.1";
+    sha512.run = "ace5ec3b6dd146c98629805c08a1a3f17cb7a3f12aa9edba24ccc15c753622c1ea6b7a6f825b1791dedd7cb2fd2fec706e25846bafb48f7db8a9f1fc503a5fd8";
   };
   circularglyphs = {
     revision = 73069;
@@ -7520,6 +7533,15 @@
     version = "1.1";
     sha512.run = "5f56fb1d813962358c737023e06bc2fa249712d8ef984f835073e11b075b676e845596a61ac312991e646d72068670b60eb002f78ac322f66d8e5a9bce185063";
   };
+  citeright = {
+    revision = 75480;
+    shortdesc = "Specify accurate natbib citations for diverse naming conventions";
+    stripPrefix = 0;
+    sha512.doc = "d990e7b538547b680031c7ca743196073c24925e735f22363fd403b393819348b7d72819f26ab13860fb81e8dd89f86cd61d761543bab733069f00870c5c3356";
+    license = [ "lppl13c" ];
+    version = "1.0.0";
+    sha512.run = "bdf1327ee2be5bd1b986c88163b43e6b932c4ecabe8a2f18948ace2212e69c50b06ea696ed3fe9132aabcf52b7679fb25be2e79ddf53303a5649f8f61a85e3f1";
+  };
   cje = {
     revision = 68656;
     shortdesc = "LaTeX document class for CJE articles";
@@ -7801,14 +7823,13 @@
     "pamphletangler"
   ];
   cloze = {
-    revision = 55763;
+    revision = 75533;
     shortdesc = "A LuaLaTeX package for creating cloze texts";
     stripPrefix = 0;
-    sha512.doc = "ca3d9e0a4eb7486f40e4a26d0b6a2aa5dbf7e3d28343b9069ee97b089e7906aa137d8e7f8c6d010fd2cf472836191b88b9450248bd99728d80159afc54a8d1e7";
-    sha512.source = "53d30866958183101890a4999a9b8f4b20b5bbca996d28ca4a22aaf81331f186facc695725917a9e80206545a3e0962b8c17b4e08b4d2db961878a273ba7c209";
+    sha512.doc = "f707509b588b9185f56d77f6ca25a9c1f9c8588092ab562d350144e3f4b69a43383c8aca2c8e49ca3a7685dae50b0e40e46f5b3df2640bf786b95b50aa8da68e";
     license = [ "lppl13c" ];
-    version = "1.6";
-    sha512.run = "f1c986699258bc9e7e27093a2d44f59d001ab13c3d9ba0717dc9bed0c53b00ce8ccf658c9cc3d7d457d18f45357a6d44da4d6710c1661ffcf299a8791822501b";
+    version = "1.8.1";
+    sha512.run = "dfc5349649ccd216c179b4e21e18827be0e2c719e6df0054d719646a0287686f6607db9b15aad9c91c8d95bbe810e01cced2de5d3a508387535f5cf7d3af0685";
   };
   clrdblpg = {
     revision = 47511;
@@ -8059,13 +8080,13 @@
     sha512.run = "2fef47e94ba1a5ad0774667ac84e29040a3715c413990585aa09c866297beb61c7da533685bc1e102c8edb30d7bf6bddf8fee5486dd6d4d6ea9ebe51d2424196";
   };
   cmtiup = {
-    revision = 39728;
+    revision = 75529;
     shortdesc = "Upright punctuation with CM italic";
     stripPrefix = 0;
-    sha512.doc = "aae6105fc9e828715193bc4d251210f23ce6f4c4d703c79c244ff765a377f90055188f8af83e705da062cea8db8bf6b89beecc488cce32d7903fb7fb8c4bcad9";
+    sha512.doc = "78769cf61a4297f2499bfe606d7fa9a18b6c2e8d8abcd2d643bf3c82a914dd864b02ecb0f64dc367b9bb755b6d8fd9b761790016062a70deb282f7a4005b7298";
     license = [ "lppl13c" ];
-    version = "2.1";
-    sha512.run = "9412576d07ec490fda4dd01445f28e4b966d2664a81e5f44a574019df1eb4de4189b8d06edf7a1a3b57e8ade129b57c0147a96fa9b77337d9a906134e33f2067";
+    version = "2.2";
+    sha512.run = "4e5c90a988c70bb75aa7789b751cd104eb2bea795fe4a732150da904412eee8aa3b2741909126115000619e5c99e47232f7a98963d4e21ffd888042bf6d77b0f";
   };
   cmupint = {
     revision = 54735;
@@ -8160,16 +8181,16 @@
     sha512.run = "04f63b435f360fdfa81bb7afeef38117a8a4b81b70562e21020470f49f33abc33038d6c55665a5ae4573ff61c19ed9120e824eb319ea97523fe1fa8e82ba9424";
   };
   codedescribe = {
-    revision = 75357;
+    revision = 75416;
     shortdesc = "LaTeX code description and documentation";
     stripPrefix = 0;
-    sha512.doc = "c944d6433907f0f5699cef2600130761ad345e275e0a273c9fc8c50d2b099a568b9b7d7ec23feeb47a4f79ebcbb88b7bf6a38b78d78fa50506364af6646cf1c8";
+    sha512.doc = "2b78ea5cf84f94065237ed25d690f9e64204250b3ff299a1cfd13a11fca32cb8ec962562597d6dd62475f4c1709647800ff69a07a4c128b35773222fee253cab";
     license = [
       "lppl13c"
       "gpl1Only"
     ];
-    version = "1.9";
-    sha512.run = "210710886dee03817c24678f663895fc3a25a75cf2c70d3115d8608228aa2433c29d3828ae6d57f3bb17b85abcc9d51ae9592448a7d5dda9950ff0c691d3ff18";
+    version = "1.10";
+    sha512.run = "f95c62662da5e9cd0c6ab2644c9f76aacc9f9ad5ba65b1192f987fcfc91a8b4d06e9a51897f8bb70a392aba9bbbf85c774fd9c58293824f96255ce6882d93cde";
   };
   codedoc = {
     revision = 17630;
@@ -8322,7 +8343,7 @@
     hasCatalogue = false;
   };
   collection-bibtexextra = {
-    revision = 74736;
+    revision = 75480;
     shortdesc = "BibTeX additional styles";
     stripPrefix = 0;
     deps = [
@@ -8433,6 +8454,7 @@
       "citation-style-language"
       "citeall"
       "citeref"
+      "citeright"
       "collection-latex"
       "collref"
       "compactbib"
@@ -8499,7 +8521,7 @@
     hasCatalogue = false;
   };
   collection-binextra = {
-    revision = 73049;
+    revision = 75482;
     shortdesc = "TeX auxiliary programs";
     stripPrefix = 0;
     deps = [
@@ -8583,6 +8605,7 @@
       "pythontex"
       "runtexshebang"
       "seetexk"
+      "show-pdf-tags"
       "spix"
       "sqltex"
       "srcredact"
@@ -8619,16 +8642,16 @@
     hasCatalogue = false;
   };
   collection-context = {
-    revision = 72727;
+    revision = 75426;
     shortdesc = "ConTeXt and packages";
     stripPrefix = 0;
     deps = [
       "collection-basic"
       "context"
+      "context-animation"
       "context-calendar-examples"
       "context-chat"
       "context-collating-marks"
-      "context-companion-fonts"
       "context-cyrillicnumbers"
       "context-filter"
       "context-gnuplot"
@@ -8641,7 +8664,6 @@
       "context-simpleslides"
       "context-squares"
       "context-sudoku"
-      "context-texlive"
       "context-transliterator"
       "context-typescripts"
       "context-vim"
@@ -9126,7 +9148,7 @@
     hasCatalogue = false;
   };
   collection-games = {
-    revision = 74536;
+    revision = 75564;
     shortdesc = "Games typesetting";
     stripPrefix = 0;
     deps = [
@@ -9181,6 +9203,7 @@
       "sudokubundle"
       "tangramtikz"
       "thematicpuzzle"
+      "tictactoe"
       "tikz-triminos"
       "trivialpursuit"
       "twoxtwogame"
@@ -9193,7 +9216,7 @@
     hasCatalogue = false;
   };
   collection-humanities = {
-    revision = 75268;
+    revision = 75384;
     shortdesc = "Humanities packages";
     stripPrefix = 0;
     deps = [
@@ -9230,6 +9253,7 @@
       "linguex"
       "linguistix"
       "liturg"
+      "liturgy-cw"
       "metrix"
       "nnext"
       "opbible"
@@ -10101,7 +10125,7 @@
     hasCatalogue = false;
   };
   collection-latexextra = {
-    revision = 75278;
+    revision = 75610;
     shortdesc = "LaTeX additional packages";
     stripPrefix = 0;
     deps = [
@@ -11092,6 +11116,7 @@
       "multiexpand"
       "multifootnote"
       "multilang"
+      "multinotes"
       "multiple-choice"
       "multirow"
       "multitoc"
@@ -11917,7 +11942,7 @@
     hasCatalogue = false;
   };
   collection-mathscience = {
-    revision = 75100;
+    revision = 75514;
     shortdesc = "Mathematics, natural sciences, computer science packages";
     stripPrefix = 0;
     deps = [
@@ -12049,6 +12074,7 @@
       "hepparticles"
       "hepthesis"
       "hepunits"
+      "hideproofs"
       "ibrackets"
       "includernw"
       "interval"
@@ -12135,6 +12161,9 @@
       "pseudocode"
       "pythonhighlight"
       "qsharp"
+      "quantikz"
+      "quantum-chemistry-bonn"
+      "quantumcubemodel"
       "quickreaction"
       "quiver"
       "qworld"
@@ -12317,7 +12346,7 @@
     hasCatalogue = false;
   };
   collection-pictures = {
-    revision = 75341;
+    revision = 75636;
     shortdesc = "Graphics, pictures, diagrams";
     stripPrefix = 0;
     deps = [
@@ -12472,7 +12501,6 @@
       "qcircuit"
       "qrcode"
       "qrcodetikz"
-      "quantikz"
       "randbild"
       "randomwalk"
       "realhats"
@@ -12506,6 +12534,7 @@
       "tikz-bbox"
       "tikz-bpmn"
       "tikz-cd"
+      "tikz-cookingsymbols"
       "tikz-decofonts"
       "tikz-dependency"
       "tikz-dimline"
@@ -12599,7 +12628,7 @@
     hasCatalogue = false;
   };
   collection-plaingeneric = {
-    revision = 75230;
+    revision = 75599;
     shortdesc = "Plain (La)TeX packages";
     stripPrefix = 0;
     deps = [
@@ -12627,6 +12656,7 @@
       "dowith"
       "eijkhout"
       "encxvlna"
+      "eoldef"
       "epigram"
       "epsf"
       "epsf-dvipdfmx"
@@ -12710,6 +12740,7 @@
       "texdimens"
       "texinfo"
       "timetable"
+      "tokmap"
       "tracklang"
       "transparent-io"
       "treetex"
@@ -12718,6 +12749,7 @@
       "ulem"
       "upca"
       "varisize"
+      "visualtoks"
       "xii"
       "xii-lat"
       "xintsession"
@@ -12850,7 +12882,7 @@
     hasCatalogue = false;
   };
   collection-publishers = {
-    revision = 75150;
+    revision = 75520;
     shortdesc = "Publisher styles, theses, etc.";
     stripPrefix = 0;
     deps = [
@@ -12862,6 +12894,7 @@
       "acmconf"
       "active-conf"
       "adfathesis"
+      "aeskwadraat"
       "afthesis"
       "aguplus"
       "aiaa"
@@ -13081,6 +13114,7 @@
       "stellenbosch-2"
       "suftesi"
       "sugconf"
+      "sysuthesis"
       "tabriz-thesis"
       "technion-thesis-template"
       "texilikechaps"
@@ -13279,16 +13313,16 @@
     sha512.run = "a4d87deccae89f844a6251887e4d20817837fff4eef9cbd2874bef8890d41e0ab930a3ee55fae9ee46685c6b3b2b3324b54ce8507f1cb10eef332b7a480b94a8";
   };
   coloredbelts = {
-    revision = 75320;
+    revision = 75621;
     shortdesc = "Insert colored belts in documents (to present skills, for example)";
     stripPrefix = 0;
-    sha512.doc = "6b6522e10cf903a3063d9581f5649cb9629a871ea513d170911bdefa3779a7e2aef9df60ff15c83dd0570c94cc88ab8345abf10415f754aea1331933833cda7b";
+    sha512.doc = "132875ac5aeb6ca0e33f80091dd31d3a27b0f8ac63b0825e63042e30d983a553dae2a89b37ef1191f9dd0caa3615a11cf295284b5b6c51edd19196d61df39aa7";
     license = [
       "lppl13c"
       "cc-by-sa-30"
     ];
-    version = "0.1.3";
-    sha512.run = "ab9a829941b9a68528151b602c6d04f3f9ce2930ea0ca05b98a2d7df5e841607714a59de5294a562aa618f2c53ef599189868a4cd0d0e27d9ae93df52e212fc6";
+    version = "0.1.4";
+    sha512.run = "f46183d5b4bc6b5f87504a6e8c883a9c94973a6f87e070508aa230ceefbd58f2b8f18389e14cdb4f5236fe0dc522c8d7ab30d0115c4dc28b914ec52fffaf4868";
   };
   coloredtheorem = {
     revision = 74812;
@@ -13713,30 +13747,33 @@
     sha512.run = "ee0f344ed0eab872aca3c54422f83a6f8bbed2462a22cbd54dde075ceae79dc5a01ef13947327ec726d5eeb64eee5519e4074c138f4d172bbf2b4024eb88ceff";
   };
   context = {
-    revision = 75187;
+    revision = 75614;
     shortdesc = "The ConTeXt macro package";
     deps = [
-      "amsfonts"
-      "context-companion-fonts"
-      "context-texlive"
+      "dejavu"
       "lm"
       "lm-math"
-      "luajittex"
-      "luatex"
-      "manfnt-font"
-      "mflogo-font"
-      "stmaryrd"
-    ];
-    fontMaps = [
-      "Map original-context-symbol.map"
     ];
-    sha512.doc = "7bab5a6f4e9429d2f7322754aa33ce844f68b0dd82681968360e8be00fd74075012704766d3b8b4cb17f69c58edbc1cf8163b8a31214a1217674985f2ed616cf";
+    sha512.doc = "6114f51af68e2ca2d2e696d38edc50dcbd1ac497192fc9dc916e46bf5508cffac00f50636cca059355f484d8320ee860f30447a3a99ac310f4efad1230472d6d";
     hasManpages = true;
+    sha512.source = "3de4a2a300578f57c8f978222d2b3385ea27e5f7095812d0bbc207b977f142f584c80ed402438e379af0a4c3e15f49f3ec698df6c3cac7ca97be098cc5218d05";
     scriptExts = [
       "lua"
     ];
     license = [ "free" ];
-    sha512.run = "1fcff9019ff83219ac5989ce2711e3ecb9a1615e44388b5fb7d2d1892c3974754491d9bdb773722709899816e1e3d99f4f80da348f7def23ac05a4a321a3cc8f";
+    version = "2025-06-12_1421_B";
+    sha512.run = "b64086c2d3881374ead27fb7e238921b500272c2dd690dc813a7e4025efb19f82792158c83d49c233d1d87a5ddd080b0abce9a8ea47d2975fd5405ed8385c107";
+  };
+  context-animation = {
+    revision = 75386;
+    shortdesc = "Generate fieldstack based animation with ConTeXt";
+    stripPrefix = 0;
+    deps = [
+      "context"
+    ];
+    sha512.doc = "8a0b6caddc510841d10e72dbe3ee76dae69606e5b88155ea85ec66b60edd581f0621c087bb857fb94eb9ee8a16690939e83dcb422d45dab397aaf92439e4549d";
+    license = [ "gpl3Only" ];
+    sha512.run = "b00de64b9050b88adda6efabedc45838944c5587158ee8cacc71e79664945294989b24d3e751fdb36b91fe12fecb91f859a45454206866300e4e7499ec884da1";
   };
   context-calendar-examples = {
     revision = 66947;
@@ -13770,14 +13807,6 @@
     license = [ "publicDomain" ];
     sha512.run = "dec8338854260467eb5d6542d4561e38a87183290e53e75c3fa188fc8f537a466ce4a5974f4f5644b9f2e62591cd4e8860f8e2b314c8918ae45e90e00c61ba4d";
   };
-  context-companion-fonts = {
-    revision = 72732;
-    shortdesc = "companion fonts with fixes for ConTeXt";
-    stripPrefix = 0;
-    sha512.doc = "d8dd5a12b0a887a4c69c44c57a8c9d99ce3ad3b1e3cabc3f0c12fa3d11bf589e828b618f192bd1fef2dfad68611197c5315925a0c2079e7692c0f6196b7b72fc";
-    hasCatalogue = false;
-    sha512.run = "52533908c52f814619a3b48e90422d9124561ca0685f44a75b0da3d3805faccc26cfdb5be0a8eb48f22b4949d351f8357870f91bbc9ef4c1067933cdedd288cb";
-  };
   context-cyrillicnumbers = {
     revision = 47085;
     shortdesc = "Write numbers as cyrillic glyphs";
@@ -13823,14 +13852,18 @@
     sha512.run = "62b6fb7fdbaf14497001f35abbee2db8619c669e1167a2fb8ddc113a49e0c76f4e428a1f9cc8311e450a63e856380d27ef2f43f824c0112372b1ec580510f85e";
   };
   context-legacy = {
-    revision = 74403;
+    revision = 75496;
     shortdesc = "The ConTeXt macro package, MkII";
     deps = [
+      "amsfonts"
       "context"
-      "metapost"
+      "lm"
+      "ly1"
+      "manfnt-font"
+      "mflogo-font"
       "mptopdf"
       "pdftex"
-      "xetex"
+      "stmaryrd"
     ];
     formats = [
       {
@@ -13844,13 +13877,16 @@
         options = "-8bit *cont-en.mkii";
       }
     ];
-    sha512.doc = "7b92449949397840e165fd2dd2fd610088eb81f279f04e853e6ba1282acf081e21ca510d114ab3c073038c35523f419005f4ccab8a667f358da97f206325dc04";
+    fontMaps = [
+      "Map original-context-symbol.map"
+    ];
+    sha512.doc = "fc57acbd8bbbc1c9bdf0973c5ce9d8b97d20b5521649c575826f5ee08aa8103eeb639b777e5828e09f605bc7749c5af1a16e479a9c1c994791629260cfaef96d";
     hasManpages = true;
     scriptExts = [
       "rb"
     ];
     hasCatalogue = false;
-    sha512.run = "980ea093dbd68e7c7f956056219e7325385005502cf0bb67df0c19254a081fb8d4c9839045205629dab139675180ffdd4325b821625054212b88dfe520ec646b";
+    sha512.run = "ccea3dc106c5e75d394dfaf95932ef55d77589145e1ca51d0eff800df4697890f4cc04d908796d170905f7a7b18e4c37ea2170267906ed4e2bcd486a6f10d524";
   };
   context-legacy.binfiles = [
     "texexec"
@@ -13932,19 +13968,6 @@
     license = [ "mit" ];
     sha512.run = "b33ece74cc5578c4dca8df816715d7106b674fdc653d149992cf637b11799a21eb03708c0efcc79da9d4658c5f8a801c6bb32dc681f43f3d4b3900dfa588ca99";
   };
-  context-texlive = {
-    revision = 74241;
-    shortdesc = "TL-specific helpers for ConTeXt (caches, papersize)";
-    sha512.doc = "99851f1ab1b9651b0c476f74aa12d4cfc50a83f39ad756fe678ecbfe5de19b66898d9f24c177c2a1239172abd5184d0e64d48c38b30b55b5a2076bf586ee7fea";
-    hasManpages = true;
-    hasCatalogue = false;
-    sha512.run = "0528baab63b01af3e95759d015aa92bc21468888636242eed65aac0795d8cf5f6d745426e1628f145129a21e2598a274f0d819dcbcea3720a0bcf9e3d3977c22";
-  };
-  context-texlive.binfiles = [
-    "contextjit"
-    "luatools"
-    "mtxrunjit"
-  ];
   context-transliterator = {
     revision = 61127;
     shortdesc = "Transliterate text from 'other' alphabets";
@@ -14254,13 +14277,13 @@
     sha512.run = "21524a0721fa26d85b383879cc75600bcd55ee05220eac245171eadc30dea7296731e4d6d2d3d82d10b32f1d674d444bf1df41dd82b92d5cfa7ea06d53f56147";
   };
   couleurs-fr = {
-    revision = 73069;
+    revision = 75667;
     shortdesc = "French version of colour definitions from xcolor";
     stripPrefix = 0;
-    sha512.doc = "85f95ce2f6c1e203c048dbc5648ba812ba3c593cc32ac89b0402201d046b8224b7774521766b808cf4606bc0ecfddd349eb5ea597c44cbcab4c7b358c5ca8284";
+    sha512.doc = "3697c26461360e0ced067b6e2e8e1e24f6340aff0076b5339104ccc01b1f9a5b683dfd641170aebbdac2a16304ea5923bcb60af7621206ab23a8411be2b52b7a";
     license = [ "lppl13c" ];
-    version = "0.1.2";
-    sha512.run = "11e8f07d552b97db737a4c7ca770c34bdb04395b0fc1f84e8312e78e696682a7ef31453097d6bf5a1bb4e4103e098a4089f33c1db78c6bd0c42f31e5249eab82";
+    version = "0.1.3";
+    sha512.run = "76120824c86b369e0400322da62347ffbc09a5e8c8353322789b47bbc2f23146dfd9cc94a99e9d68c0b7d42a12e483e678b7ebb84c83edb3d5bb73171c7c8991";
   };
   count1to = {
     revision = 71526;
@@ -14436,13 +14459,13 @@
     sha512.run = "36191c1dbf97704a0f9ab42bd7529b7a839ae5bb7e2a54ddb28ad63f603709fef53f88e48d32073f44161348c53660dee0e3239a294ec316992a47d3ea320830";
   };
   creationboites = {
-    revision = 75117;
+    revision = 75661;
     shortdesc = "Macros to create simple tcolorbox with some customizations";
     stripPrefix = 0;
-    sha512.doc = "64452678abf856d584cfd50b35eaf821a199ef39838383eacc3cc516923cc3b2ebf149cbc10749c053c8262825efba5a2bb20bb97cd9602a2079c875944b7adc";
+    sha512.doc = "74345e5fcb6eac778b599818e91a3c3bbf4360743dc57727001eaecb58e49ad986f7811c02e8d386f3a062ccac90f33ee835ef77015f40d94dd433b9e1f77f1c";
     license = [ "lppl13c" ];
-    version = "0.1.2";
-    sha512.run = "3ab070225b652c7debc45334170e98cdffdd6eb9b7148fe5fddcab6e257c053e85638b672fb046395fc076bbed91550a25f77ffa573e7f16fc9b18bd94b50355";
+    version = "0.1.4";
+    sha512.run = "c3315502df96152082589e0b4a3b4b44b71393edfbd0727b8fdada1af2c664ed6df7f8ab98c614b2584e261638d3698ce4ecae911821032f33de6043c17f713a";
   };
   crefthe = {
     revision = 70156;
@@ -15157,16 +15180,16 @@
     sha512.run = "d537d8357fa1d718f685d3bd05afe849eaffcd63050b8ef5f85dfea39260b9268e7ed12e727ac3a14a7194f21e4de158bc0a8143408c45e5f3718ea143a27aff";
   };
   customenvs = {
-    revision = 75362;
+    revision = 75593;
     shortdesc = "Custom environments (MCQ, list with picked items, ...)";
     stripPrefix = 0;
-    sha512.doc = "187775ea3d45d8d7d73b4f7e4057571ccd8c066f2755a8679f247c5d438e107893178fefd4e3ff319344c4013dfb387e16b758765626d5c3dcb0e62e7b33785c";
+    sha512.doc = "2aae3b2b51e48e9fbbacd2476bd829c5f5048b14bce0280e8d2e135f9c7209a38862a23b0d2ca94e67c0df29611c8e21a2b72e2474d19f73c89ef1385f6a926c";
     license = [
       "lppl13c"
       "cc-by-sa-40"
     ];
-    version = "0.40b";
-    sha512.run = "3b04835a2980b3c11e347e72c6dea00bcb11b3e65d594f38a1411cce7694965e12210efb286ba4149e5a5e3df6f83d29c46d3638842c7be174830796d4646da7";
+    version = "0.40c";
+    sha512.run = "b8afc0eecbd7a82b0eb66c5ad3040611173b14b8a09f076149d99efae5ae7842b2746bacd09cc61aa47f1cbd2d1095b1ebbaf271cef5b0e802c478ec28ce1282";
   };
   cutwin = {
     revision = 60901;
@@ -15961,17 +15984,17 @@
     sha512.run = "339bd686c658c462c9da56018234c6a31e72a3def962798772bed17bd453efa94c5f8e2d72a2f033714eaabbde8b45bbeed07d302e311d65a27c37f8ef177a2f";
   };
   dccpaper = {
-    revision = 72097;
+    revision = 75491;
     shortdesc = "Typeset papers for the International Journal of Digital Curation";
     stripPrefix = 0;
-    sha512.doc = "5c7db2fdb35f94e6bc0b0a985441e54ffdc90e74b4032d8a682274530f35b9fd3f152f31cb1f955e4d83a5492469362839a560de9d48ac1a2cc052a77c7c463f";
-    sha512.source = "038426882b1a28217fdbe2cabe330df86c4d18d04ed44e21d319d767b525d793697ee0ba2727943ccdf9b599dceb38513ce13ce72a64d39a71a15604250490f8";
+    sha512.doc = "35e1e174e7ee2fc622d97baf52dce69e8a3a41c53a214d30348f41632731080fc144294d5cdf12d1ad4a2b9f9862b5053de9bd17bcbc3c117e6627e591352ee3";
+    sha512.source = "30403abafa2b288a47275c8780b576b368c53b225cc8fb2ba06e78945830282e2db07d065c30b7035d495605371e2303b7df11087c17367b4c454bcc2d28c768";
     license = [
       "lppl13c"
       "cc-by-40"
     ];
-    version = "2.5";
-    sha512.run = "c02543e316b4b01c655131815e170603e96395dbb912686718be96f5851e9d8f39701a090933ac3d826cf2535dfb30e824c1b2ae5f388ce4f1d1382e37164292";
+    version = "2.6";
+    sha512.run = "3dcc8ea10fa67aee3dff11af41239f5d76a694bbba17d2b6af73c69e16c0bef7f774a5dac86c9d5a9b62f5c4da00852269baa37cb583c2e797f3010dfb1756eb";
   };
   dcpic = {
     revision = 30206;
@@ -18310,14 +18333,14 @@
     sha512.run = "68e47de3912143bd1a7263b493a30ba977a6b882080c1d72aa35b3d5416f4bc9a8f2de6ac0baf0cd584b106a38b57c4157b6342320dd23c0a607bc2f95284b97";
   };
   enumext = {
-    revision = 75373;
+    revision = 75485;
     shortdesc = "Enumerate exercise sheets";
     stripPrefix = 0;
-    sha512.doc = "2cd7a1247c33e6e7b48e066b36f3c7b5ddf52c17a299cab3c4bde24405bce70c6d5e54dba4ad4ad3e4a7a0cf844e5e4e12d9f584ceee7834820e2c371c2b3582";
-    sha512.source = "9f7d0890fb50bf3e09ce776d4c09108f03b6e407e8a4a734fe71623c718490481dd33f2ca67fa03f0be953e416153ba873d93a131e051211e9c59185b802c579";
+    sha512.doc = "317cdf9fb36c682af653099f88b451b55e20b8a434e96c2c17411f4e83bf61920eac8f04f74016d2d8b758a27334703e23da3a2f2e6d68743b58c5f6f9cfc969";
+    sha512.source = "f74789f7286e8b394d686e68a1c523dfc73fee612ef25eefb5476d9fce116ffebe4303b7437f5b980412ecfce9b478dcc1923d19bbfc76af3726bc3ec06df4cf";
     license = [ "lppl13c" ];
-    version = "1.3";
-    sha512.run = "256014e6dfc5a1a7446219799a2cad4d64cb7e8fd3255e7d6542d7ff0fe7fde60f4b73996fc9bb63842c6c3d1f1e583daeffcd5cd8c6d4b190f965516b929e29";
+    version = "1.5";
+    sha512.run = "793f20b590f705716d872c1952a4110e076282a545af75d2d5a4523a7ce3f8a3a78d60d7e05d097ec2ebd659e89144774d872e80b5efe350174398f5aa1f4c24";
   };
   enumitem = {
     revision = 73750;
@@ -18406,6 +18429,15 @@
   eolang.binfiles = [
     "eolang"
   ];
+  eoldef = {
+    revision = 75593;
+    shortdesc = "Define commands which absorb the whole source line as arguments";
+    stripPrefix = 0;
+    sha512.doc = "07f444c0a25c6a88e9e2f168ef59b7a17e49159abbdd6a40a341bb638dca91284a9c66aee06a4eac8de297a0a0b89a905de95c84cd4dc90bb96ae08e75f2081f";
+    license = [ "lppl13c" ];
+    version = "1.0";
+    sha512.run = "c2cfb0320871821503a6015c959fa88f28137d94ead5dc6ff10a5f5f4686589341e0d6eaa55bb35d38a79989a149c6588e80676bd6d051ef4d4832c77360529e";
+  };
   epcqrcode = {
     revision = 70956;
     shortdesc = "Generate valid EPC QR codes";
@@ -18668,14 +18700,14 @@
     sha512.run = "f5abd20910152cf65d92c7e44930729c1052f72441f162de2f4ad869f0ff37b669066f43089a1369298e9ebdb536ed62d437b3f34be5b3e417d8b0bf34d9c870";
   };
   eqnlines = {
-    revision = 75356;
+    revision = 75593;
     shortdesc = "Single- and multiline equations";
     stripPrefix = 0;
-    sha512.doc = "80203c07cfd55bb7f7b743ca09c294a996dd4856b00b4100dbd2fde6944fec7b98e1390c99ef57500418666514e11fa06106c662d6cd8189bd35b2d7b80c0855";
-    sha512.source = "2487fc3291fa1bf98cb831729021244b43e9da34813962d2708250634ad44430238f3804ca0729cc2fdb395360f4f2b8d9caba575b2cd9f9d6bffd457eaa010b";
+    sha512.doc = "fe8b7c6036f9506d9000660851fb75602b39b8eb70b481706be2ca6485e02dbc45f919b5cdca0fd888591ea7c1ca192aed6a66438a011e4f788db0c6dc77d11f";
+    sha512.source = "8117de2223efc900267ac1dc34706018215485c6ce3a21258145f150374298a63a0592e8d67180fb679437cf504759cb0782321729cb44efdfd5deb07e3b2e65";
     license = [ "lppl13c" ];
-    version = "0.10";
-    sha512.run = "9818cb55451da37b113804927d888668bcba8bdf4dc55516d8daf77a6703c9e1b268bd06991fe264773b5777d15c6bebd688759572a68128cf7496a1e1a8ff6e";
+    version = "0.10.1";
+    sha512.run = "ec059fa174e927660214e0344a6e0131ceb913c97acd60625c612b635c9be6a2e758d6782329e71d992538877a1986a970246b7f2130452eb47e954e8bcea246";
   };
   eqnnumwarn = {
     revision = 45511;
@@ -18707,19 +18739,19 @@
     sha512.run = "56754f7ca1872837a362b1f5cc929fe5ed8bbd59a1a45eb2fe20b071f7c44362b0d98764c6d2870d275d0f0216a9543cc1e9f671f92de1b6b02136f9076f5f95";
   };
   erewhon = {
-    revision = 70759;
+    revision = 75452;
     shortdesc = "Font package derived from Heuristica and Utopia";
     stripPrefix = 0;
     fontMaps = [
       "Map erewhon.map"
     ];
-    sha512.doc = "7fba9449aef177012b722f1eeec40cd951d65dd85007705998808496e9f416b1f22ff1ca6eaf0a69466918349e2ca0fa629e98f5fd79befac78beb82ce0b1af7";
+    sha512.doc = "e796a610674bfd231a99a7351446ec0e574f447652beacd7f3e303a2490b65686f7dd9b246c4f8ffaec2df007b129658b67c22afa3765b97112f4ebbd93e17ea";
     license = [
       "ofl"
       "lppl13c"
     ];
-    version = "1.122";
-    sha512.run = "ac74da8a957b1a3b2f79d42cdd6408c7e590231a857e0c1f6e7a87155e26f337b6ac55d1a924bae65d814e209ceed384857a17606fecabf61425f62080587572";
+    version = "1.123";
+    sha512.run = "f3396c52ef9f15923563e188088686fb939b82fbc728f63bf3556d2e2cb141241925d18297ff132564e9dcb0ff851d76830f84657986fda915f0035eb339bcd5";
   };
   erewhon-math = {
     revision = 74006;
@@ -19488,9 +19520,9 @@
     sha512.run = "864f43e90542762c5db2d0f38a91638fc7eef2606c9914eb0d448991cd17705771f0e967a3353161bdaeb43d4b0e9ba0008e601506123c56c713f307f21a755b";
   };
   expltools = {
-    revision = 75347;
+    revision = 75612;
     shortdesc = "Development tools for expl3 programmers";
-    sha512.doc = "b6fedfc23bff31062fafc41412871d9905c3c0949c4187d4e133134d49b4dc8b5cf2d7fa346d8da20b656112d5996a4e4068fcf444d1207cabca59969e830747";
+    sha512.doc = "cd540498c951776e4965cbcd5c6ebd85e54d0381463ee9f86d7084249d9f3eb9e0b55f9448399feef7f7b3b8c24cbe319678a76aae4eab344ac41df816b6a5cb";
     scriptExts = [
       "lua"
     ];
@@ -19498,7 +19530,7 @@
       "lppl13c"
       "gpl2Plus"
     ];
-    sha512.run = "944053d52b14f28736b7a1a1e0b79724eafa2a0323c466765a567a540ab571e37cc74f135b9dce19ba3a565012df11a0fa7c2592220297904711c19dc4f0ce6c";
+    sha512.run = "42b92bc542da1f0205c85994b270fa9f440b371c8ab779c592b182c192ed6775c3ca8cac3896f38b4637868b1e5a817e17ad6beac8e6d40040975a06ca4e7da5";
   };
   expltools.binfiles = [
     "explcheck"
@@ -19664,13 +19696,13 @@
     sha512.run = "b37887eff90040c6705396b81ecf753289974f1fc5e7e348db2f0414ed7f1afdc0179814a6c89f0843f310b6afb56e8a3680c787fcdec886dceb49ac5f25be9a";
   };
   fadingimage = {
-    revision = 71190;
+    revision = 75447;
     shortdesc = "Add full width fading pictures at the top or bottom of a page";
     stripPrefix = 0;
-    sha512.doc = "94ea4ed145a152379324712b747537dc2f8127dce1ac7449ba9696c6b6aa9079888c35a8d34087a490e5c5d50889ca4468986d59f3ae8c20352963e01e5f94f7";
+    sha512.doc = "9f490d076f24c7c0a47e92efe4068e62257cedc43fca597e7734426c1cf2102e0772743ccc2cb5d6303d153bf06738d1c40d23f33a02cc80192d6b413646a36e";
     license = [ "lppl13c" ];
     version = "0.3a";
-    sha512.run = "da3d6cce62d835fb3c449f74a2473502020d015872a5ccb681221e0f4eaf474249eaeb523cb8e19f76e4be86441ae4dc12ecc351353fb0e8f3f0fe6921aa1c03";
+    sha512.run = "a08388e42b99d6d8180d4b7236182f37ae8058d7aa493798b5ea75d5eae5922eefa7f9b8ed24f72050b687cacb093f1fcbb108d934b91580ce210354cd8221fa";
   };
   fail-fast = {
     revision = 67543;
@@ -19847,13 +19879,13 @@
     license = [ "cc-by-sa-40" ];
   };
   farbe = {
-    revision = 75360;
+    revision = 75449;
     shortdesc = "Color management (conversion, names) for LuaTeX implemented in Lua";
     stripPrefix = 0;
-    sha512.doc = "71567d14766df71b6a33167ca0bbad28270c50ff5951d9435c2f8fd2f95a0a1e16a914672f186851a2cd9fa4336c4fe66073de79596bcae918468ea73459739a";
+    sha512.doc = "03da51e9eb7a58ecc2f7097fd6369ea3fded72a0a65d463aaac7177cd4b98ea456c18791e4a321aa9cc9634ba3e029d2a866f03358dae1504c6ea8c854ae2c7f";
     license = [ "lppl13c" ];
-    version = "0.1.0";
-    sha512.run = "20f87cb35db31a3e039eb04ff64b6237e28c0cabb85220979f801b08756c8230b7c9df5603dfed5ce16aa457fb2e03f492ca0d86621daec972b696c26f0581d4";
+    version = "0.2.0";
+    sha512.run = "87c89056df0d06f37559e8f5ba07a30edb944abb1565a3ffe4f4cb36b331de39c1b1d815547f64ef28b5b509b5ff346152e643f7a87dd60aa4e946eccc396fa1";
   };
   fascicules = {
     revision = 54080;
@@ -20386,15 +20418,15 @@
     license = [ "publicDomain" ];
   };
   firstaid = {
-    revision = 75374;
+    revision = 75459;
     catalogue = "latex-firstaid";
     shortdesc = "First aid for external LaTeX files and packages that need updating";
     stripPrefix = 0;
-    sha512.doc = "d9fbb07b596a746e41534e5723a63ccaa2e6acde56f29b5751fffe178be3ff74005b022de548e5c024522c166c52e3cb4c3caf2301b58ec7a14deca7b916affc";
-    sha512.source = "c63af32227b4a8e51d99c0671c15fb952a18f788f01af66d9fa41f24c17e5c2fd0f62c5e66a01d2bb584851bac87b52f927bcb9f0ef60ad812cf9598fe587187";
+    sha512.doc = "252d317178e077c11ad29b47ca79a5760fbed3a6526b9e32a16cd298d57e31a162b8af3e290e6744c5e423a5da8bab231b743f483f7edb6ca779a3c2eb1080c7";
+    sha512.source = "003c7c77dcf850612ab287cb0a6e8b70c261c2e78c223952c0b0cf305c329d3bfc8b8da06db0e54e6004dcd7cc53725cdf0f52da3600ad1d502e5a163576f083";
     license = [ "lppl13c" ];
-    version = "1.1o";
-    sha512.run = "b56ab3877f4a0a39294eaf163d1a724d126db2dd646561575ab728a24ba5474e0cf2f5cd9df8d570e0b8827d83d6423bcd786575da1f0310a10cd2694742501f";
+    version = "1.1p";
+    sha512.run = "6cd92c903c054617da8d3c6e3c1b0c93747180859d7cc65aa6b26172d77d4994b74299864d7f1f8f9867ff572d96bc4453a7b39bcc4ddfcadd8c950ba2a88bf0";
   };
   fistrum = {
     revision = 70187;
@@ -20977,13 +21009,13 @@
     sha512.run = "43febb41a8bd7b0a89a2b60b52f9b83e0d0fa8303c0a7986658a95c93307ba6642fe07f8ac935ccb50b3047bc74100cc7268fde438d3ff80c944ac59afa6e3df";
   };
   fontname = {
-    revision = 74435;
+    revision = 75544;
     shortdesc = "Scheme for naming fonts in TeX";
     stripPrefix = 0;
-    sha512.doc = "1762fb95c3f16d997575da6292eaedf0f20e65f3eb3e52ff85827d57a03b9ae949ff9070b3bc89d5d6c568e43c994ce9430cc2e0c8036ee5fdf92b5c27842586";
+    sha512.doc = "e5052d782c0a4023c0b49538a76adc0977351b0ac74235d7b849fc2d1331e616e8a5a2d3e6d0cd85c71faaa25286248eafd056b53ec5a9366b233b5ba32ae494";
     hasInfo = true;
     license = [ "gpl1Only" ];
-    sha512.run = "ed8bb148a526707e850c32fd3cfb1d320ea2f487150ce8b52c5e85e9b86dfb350a9d486a8b3ebbdb3e72fb69c34d951b86125673d4268e24a66d08d9263e9757";
+    sha512.run = "318eaa7cdc310bb651d8dd0df92adcfc0e20fd5e98a670314075ba1241287a5f14021c27acf253b2930c1c0d677c8fcd6ce4f53dfc409c4d36c34c51672a8043";
   };
   fontools = {
     revision = 73362;
@@ -21374,13 +21406,13 @@
     sha512.run = "adab94e7cc71c6ed2d881d13254793df16eaa08d1e37e4d3f0344e7a56cf08a4ffdca784871e8939f5db8e868b7166846843492ced0071c9dfbf56e39d20ec0e";
   };
   fragoli = {
-    revision = 74788;
+    revision = 75517;
     shortdesc = "Macros for constructing complex semantic derivations";
     stripPrefix = 0;
-    sha512.doc = "73c378485cb539dd9f3ee3e03632d159a5eadb8356958fcde703604f22f9c4f2138fd2a84083e91fc674e825161244dc6959aeef00e22f2219d4bda9b611b3a2";
+    sha512.doc = "aec4c97d7aaea2aea2a2eb3f828d44e4fcee0f9959259d7653a3bfb7704ca9265ed3dda2229953c88b0e3f18004e265731500d412b3356606f9efefe24fbf44e";
     license = [ "lppl13c" ];
-    version = "1.1.1";
-    sha512.run = "1e4e0a5ab42c33c8d0add6ef19fb25be053b166688f3accbc48dc8d0e71a35972c5e8496930d90881b619b999c26498833f5c5ecd75ab6d71d02a8cff323d7c1";
+    version = "1.2.3";
+    sha512.run = "435ff7291cbf2e00322b8b09f8f7e7e0530978709ce82f803715f3f6fdcb37093731ce63a82ab0a7a8ba98654951337e060de4a986ec3b7809e62315bcb1c7c0";
   };
   frame = {
     revision = 18312;
@@ -21804,7 +21836,7 @@
     sha512.run = "f82d96ea63af1f77da2a557a7fa0e5b400c2a6ce2ccdf02756e05c4f0a059ac384581723217f56970a68ad61929b537a5d4a9290af5679c91545333621db6883";
   };
   gbt7714 = {
-    revision = 74594;
+    revision = 75577;
     shortdesc = "BibTeX implementation of China's bibliography style standard GB/T 7714-2015";
     stripPrefix = 0;
     deps = [
@@ -21812,11 +21844,11 @@
       "natbib"
       "url"
     ];
-    sha512.doc = "cf23539c9b48a0f545cf430e06d0e2446ff65d6df1f3876cb63f7bbb220d036edaef09358e0348840dcea700baca40ffcbc8ae18cfa89d743978854b2befca70";
-    sha512.source = "816266159e960d1d15ddecefd8ac199ac4c07d95a5a74e80c0d84977021e7546c3ab038d1c6a0cea1de1dda738712d3163da8a992bc96666cbd6410df99b3535";
+    sha512.doc = "f8f390b8190f0907ba9716cd31d87e98165bd6112d97ca165841e287c19736c09b65495b65a188b5760e07bc25ffeb879684847c649060ef49dd8c5ca640a1d5";
+    sha512.source = "23c73eac2f8869a91f49674e76fb5a7ac4b169213afeee8453e9982414e6a7ab03d3591777f6923906527774fa0d1335a3e4df52ebc40b6479ea341b76e864cb";
     license = [ "lppl13c" ];
-    version = "2.1.7";
-    sha512.run = "fbbb9eba265dd90721f7a84e8964b0dea6201b065c2de817a68d431d5161fa557939c53673e8fccf030c23015af3ebc9962cbd97f5230dc6cfeb728dde58c4a8";
+    version = "2.1.8";
+    sha512.run = "6d88acecb122f77b3f1005b145d146c55fa26e34572c2cf56fdbd0c270592b49ec3b90ea8de508982e1dfa64dad776969ad73f6b99532ac21cc4225fa8b4f268";
   };
   gcard = {
     revision = 15878;
@@ -21948,22 +21980,22 @@
     sha512.run = "311de4fa6c68b21cdc8c655a7092d98772398e82bd9790e0bf00898a6575e234da44534635dfdd500eb7815d302a4487162f528452caf373ed11b7994682a43b";
   };
   gentium-otf = {
-    revision = 74545;
-    shortdesc = "Support for the TrueType font GentiumPlus";
+    revision = 75417;
+    shortdesc = "Support Gentium fonts for LuaLaTeX and XeLaTeX";
     stripPrefix = 0;
-    sha512.doc = "61d500c438817c7c141e52d3a013ff96da4cf39b3f820b07dbbf885a2f1173665c959cf1977f9422f6ab870e78869bb1420576c9d2f21f5982d155b7fb6850aa";
+    sha512.doc = "c5988bc66610c33f614337b8265f387bb95cd6bda4ab3dba6c064d09d90762b83e14f131e2104853f25317a0253e38e9fc466ec3606d054b4b35fc94f98541e4";
     license = [ "lppl13c" ];
-    version = "0.02";
-    sha512.run = "78e0a6538038b1f5710c32e9a2c03a043f9653fedd8415c522e3cd86ea7536c687dc452efa0204f2e35cb8dcc98d750ac8aae1aebfc69486a50eefd5647f2c86";
+    version = "1.00";
+    sha512.run = "8b282566542db9a19ec3b5fe47d5298797c63f92e1839449c24aa9d6aeb8e101aac576fcf864159338fd54b152ee19eff2d647aac5c3f04f49c429fa2af487be";
   };
   gentium-sil = {
-    revision = 73571;
+    revision = 75403;
     shortdesc = "A complete Greek font with Latin and Cyrillic, too";
     stripPrefix = 0;
-    sha512.doc = "65fcd212a555f3ef50d9253b8490c6da64f5c01b0ad50be8cb38aed295d63d76102a3af675d3729232d8224c223088eb15609af2dac177c26469c7fbd7cdae9d";
+    sha512.doc = "bc5777455b1e3e3fec73849255fb0caea866c6611c876db54e5b8280817fe26fb12fac9dec6a129ce1b63d3188134882a857be3546c862d45b6cb4b4d2b6a9cc";
     license = [ "ofl" ];
-    version = "6.200";
-    sha512.run = "9e3b195b59d3cd09c55d17dada4ee18e98753f4966d74cb853820ccc27a59c0ed0aade579d0f0bcf544d30f8b482366c1971a5e6a90c0a5b82e2d1f23e47eb23";
+    version = "7.000";
+    sha512.run = "60d3f4d2683bc6caa915f4737b30e88ef386016a9a5d27d274d70c984c31122ba164e68c0916f4e6b3f707895b986b1a5cae26a14c82532c545b077aec4bd2d5";
   };
   gentle = {
     revision = 15878;
@@ -22061,15 +22093,15 @@
     sha512.run = "8797c7e70f1c81330b68b6c386116b0caf2c350a2b75724d796f0ab7380a2ea4cb2ae293ac3e6b941887b30faa2b73775c2bfce7c674ee98c4256a23231443b0";
   };
   getmap = {
-    revision = 50589;
+    revision = 75447;
     shortdesc = "Download OpenStreetMap maps for use in documents";
-    sha512.doc = "bb55c60ec958182aaaa6dfc292a06fbad8a0ebdcb56a6799f1358ad2009bcb72b06611672219c5e9bd6d7cb4db76c4fa030be5e06f9bb38d04fa6744f8bca330";
+    sha512.doc = "70c9de8313623259fb86e87097c2b05840edff35293bf6910ffa98b543ca662d3cd38176180fed2c9b37f71b9cceadd90097e49ed35f251baa256bbe5d0ffbb6";
     scriptExts = [
       "lua"
     ];
     license = [ "lppl13c" ];
     version = "1.11";
-    sha512.run = "e5287152442820e20087b45c50a750af621e71e2175cd6790231d81e1f338e50aa75f29d9fbc31c2e5802229c8f15c4e0c7769d0513f1d1b0bafc96a8a3b120f";
+    sha512.run = "44bf0b0526ccab78a89651206055d2d367f683d9202421327e43eafe30a23fecaaf125f411d93907d47defc15bbbf2970f704bdf192c6bfb9f210a95680d6e36";
   };
   getmap.binfiles = [
     "getmapdl"
@@ -23945,6 +23977,16 @@
     version = "1.2";
     sha512.run = "aae7ea67ea2aa73808f440a36173a52394b916b1d4e9c60476085db6e986c1721af6ff31b97ec360577a6210a8e6627b7051d82707f73b5dc7bc392968798eaf";
   };
+  hideproofs = {
+    revision = 75514;
+    shortdesc = "Defines an a starred proof environment that hides proofs in draft mode";
+    stripPrefix = 0;
+    sha512.doc = "921fd0abbe29def804c47091c38eddc3b22bd25c2b98f7de3a47a52beefbb9542826e3159d72820b5e3653ccf4b3b8fb0699cf1dca28e00fe23de3de9d0513e7";
+    sha512.source = "81ff1250595efebb562a1f993259cf8a4f2ec4673e1e2e560af7303e42d924a8d4bbe757f66adf43528d20c2f055cf8d4e638cf70fd5a96d938178c00b6884f7";
+    license = [ "lppl13c" ];
+    version = "1.0";
+    sha512.run = "96ea1e341d8729055665af6735d117c5e4dd568c022cfe76b91e0419d812b483072d6f8127600fedb0f550c83272f5f2c635ce8ef6ec71991d8851156272872a";
+  };
   highlightlatex = {
     revision = 58392;
     shortdesc = "Syntax highlighting for LaTeX";
@@ -24476,13 +24518,13 @@
     sha512.run = "addf9ef94f61eb1516b6a3ef1bc7653b83133f2d4df5eb9d178f859a411d0dd8bc3c1b14b5657396860813069b32d78e78a6b26d88e546c011628e47a878ff5e";
   };
   hypdestopt = {
-    revision = 71991;
+    revision = 75593;
     shortdesc = "Hyperref destination optimizer";
     stripPrefix = 0;
-    sha512.doc = "b7da33a7373995380d63fcd08ae40df387b4fa9b926f5ad85a178203ffe0b04385b20758474a47e74e5e87d5eb2f5ac8529bb535679f5b9936d789b864bc25aa";
+    sha512.doc = "a53d1077baf8d7596e1fa43b4d06762c92f3ceaee18b0a11a1420f9d7f8731d3542da84ad9abc2803521158f8f0e5fe551dcaedd02c255a5f83974ee3b1a51c9";
     license = [ "lppl13c" ];
-    version = "2.8";
-    sha512.run = "d5b72ac28b8771b35e83beb13761a91722925547dc503ea3822737384a3f0adf62c13ed8e8ae0045d60ba9231bf51c32a638c7c6d7081f712c05abcdb1d3f0eb";
+    version = "2.9";
+    sha512.run = "3e35e2581c86acb640a81a97f165bf64b4e23d416fc71ea2f993cb4f719f2285a115851bb09fe62b8daec7fcdd1d0dc5c484d32d9dc885111f05437e46ee4603";
   };
   hypdoc = {
     revision = 68661;
@@ -24533,7 +24575,7 @@
     sha512.run = "0a803b9e7d23d364122869a89a6f181132f00b54d39f677a9d9471c336c933ba0e743fa4100636a6d3e929714a8896ce964e7614800c675ab9df7cce7e6d732c";
   };
   hyperref = {
-    revision = 75281;
+    revision = 75562;
     shortdesc = "Extensive support for hypertext in LaTeX";
     stripPrefix = 0;
     deps = [
@@ -24559,11 +24601,11 @@
       "url"
       "zapfding"
     ];
-    sha512.doc = "fe58d898b8f64b335afe20e921062368d342df157c8f02e8e0f2988a7c35f9a032ac5491ab8c9074ace6b405eec8f313383608fd2ecf23b716a3635cf2185fb5";
-    sha512.source = "d48818bea8297384b8da2d52e726d8705eaf00227f7573a061462bc2c40a36155d5a7561b9e720b6ff01118583580da2b2f8cf7699bc7af5c527768e42bf1e30";
+    sha512.doc = "3f5d6d9309e9d978770791b704259e31c08c126d36c0f4cc34f2f959638428525632000800f4e470d65fea65adb46241b588ecb841455b6f02a4e22ebabe0f08";
+    sha512.source = "68ee04f131b02362feee00e5c4b7a5730f8be83e072afdee6c47fa3c08250b6bf8b24e1bba040fdf57a93b17a8efe71984787c0ea94df7456f2e60c74b41bda5";
     license = [ "lppl13c" ];
-    version = "7.01m";
-    sha512.run = "aa0391fda086f9323cfcc58875e678dcedbb4f8bcf84a804cc4ead5eec0161863faa2806112057605f70558f8fc8a77458cf945f7a2d40cb7d783fdcad18c554";
+    version = "7.01n";
+    sha512.run = "b639e17883d066988ee53fb3f12a7e4b63a3370a952348d8d27045f01fb320ff30f72fdefd11ef5e4c634b7a8139bf134b4eea46e968a8995635d2f0619e2bd0";
   };
   hyperxmp = {
     revision = 70694;
@@ -25944,7 +25986,7 @@
     sha512.run = "bce8aecb7e255cfacb55c828c6812adab731ab05b09dfe8f8e1a3b7d78c65f6f78761248096fc2a4071bccfb578fc02eef580f3d1679620fc3bbb674e4382c37";
   };
   hyphen-spanish = {
-    revision = 73410;
+    revision = 75447;
     shortdesc = "Spanish hyphenation patterns.";
     stripPrefix = 0;
     deps = [
@@ -25962,11 +26004,11 @@
         file_exceptions = "";
       }
     ];
-    sha512.doc = "eb795847f91364939266b7510a74d94e4f2fcf1d7d240f76d42b6d9563694d136fe76d38d17ae47022e9bc6d7759880ecc24a352923ad390d931c3008de1529a";
-    sha512.source = "9cc8d47583fe8920619e3e4cb0aad983c8e3be2a16593e8fda9e262c16d9f7cf8eb06f8bd7f38ae0c5af069362e6d24e7e93a930ce02d672c072e91c24aaa4da";
+    sha512.doc = "7613bcd569e7f9bce912973895246de8ebc6d9e22b1b647714c0b7d1ef237ef3957de105b6dc891e52c50abb0da5c1673e2f1a7089618d87cdbcf24575a01c42";
+    sha512.source = "a898bb71058a7f662c2319e36b0c1ad1bf7072c617adadb4a4901ae64d385e6b4e6df54596379a2eba08a4892b8791033f7fa597ef8cc3566e49664ab6fcafb1";
     license = [ "mit" ];
     version = "5.0";
-    sha512.run = "8c5c66d08aab66674c27750f3d123644299b3e1b0316b15c72b90962e3de668034cfe1770244f53cb6ef51a4e31e8511e6f448ea6977875c5a9339da854dc761";
+    sha512.run = "0e26e27eaa3fb373c93d7965d2e534d17e18b725c5b2c15fed13759fc6fbd625917e24fcd86e5124db92eef7f53df0caf865833d71d7419949cfdc60b53742d9";
   };
   hyphen-swedish = {
     revision = 73410;
@@ -27767,13 +27809,13 @@
     sha512.run = "ddce34a9fdab11635a7d279b065954041de8a74ec4f00f25779f2b5cd55cf940d68f127a8c31486a93a9e0295d87e8cdc4416d135125bb6c668780b7f69ad0e8";
   };
   jsonparse = {
-    revision = 75335;
+    revision = 75660;
     shortdesc = "Parse, store and access JSON data in LaTeX documents";
     stripPrefix = 0;
-    sha512.doc = "6f2dc4f13ae8d9d0bde252d45e558d7157f29ef12a80fce6586d9085708b61c42ee15c8ccabc7e2ef8f058b2f88efe98a2aa53fb1f7cf43ce29ce9ede419f189";
+    sha512.doc = "52144e1d90de782f1cbb7daed69067effcc1982daad2d44b13dbd9493f3ca01c87d10d2e494d8582fba7b00de7bd85d2d7c0fa01389a057c275b968a4d4b2d9f";
     license = [ "lppl13c" ];
-    version = "1.6.1";
-    sha512.run = "d0c082e7a8da669bfe1a4b79b2ed049342788d76dc156f129dc04fc6f1128903b658d92c6554877cf6c3e5a88e941f4e88cd211aa26150c6795c9b5a3bbd1977";
+    version = "1.6.3";
+    sha512.run = "42d7eab1c6eff484df34a15f942774ded414be2f5c96b28515136f4d01f519234367ae5c02775c38cfea4c95e8b5eeb97f00a702d7c7460312cae20aceb577ee";
   };
   juliamono = {
     revision = 75211;
@@ -28121,13 +28163,13 @@
     sha512.run = "e04e13e23b3342686078c2278d3b6f7c8678d99acda197f50296ade3dd91bc4316323a669efd7238fd246c60f169c694677252601a81d9e23b49a1e37049c93a";
   };
   keytheorems = {
-    revision = 75264;
+    revision = 75561;
     shortdesc = "An l3keys interface to amsthm";
     stripPrefix = 0;
-    sha512.doc = "901c21d459dccc2f45def5d34350b4cad8d1a2756a00607d1704a63c270a7d6b6d1f59679505cbafa09cabb4fa3347e8601b9614f5f98e7cf79d2b21a151713e";
+    sha512.doc = "e0928437cad62f397a30f198cf2e0916e822b47a5dcfa550ac121607f6d038945dfec7c36c3e73c07bdc45c57f87ef08d1122cfbd55fbed5ce0803dde06f0833";
     license = [ "lppl13c" ];
-    version = "0.2.7";
-    sha512.run = "c7831d1a2968b906007996d5fffb1a8597bc7e9fdf4fb34bafe87e242d956e378689062a3f3ef24dc6d9659d12095e86e19ab94fc692ddf8da598108602bcae5";
+    version = "0.3.0";
+    sha512.run = "8309e4b61d7481cec482b46094ddc723c9f6db386c8dd40f9e8fda424030f824a80fcc7d0ed6d55f9282a20076dfeee47834cacbd0fcbdc6f9791e072a3f5ac2";
   };
   keyval2e = {
     revision = 23698;
@@ -28284,7 +28326,7 @@
     sha512.run = "68aa7ea875f46a4c1d1bbf29d4abb77f4ec729242fab41f3e79caf95a925a076ec3d37ce7d98b44aecaaf9edce541d1673780238786b36cee0621acf4212a1ef";
   };
   koma-script = {
-    revision = 75378;
+    revision = 75394;
     shortdesc = "A bundle of versatile classes and packages";
     stripPrefix = 0;
     deps = [
@@ -28292,8 +28334,8 @@
       "xpatch"
     ];
     license = [ "lppl13c" ];
-    version = "3.44";
-    sha512.run = "bf0102b077aff1cd5841c0926b9cfbc8027f7003d13a8cb1e8f9c4fd7851a86b16b043e35b1cc9bad81d199154360d10c2cd85d1deaede9a336449e64667e098";
+    version = "3.45";
+    sha512.run = "40e2974d694a8613b06631e35bb8b1478e9228ed5a698102818a64c86bb5d2cbc802c3dc1ee37dfcad7e1bf3357da93ad494d1cdc1fec14daf4d85f8e42dd17c";
   };
   koma-script-examples = {
     revision = 63833;
@@ -28391,13 +28433,13 @@
     "ttf2kotexfont"
   ];
   kpathsea = {
-    revision = 73918;
+    revision = 75425;
     shortdesc = "Path searching library for TeX-related files";
-    sha512.doc = "808a3a11aaa6890d76ee5edb22cc9b219c55c85d0396d9631c5f21fab5412636f57606c3d2f690de320e1851d50d694b7da350204f50077da0aecf9b3bcca725";
+    sha512.doc = "5ff7a565a2dcf5d8e1bd6c58029ea8a97484e1db5664bf54f00a29dc9258af6acba1bba5c061b6aa903d278b40e74a55519fbbf8d18c086f08e1fb6bad60e660";
     hasManpages = true;
     hasInfo = true;
     license = [ "lgpl21" ];
-    sha512.run = "d19b3d4c3873b421628d9b614c77d0417737c312e739261afeca6eba9655f95826772a119df75c1fe07a7ca084e99c6fb4448ac3d3b095ae85915089e1de5e09";
+    sha512.run = "77af79f31614f265ac43611b18b4ed35da0ada30263f78e7b23c434538e1c67fd1fdd1693c89ea5d53fb2964b7e4eece713e28e6a2d50ff2a2a63e1e20165f34";
   };
   kpathsea.binfiles = [
     "kpseaccess"
@@ -28584,22 +28626,22 @@
     version = "1.1";
   };
   l3backend = {
-    revision = 75045;
+    revision = 75628;
     shortdesc = "LaTeX3 backend drivers";
     stripPrefix = 0;
-    sha512.doc = "67d47f9fd9bd7d0545c1214d1e19b0e337686e57d38224341514850e64fd99141df4645c76273e4641dffbf0b7e5d533670d93eed8ec8071839c9762c3c05ffd";
-    sha512.source = "3a8035b1bad829a29ba30554067215bc3bf75b4bb456e284afc9aa5e75986c07f8c60d23f0ccfe13eb85b5cb48592bff49f0f2587c926945a8886eb3c2ab6e46";
+    sha512.doc = "d7aff8b14ba1b57e08696c5d9d5274e14b59816ae8d9fb6ba5de8ecde04d353c20bf9e7e6a4c70d12e5a9a5bafb03016b1b8e20b72b58bc8c3a40276e6b532f1";
+    sha512.source = "0aedbe26f2d4c87309f053807fe8dc3b84482718c5cfbee9b31b14d793bf7fa5b6d57c15698676b1d735a8c613cebe14ace5f6c7b4914fbc3de3ecc4d07b579f";
     license = [ "lppl13c" ];
-    sha512.run = "433b2e0a485fb84515a594c6ecd11f396c11c9dbe0662b9b6892b75dc67e5579396445e98c68167d1f04de92d0d209e67a1ff96e40dd96fcc8dff4403c1aa643";
+    sha512.run = "16f4b43d9dda81e3693af6d4b8921bcad840a0e804b84a2213115685fb92e62727f92f70c172cb0e346ec7f79500e6d704bfff1d6aa2eb0a1aa930a2b2b855ad";
   };
   l3backend-dev = {
-    revision = 74956;
+    revision = 75463;
     shortdesc = "LaTeX3 backend drivers (dev)";
     stripPrefix = 0;
-    sha512.doc = "a624852b26a39cb05a1e98a95288bcee2b5c305d3cca1af5e21f30b3f6fba018426a274aed5c2ea759cf3db4fecb663783f480e3decb3c288477741d683a8550";
-    sha512.source = "f1af959978c8485880bf910875c5264ed5391d78a321544d7566af931d58cb98eb4b38767cc37a2f9c993f6265d6dad08f8b3d2ed1942f7775577ddd2dbdbc04";
+    sha512.doc = "030163c1021ac84c8044df7949da6376e7d87a0f8f3403ec16105bb88e4db434b59d76c8cc16243fc60e426ae8fb288019b97cc3b883174d1a0314558b0a87c3";
+    sha512.source = "a0a1bb812fbbb88050eb2ea617c9b161133d594a993cdffbbecc4ff44529dbeceb6b14f16d941ef5b41429c518d2929f906600ae2b7ec9ebf7dd8213872c8cde";
     license = [ "lppl13c" ];
-    sha512.run = "7df64828e797d1ccca2ab53446c3c74f7144e2b9c6f58e2039edfb8e7e21ae884cabf983951872f1f21a4852fb5cfe5bcb577085271ccd968bc5c8abd77cdbb4";
+    sha512.run = "1c0e8e34954a0f63aa03f9765bf6a9224d5d72444764c4bf0ecb43dc44cb6b60b175344328544bd65181eab5f63cc16daa094048f69cee3c42dc66b93043b200";
   };
   l3build = {
     revision = 75155;
@@ -28632,28 +28674,28 @@
     sha512.run = "30813fc3c426a3f7993faa4875b495e579d18f7cb14bffd729250251870cb37faa1f2e663877283139389a8404ba808b9f362f995c3965e42f1a3b9a99253a8e";
   };
   l3kernel = {
-    revision = 75374;
+    revision = 75627;
     shortdesc = "LaTeX3 programming conventions";
     stripPrefix = 0;
     deps = [
       "l3backend"
     ];
-    sha512.doc = "894930b272dc33bb73dbb17b8bd5201ded702e436dd05bf1c6628b1a916e2075619969dd642b12c26fb98689068da33350d53f35ffdd791080e79c90fa354c62";
-    sha512.source = "4c11541355fe3e22f2171f0da81425e8082f77ed308ebd942579e10d42e4fd53d72e1b413e885add8a5c07700f86277b3cda4420465a69b7ed99309419ee9cbf";
+    sha512.doc = "6f20bc2b39e20ec0cca5b7d5b407d08928be8573174e5bd851cc7cab580ae9faba9b6c2d5eecc936a9cd7a2123fae21aaf953443e57e26266bbf81ccb177af84";
+    sha512.source = "9443d40c83b171f0310e2f04147c7c54d4b8c2b6ad326a0f42f2ed955472aeb8c08f817e7d31eb077830dd2677d7877a70ee5ecc9014224ab9616bfe6ef57a34";
     license = [ "lppl13c" ];
-    sha512.run = "c2699992f04a5eee965fe9d3593db1e804884186de4e44d0c3bd35ebe0c98edfe4ea302604cfb65222abf555455aa015227b7802e691e9fd71ee49a38c37c1c1";
+    sha512.run = "a69206da3b26a6d416c5146e635ce86140f80c4cf31dd5a405fc32e718029c3d7068c0d25ade1c398d68c5e4bd2ca28c2becd528ef3f87cab13b2d2740774cfb";
   };
   l3kernel-dev = {
-    revision = 75322;
+    revision = 75655;
     shortdesc = "Development pre-release of l3kernel";
     stripPrefix = 0;
     deps = [
       "l3backend-dev"
     ];
-    sha512.doc = "bfb279c516a3e550a7baf89f88d587815a9b4b84f017f22d2a11a414693662833f18f3a64da8b9c924bb9cc42c27bc4a53ef4dd0b432437ad5340a31174cb02c";
-    sha512.source = "994e0f7216f1583e777b231425a5f9969a86ce3f20f5f9f537fed082c3b30ff182e56c809f56b0a92ea7e69c94e221b1dd5ed9ba3e8d6f7deccdd63279925b0e";
+    sha512.doc = "efe62475eb7ad7dc2c81254abceae842c2d40039d55b745a52a34615025d29cb9a0817db4fd31801b6ec3fc08e40d29d9cde1c58888246baaef7d100b098e737";
+    sha512.source = "fac1f688d323b73d68bbc184f036544c50f4cbb3cf50c5b47f8d4f1209324296e76499c0b370ced1a9a53e2d7e9b9876a3057f1d79ee026d7e331d742de31bcd";
     license = [ "lppl13c" ];
-    sha512.run = "b75bba7276dec28ea9fa66a8c41dc48cfc6f00bedb7169f29c21859d632f283da969b0a4a09771411a89e04b9dad140f2fbc26a5757c6b76ab06840f6ee1f1e2";
+    sha512.run = "09c65125271c7030f880959f49be9244deb8ab84990673f30750278d3aa8dd30416a2672e11b3a91c905d2f48d8e6499e529a90da493717ac38e25221f3debfe";
   };
   l3packages = {
     revision = 72128;
@@ -28841,23 +28883,23 @@
     sha512.run = "f4d30e327704b32afe1bcb81023a247095203a9b47357f9a6dc4b631f4bb669255ba899cf1c8378b42ebd16f2608d8a649a0999f26e3d05c963eced1cc955ee2";
   };
   lastpage = {
-    revision = 73639;
+    revision = 75414;
     shortdesc = "Reference last page for Page N of M type footers";
     stripPrefix = 0;
-    sha512.doc = "503914f54bb3fc6082c78e166da8fd7e529f12152e22c3cab74ee21cd650888b1e3c165da672bf55661dde063f942738651274aa0247d8f8af5170bab12ba4b2";
-    sha512.source = "cf63acbcd05e669d86866a1f1c3da8f99f4cab8952e6e6796321a7f985a9db4c347ccdfd82d090e647d2f2934341a7b1daeebd1649095e3aea38e3ddd514a359";
+    sha512.doc = "2e76bee9824429ea90fa2d85e7d6b176694bf8173760df9707e8b41f25641e6b940df438645a99d744505cfd31e50614e62372e89fe34eb774a69a5801c6e0fd";
+    sha512.source = "f9dfca46e7c995015c0d1a2f109649ff1bd1d9fd8c28eaec41ac96ba2a34db164baf44c137b60c1fb6db9d623686d36de15b012f081412ff38c96901ab9a8e13";
     license = [ "lppl13c" ];
-    version = "2.1e";
-    sha512.run = "be7b86c7fc00aab5df8df8f2403eb9f71a5d5055fb7f904f87eb8d79e278d0fa37021d08156bda7c1c7fa69fb2a8ff414212f19e82f1fe7320c470cefe687028";
+    version = "2.1g";
+    sha512.run = "278d44ec0278654987e4e42a6841cf423cb26d256870d3ddeafbd12480f49c975ac7d7f4def48643f346965e51915717d75b1d5a53f2855cc3acf3afec120367";
   };
   latex = {
-    revision = 75374;
+    revision = 75474;
     shortdesc = "A TeX macro package that defines LaTeX";
     stripPrefix = 0;
-    sha512.doc = "2b1ab3d071cb941f7c39d4ffaf12a4d5dd0fe773384f40d6eaec54cbcb4f0ecad0e4b410745feff1a4f1d9e78c4be8f72af66fecc1f3fe1c28cfeda9acc68399";
-    sha512.source = "4ab69ed5deef1323f9ab07d63ed198b955f767e1873a47e414a32cfb81c2de59475c134798e5c35610bed6c97128a407120bad370d8d4af3f303aaf970c21704";
+    sha512.doc = "469b002797242ac8b87791cb6afeb86aa2384075b96a14727d43d1bdda164a6516d5cc60e006fab89c86dfe2189906542cbf9550487f8aed50efde54a2750855";
+    sha512.source = "ffe2be438ece5411f0d6b6430d3f6e7a73366e923515987ea8acb334676a5830babae34f91ab1e1e2646a5dc55f9dca790899a930848db6d01581c6092236062";
     license = [ "lppl13c" ];
-    sha512.run = "75ab07f76d51313d4c056e2d4a5983840f71935c96c7d1d3f30a662303233ffaaa3d4276079576e0a1537df0880d451987f70f8c91a94af48fd7f9f666d12a8c";
+    sha512.run = "c75da273bbc707caf254640ad3984314e1527ce721a0e811deabadbdd0bf9ae76810cb055f1dac5b5e27675ed5a71572c8c66897d89657da3507bd4dba7feb78";
   };
   latex-amsmath-dev = {
     revision = 75379;
@@ -29560,13 +29602,13 @@
     "latexindent"
   ];
   latexmk = {
-    revision = 73224;
+    revision = 75540;
     shortdesc = "Fully automated LaTeX document generation";
-    sha512.doc = "010125ee3ff82594873cc447a9a23ad6e62afc5c2bc7828ee2fe5e23f03c475911902b843e7ae2817272c9a622a0bcfd3bae8c8aa671910714f010b6296c20bb";
+    sha512.doc = "515c961ece1de2bee84fe45a8b3333cf9b142203981d9430b447c319c127fc861d20ccb191021207f1fb7aa4bc223ad969ac4bebb39d0ffc2f88669e457098c9";
     hasManpages = true;
     license = [ "gpl2Only" ];
-    version = "4.86a";
-    sha512.run = "0614aef71d702873d6ebc7ea2ae62ff383b849a12a1f69465e8d700b822e2a3ce9f63e9175c904afa44ffd6840268de5f934f8a768ff003d760bd41671be42aa";
+    version = "4.87";
+    sha512.run = "aba6fcf53b429ca48d2dc56f647156a67c2353d811a35bb34febcbaee5725e4880fe9228bfb39a92a8994b4805731757e9d5a44639b95bf39f2a2a9c167e009c";
   };
   latexmk.binfiles = [
     "latexmk"
@@ -30057,13 +30099,13 @@
     sha512.run = "234dc32fa5b1f1c7a974444b264a1c258b7a12e1658f45146135d3f75ea8e94b4860282da79b5cdeb587c65f12d7476006d8546505c2842c306be72f51ee21df";
   };
   libertinus-otf = {
-    revision = 68333;
+    revision = 75637;
     shortdesc = "Support for Libertinus OpenType";
     stripPrefix = 0;
-    sha512.doc = "e708bc00e33f6cbdb1b21b1f62e968896f373301b8a3662fa32016c30bf913831d14258b9e1ceef3da39fc468dfabe0f9e4ff6f8b0e4357fe15bcd80c7e859bc";
+    sha512.doc = "9ede5055908b09e94e6e20bc172caf7f397fafdbc77595af32579e889dd17080a3fa3c9e19a9ca06fe154c849f291e1ee9ba7810a13b45a00f3771971f740a88";
     license = [ "lppl13c" ];
-    version = "0.32";
-    sha512.run = "74e8f653e1bfd28b11932b0a5e524e823dbc1759566a3a6fd3d74b854f40df7a78b5dd3845e2b8e217fe9608cdb116d1216a3139e21d4498bccf62b8d8e42742";
+    version = "0.33";
+    sha512.run = "43e7a25de1867d4656765d06f347d0dda3912356cdb0e6ec1516e96ca61b37d4d851bbeded3307a778eef6a9c713ac069606299b2d4dd49d24575de2e7ce7a73";
   };
   libertinus-type1 = {
     revision = 73445;
@@ -30355,17 +30397,17 @@
     sha512.run = "6bf94e8910ae03314a3ff55157e52586b5f2550c2aaca1a8989b1f02400c87363c74e00658ee953c13a44dd69cb253bda6128e66a96b865e6169310165a7f9e4";
   };
   linguistix = {
-    revision = 75352;
+    revision = 75546;
     shortdesc = "Enhanced support for linguistics";
     stripPrefix = 0;
-    sha512.doc = "8733e4eae0faf9ef87280cf6e6e8d226284fbb6b164b163de305ca6a5a3c4165000e6570b1a9fe73506c616662fa8070c3b14a04f63ee82c20f7a1c7f42108f5";
-    sha512.source = "2bd7fe617fb551bf3f700bcb190618357c33e5f38078335eb3439f7aab6a501d1d2069ecae88d381b32e520dbc60bb664cc14b0cb26acc6aaf2bc1a9769c88e3";
+    sha512.doc = "f0a4c6573def67a0ccd706e95a896b1bde27269ab310909a7443b63595ec0413c3979b4222b77049fffa7eba0ea2fcad73c91d4238e5c939b5dd8d2db4281816";
+    sha512.source = "34cebf3a187abdc3ec152692f2078fe308bd71ada7220f5366eed035f47e0968967d90bc7b2bebc1e157f48af4df55877d19f7d25aae7ac6c0e93846b8081619";
     license = [
       "gpl3Plus"
       "fdl13Only"
     ];
-    version = "0.2";
-    sha512.run = "a5d95d370dc23fc00efbef74ebd57216aeb4fec843dda00feee85b27d4dc5a25272558e221560e0365efebf6a1667a67301dcb511afa9e3e1c633a429cbe937c";
+    version = "0.5a";
+    sha512.run = "e765aec91c8394e0b384fe24bdb400920000460e567054c56f970af514f098eb278c420e7380fea151958d437ad28866674c9f38aa157d842e9e3daf085583f6";
   };
   linop = {
     revision = 41304;
@@ -30536,6 +30578,16 @@
     version = "1.0";
     sha512.run = "e97da4e9046fbd60ac2b22bc3753db7a75b5b6aeeb6c37293c5dd1e4e8fffd18b32818b9038b816a405033ff74d9c19ec2443b0169721656af687f1c5d62cf9d";
   };
+  liturgy-cw = {
+    revision = 75384;
+    shortdesc = "Create Common Worship style documents";
+    stripPrefix = 0;
+    sha512.doc = "d2d1523ef6fe380d398c2ab6fcc7f05256364689ed9a2251191c37b874d2f4736ac794b683fb2b9e92fcbfda899b115a409f34af754542ca94ab42a8a18f2ae6";
+    sha512.source = "f14d55ff9d218e3283a84187c2f56dc1f8a3e57e241ed41b70b1a4d15d1af2a191b78af065398d4aef0b59d125f2f464042d66ccc88c077a3a8dd689fc2dbbd7";
+    license = [ "lppl13c" ];
+    version = "0.2";
+    sha512.run = "db6b18469a075b7dfc61b3a28d5c816308a292c4e755a558bb89842bd3bf77c68a27363bab79cde354896c0c0de985f77e33d7b66446d2ae90bdbed73c105ed2";
+  };
   lkproof = {
     revision = 20021;
     shortdesc = "LK Proof figure macros";
@@ -30812,13 +30864,13 @@
     sha512.run = "60ee6999e43ba9082c5a283dac5a930c9075b24f6bc7cd3f719b0336b01dfcb17fb2d5e3c82b9f1636c9bb3e6c923607a3d9237d08fbaf17bbfc1196d0a75281";
   };
   lparse = {
-    revision = 65693;
+    revision = 75547;
     shortdesc = "A Lua module for parsing key-value options";
     stripPrefix = 0;
-    sha512.doc = "0c08dc7cf19169e33ad0c4695dbc2a5ba6f16bb328879d2ab9ffe3cfedccaf65499ec0865783947a7db873b20f573e4443368d39d5ad7ef959b3f24770ec9c72";
+    sha512.doc = "e8e36e91d322361c2f93c9a774d20d0ba3003caf804bda7ddd01e12ce09038f514a08930c7ca4ba45ace3341312f228a74034318816c51f1ccc8caa6dc858acd";
     license = [ "lppl13c" ];
-    version = "0.1.0";
-    sha512.run = "a5f16ff6e4b9ad5ba247205952a1a2b6ec26ea3f307e7e61527b8c9aad860b0d3cffa4166a4fcde56b2d54f3ae1f22bb33bb892c90f896015b0fa4cfc73a13f7";
+    version = "0.2.0";
+    sha512.run = "e83dd91741cbecbfac3c8f2d748c6482a7953aa0c633621035d063864ee35d076b8a873ac1bbf19c855ea94da4052f21eef122b53c0b49784ea5417976d79366";
   };
   lpform = {
     revision = 36918;
@@ -31110,14 +31162,14 @@
     sha512.run = "9a3137a56952d18f41337f3ea1412180d6a0d7732178fe4855d23647d01648ddefd57859f786534c5bf39cb622da11e113a028135429ca38e6ea3bcfde41b5ca";
   };
   lt3luabridge = {
-    revision = 73139;
+    revision = 75607;
     shortdesc = "Execute Lua code in any TeX engine that exposes the shell";
     stripPrefix = 0;
-    sha512.doc = "27593cca35c0e2d02a9039958499a36982d2435d77fbd415d79411a93742f21290df7e39e12331d079f3039a8f1940f1157ee87bb45c86229d77eb81062510e6";
-    sha512.source = "eb41165c4fc6fa41e3847ffc639fb632d9afb4f349caf8ef57073dd12db53bad63d3c5a49533ca0c658fef9aa6a548f841f25172cac293e6dcb228eca72019c1";
+    sha512.doc = "49b21a50838e40deff4b1d9c6595b1dd925b6d96d01dc7b48d0122c03231590826b9276ea9f3823afb313756203700c66ab870c0d0e65fa4e46e6b31069575f6";
+    sha512.source = "b0ed56d64ddf2e9fd5a3aac1724571301f36ae09d264430a3fd53c68864296dec4e1cc5049f022b343cbe50ce6282d68e937cf0277eca9b4df835ebd32773f74";
     license = [ "lppl13c" ];
-    version = "2.2.1";
-    sha512.run = "331b9f8d1e7627b54eaf55cc1593525d2acd4cef497f887b4f6c952d1821b5f23442173869988d6118b5bd56403137915304f19d7c3bd53235de90bc240a5bb9";
+    version = "2.2.2";
+    sha512.run = "928211d6784ac821e542b3c733ecb85bc8147d0d83e32a68e5e19bff3c487f45efa81385380b0e9f3bf0592d2e9b69e1b00fdcbc089af1f0a562567ffe517173";
   };
   lt3rawobjects = {
     revision = 66619;
@@ -31620,13 +31672,13 @@
     "texluajitc"
   ];
   luakeys = {
-    revision = 72484;
+    revision = 75658;
     shortdesc = "A Lua module for parsing key-value options";
     stripPrefix = 0;
-    sha512.doc = "81d9b92787b18eda2f6c1e3ddb726a5bfb4bf278719248f5f6b773752744d6bc8c64cb462051f62c5ec188c7f8fc174a10f5d96c6e207190ae708c63c3f43b77";
+    sha512.doc = "2d23399d6583bcde8e98ccaf7e038d0e3afb5f19b516a86aa2788510aa1b66dfd108f2c68ce8bc6d9c191cae42a00b9ea8b6817af58215bad7954a06ea5dd5ac";
     license = [ "lppl13c" ];
-    version = "0.15.0";
-    sha512.run = "890d271a2a569055a68f1bd47707870424fefa4256d006b4c0f657d77fa38c86365a5d407c3281ceab87c5135f76aae1255d29dbaa17bfa1de4ca579add80eb7";
+    version = "0.16.0";
+    sha512.run = "eb36e566fb8c7b44ec68117194ecdbb2c28b5d7a4d0c23deba355fbb11d6efa0fac28f0d1cd9890bef00ec1cfea4deed98b440804d63cb1d942c08ee59ce92a4";
   };
   lualatex-doc-de = {
     revision = 30474;
@@ -31708,14 +31760,14 @@
     sha512.run = "e30e6f2bef6958c2f76df6aae5ca5899b91f41fc35afdce24840e2d028222c31a0613ba3c7eef27629686137f15eac24d3b97b7e0fc33b5d91adb7b766c0279a";
   };
   luamml = {
-    revision = 74512;
+    revision = 75619;
     shortdesc = "Automatically generate MathML from LuaLaTeX math mode material";
     stripPrefix = 0;
-    sha512.doc = "f19ebb9d639c93c5d07392329a66fc7214ed8cc4b9924d095893abb6248f16418e86a807692d151570a0e55e27897dd593a1416768ddc417162dea111771ba2c";
-    sha512.source = "683749752fcd737a79b3fe476d4a1c0386741c31cbd6465dae24f09b0d8b2de3a702cfefa9856a0706d7dda9d15b27075e234909b59c2446b95595b4023ad860";
+    sha512.doc = "ad3d87a57b75166897eed6c3dd33c93583d8e21b4e0be0908e1de3d569947321414b9b179f222f5026476792f037c8dbc31fbe231cf9be6298d5b74fba1bf15d";
+    sha512.source = "6bec09aa99f7d972de29385afee8be54a91302fb1b99a3268732e37b594ab3ea1ec53647846bc8c8fc8d013c5bcc3826a7c8f205378c5847c0125a78469e0f93";
     license = [ "lppl13c" ];
-    version = "0.5.0";
-    sha512.run = "efd6340b3392aa8dc63a10fc09b79e9aad734719c9ef258ca356e562328ca279cea26c1073482175a9a52fc2cc3ee48db62fa8a9084e6d8c98ad7cee6950e4a0";
+    version = "0.6.0";
+    sha512.run = "2976e629ffe56bb7adfe19433c6ddcae1e7da45107bae73d96aa6dd50ceda574fe3b476c79025975b196634a5b9337ca86bc1d49b53bc1a8c27b388a06b0b944";
   };
   luamodulartables = {
     revision = 68893;
@@ -31863,7 +31915,7 @@
     sha512.run = "281315259a7bf7eb5ff10bd6ecc3afa4ce3dced3da5163bcb5208b593c7a9481ee5bb7efa256a34acdc5044435743c91b5b8a604aaf2c7f02d68206d01bdb81d";
   };
   luatex = {
-    revision = 73850;
+    revision = 75423;
     shortdesc = "The LuaTeX engine";
     deps = [
       "cm"
@@ -31915,10 +31967,10 @@
         ];
       }
     ];
-    sha512.doc = "9c3394a4f4ff0758b03d4d18be617f771b257083fe67b7a491a168a0b687f70b99af1e412e23c8909ea759abe99b464325fcb794ad091b8057220b2800f2b84e";
+    sha512.doc = "b93882d2f60028fe3da6dd89419c36f96bf636e61973011ba105d8caa30b0d2b2bf21ad97065a02125133d8d30c9aa05dfc368cfc28a55df6984ab1e83ce3edd";
     hasManpages = true;
     license = [ "gpl2Plus" ];
-    sha512.run = "bc05ba995bf223561d650597a8d1adff5b5815e69d13c40d47a2d45cc04234518fa969440bc56e0d6d4effc5b6afd8df1a1157d95c74702e2b66369dce35b63e";
+    sha512.run = "3053c50b3ba673a90aa30220da4a3e39ad7aae9ed2510dc68d11de9c76a49babcc3df9d02a7898c84b97970f04eb91f06ee6eaaa9659cf73cd35322443ca80d0";
   };
   luatex.binfiles = [
     "dviluatex"
@@ -31950,26 +32002,26 @@
     sha512.run = "cb187dcd0f9e454a3b9d021b802ac6f7d09c3eee68adb5da31035f5b7bb36d2938ca940505ee08c8410ee0e5e5c81ffdd21617ea5ba0e9ca7b58abb6ede3defb";
   };
   luatexja = {
-    revision = 75136;
+    revision = 75507;
     shortdesc = "Typeset Japanese with Lua(La)TeX";
     stripPrefix = 0;
     deps = [
       "luatexbase"
     ];
-    sha512.doc = "2c0f766b5f1261bbb561915f8ceaeb908c656234acecddc76a75cbc2813f6d74003a742ac0af110e6ea8fdb6da531334ebb65722000e5369255e1dc466412d07";
-    sha512.source = "481541952cf93545693e8ed51db37b866b7d12969acf3ab3552e1216d017ece9b59711a5e969276772b61acbf7a8c301b33e1c1f34717eda0673b8bbbb07297d";
+    sha512.doc = "70a51658cacbb2b0167a6df1b0b0a259ed1968285fb04515aaa57e59077772704b01f2723132878d935e1533269e23eed65f6bf2a5695708e04c61521379ae5c";
+    sha512.source = "91f969ca4c279c99c12662fc9994ab9d270a514e57355368db89c48233c18e3087f1fe8b5ec2dd1d13c6987ccd9dca14c74fac5c132559f3b292dd39a95e84e3";
     license = [ "bsd3" ];
-    version = "20250506.0";
-    sha512.run = "01d65558be9e87eed955b0925317e73338fec0fabe82585faa1f840639add5c837210ccf83140d0cb86d009d1f9c3779bb5c0e81f5dd19123aced58a62eecc4c";
+    version = "20250614.0";
+    sha512.run = "c139af3484ec9dbc2df0f3ee82e29fbd16bab0f7c3a30dcf080f5370885a7ee6b64caaafc933e01d7304b6616e6f00ba04b79628d09d0cbc87cbcea14e94c297";
   };
   luatexko = {
-    revision = 74349;
+    revision = 75508;
     shortdesc = "Typeset Korean with Lua(La)TeX";
     stripPrefix = 0;
-    sha512.doc = "5e05c6e629edb37622a28a2f4b2d1613fb0f3c838b2a4c3033ab7177b1cf6ea18294a44f6c187d1b4dc351f1aed8f617273d62e7868e42479ac458f95b07194b";
+    sha512.doc = "a3d3674ee91f6eb8c8d0908abac6991762dc5b2cc7d2f46051637cb4ad97dc5fae4b246f379b6b45e904124fb003ed9c5ccbc73fec655f8b1c3b40c63c7f6fe2";
     license = [ "lppl13c" ];
-    version = "3.8";
-    sha512.run = "21fe92a316f1be9958361761e54bf706184cbe4022a93fd67a742b6240650f2dbbd4cc9b688fe045dbad1e8deb740d8e855b08b9e1b0d63a99d8647196cffbee";
+    version = "4.0";
+    sha512.run = "65662e432e7165c4cd115136b3ab3d354de7c6ab7a4544ec94f8352ff64bfd7bcb7edfbddd441d3a7764fb83489f3b40c2029ff433e77444599d32997c107a8a";
   };
   luatextra = {
     revision = 20747;
@@ -32535,7 +32587,7 @@
     sha512.run = "4403613f0a2f27f09600a146987e90f7af57ccb6059e3904ca6d852caee2226666f91f8fea5531967f906690805f99535971bc2f17d72b587da130e6a2f5abfe";
   };
   markdown = {
-    revision = 75340;
+    revision = 75608;
     shortdesc = "Converting and rendering markdown documents inside TeX";
     deps = [
       "l3kernel"
@@ -32543,15 +32595,15 @@
       "lua-tinyyaml"
       "lua-uni-algos"
     ];
-    sha512.doc = "aa882a4bf9562ccdbacedd8913d69aa5f71dd765a04709b5ed505b7f91ca33acc77e317a94814fbd048d9ed6d833517ba2217a83c434cdfae14c42b3f3e574a3";
+    sha512.doc = "504dbc5dee8a9ccafb010e0936d2cb6f562ec6f05f18f4f06917f07e4411a7378c215ca0b5c22a995fb5d66ad3591b3fefe4e7ff2887349ece6877d3d578efaf";
     hasManpages = true;
-    sha512.source = "42c6d3539b5e1e0942feb873de4a603d87d0754b553e6255b1759b3fbb045ea7881980f6360358bb1e3f718716843a1589289ecf13fa67d27dd4da04cd83fea7";
+    sha512.source = "2d8e2e1f8d4225aac376f21edb0078ac478fc7587c3af0d18891e0fd0fec2f4f8fa754166d2d650bc85388e1c2d17bd6f21b07e0d032fbbe4572a8973de42a93";
     scriptExts = [
       "lua"
     ];
     license = [ "lppl13c" ];
-    version = "3.11.3-0-ge29029b2";
-    sha512.run = "101b7b798723d097f62c85916f7f859e92450254c3d2dbc2be3bd9028538f2abab5b97827c2fb7a080c26e5f4a11651dd0ce02a62efb2242cc2bef7b277e5742";
+    version = "3.11.4-0-g260a31e6";
+    sha512.run = "f813ea7d6fe5d043f30a165e0b3f1a98ee463a50b798e337ba58f48fd343e851efe9732f522abab671cdccf4f5dead12d8ee19316b498b3aa0dfd0992a793d13";
   };
   markdown.binfiles = [
     "markdown2tex"
@@ -32662,14 +32714,14 @@
     sha512.run = "a906a548fa4277f51fb92a79a85dd87a063ca69df99031fe3bcaef1bd6a3a95421712754c697b9e9a2fb29c32375f698734258cafbab3c8bcc8cee4bfb5cdd39";
   };
   mathastext = {
-    revision = 72671;
+    revision = 75447;
     shortdesc = "Use the text font in maths mode";
     stripPrefix = 0;
-    sha512.doc = "65625fdf88e252e7b40c18377a4c71c4d2ada8110dd8d89776827a5ccd844f667d42dac9c1613d2a447dc775d1a04156eed7092ec32416648efef46fc3a80fa4";
-    sha512.source = "488ac90aaac4e13a2f4e37026f016b24a5525a111dc72e342237761ca1a8e0b447b39d6dd7fa32dc41453e96190517e8f6679bf3e24e4c10af82fbdee21b2d58";
+    sha512.doc = "d24ab6e127db714066eca142f29c5b8728bf1ce0a54d6ddbd4b768f079fc0f96cad5bf14ec37df9a40c9e6cda2f7b14e424b8adaeaade1037136114182e23be3";
+    sha512.source = "7678b18461b996cc89ea179c974351506250f8132616e412e99baebab6c85a0da93d609db54f0bc7813a6748f48533cd9078e153d46745606d95bded2c17fa18";
     license = [ "lppl13c" ];
     version = "1.4e";
-    sha512.run = "ab59c85a6a83b2a6dc3354308194d26c8437a37007b87c7cca40b531ffaa1f98000c41a58fb5fb04ee1a98259a7f2f3178963cc43dfbbb3bd84a3a99e3dd78d0";
+    sha512.run = "0e63d628d1310bb7031e6d157b9df20ee37ee589469ff26588026808e1424909727bb94052eee246b54ba2dfd7c0bf22a48c7a89b5301ce3f85e4315a19bfe7d";
   };
   mathcommand = {
     revision = 59512;
@@ -32749,14 +32801,14 @@
     sha512.run = "1cdde593399642bdebedba3bf943d5816f2d3fb457679f511c44360f34d808607b2c8c0d9418ab7f586347dce4078465cd631297b180360852ae621a1213deca";
   };
   mathfont = {
-    revision = 74846;
+    revision = 75413;
     shortdesc = "Use TrueType and OpenType fonts in math mode";
     stripPrefix = 0;
-    sha512.doc = "3856783681b22253746fa1a95787a95aa80bc494c6f42bdcf7cb5b37420b53e3fc489d74e3fe05b3e739865dfba106d6d026eb020b18d181b9651ca058dd74e1";
-    sha512.source = "501ac0a899d50f1f495c0d70c6a358ebbc3091a0be08069e72b2c8e02b70659678455490c1969edbab0c9e4359c1a31c66566f42a16cb6f047e5d190a4ac3490";
+    sha512.doc = "c7f6f34480d71e3223916d6f80a254a276a2c40c8b8881f07b8532a89a2a65bf7aae3ce3cbd7bc0b612211148ed27b4faf1fd0fe02e907fae1fdd50926adcdef";
+    sha512.source = "cd67404dfb917ab0b19c1470d3d800d98337fb66fb14eb3bf8d2b58fa9008607908de6f33d2150d0b6ed49a74e1752fe31d8ece27851e6178abd9f23a52ad6a6";
     license = [ "lppl13c" ];
-    version = "2.4";
-    sha512.run = "d71307ba6547f1c385856064d4d27240d77b051fff1cca2fc3687c80d310705c40e715056fcfa84a002af3373c865b9a971e367e5b4dd457bb0d596b4d7e7c23";
+    version = "2.4a";
+    sha512.run = "d061e3ae47dee99cfb31bb04ee8f411583740984d905f874f0947128ad3cc121f261cbf4a4ff51a92cae822fb1172bf8f2aa7d435aae7024acadf88fbce81d26";
   };
   mathgreeks = {
     revision = 71248;
@@ -32934,13 +32986,13 @@
     sha512.run = "3c75869bd0e65798fa451d971ff441f3a42daa0647c31458631c388cd14cbb36fe4f4dc9178e59fdb307de590d201e8716b1a86dc9b995aa184090cbdc95c9d2";
   };
   mcf2graph = {
-    revision = 75368;
+    revision = 75645;
     shortdesc = "Draw chemical structure diagrams with MetaPost";
     stripPrefix = 0;
-    sha512.doc = "d773ca0cfb2eb3409b7388a81cb19ea3c1f186885fa21f8d506590604b56f7cb3d7705da348aa4fcd56533f1ff25b6aa61127cf41d6fd649aca8a98afb630eca";
+    sha512.doc = "3cd4985c9a3d4d1a1a4000a53355963dc1297164341c62dc9482a09629e2026e79064d0e817436189f34a687ae66ddc9619c5e88ceb2bca3959200319f86a9af";
     license = [ "mit" ];
-    version = "5.20";
-    sha512.run = "0290590fe6d5dd9664e421b1bba8dc0e96674473236b56573a6dbe51ad48326c644e160ee763de227011214379adeb66f2084379f74d49ae423ff29aaa964818";
+    version = "5.24";
+    sha512.run = "9bbdbecc127a9180ad89a1b327eabeeb69eda97eaa27b3ac9263ea16b94dc344c0701cb1c915c32add252e872a008fc41302d1076264abf842a0526a76efe8df";
   };
   mcite = {
     revision = 18173;
@@ -33041,14 +33093,14 @@
     sha512.run = "b5f9ffdd5fa9c28b2d4fa71bf7e6b207ca1632d98ee7a9018f2eb84cc602edcb6434917c2cacd2bd51b7f34c893c099e94e9518905700218f03da224a3df2fbc";
   };
   media9 = {
-    revision = 72299;
+    revision = 75597;
     shortdesc = "Multimedia inclusion package with Adobe Reader-9/X compatibility";
     stripPrefix = 0;
-    sha512.doc = "6fd0273d06f2acc4024ec7b57e7bde52217766356382b78c7dadeb58d1f5ea5740122b2555f9dc36d9f8d19b5310bb2d9609025255c93b172a2a57d867ee783e";
-    sha512.source = "cc80cca9fde3c9000c5bc2b552f06959c126edb1c5bd7a410f8122f8a9f31d0abe21817b371e42bb1d0cd5824fc3e900cf81ff0effc66f7caabe308d5135245e";
+    sha512.doc = "6f942ff471fdfc0e73390f1ed734f18ab66e5631c1750a0efd80ae975525bcaeebd176ad724429d8098f595ec822972ac1642e6bdef89a8374547430ceb1729c";
+    sha512.source = "3285ccf46bfc4e59b255b06a4d596469273120d498df0e1318a17956d5e04b286ef6d6b7c098180c2c5b5b6d8203c31e57f1717e4b8f7746bb29ecfb69d005ef";
     license = [ "lppl13c" ];
-    version = "1.29";
-    sha512.run = "9d9a8dab4404879fe2ecab5565e6748b6f1683adddbf76c10350018add8bebf49e6600517d6c3216ec0e9a395ea7882fd36a3c3ea647f089bb1e9576ccc949b5";
+    version = "1.30";
+    sha512.run = "14fb246139c1319270ae41a99d4a8a714711214ed0fd168cf36c2e6f7e4d53bf6d63f345da6f00ad6e4c4fda95ee6b5055fa2541da49a21d4bc8540ccbe6877f";
   };
   medmath = {
     revision = 74208;
@@ -33784,13 +33836,13 @@
     sha512.run = "a1415d82a2a81c3dccdea1b59c4c0e8d2cb3902dbc6816cf7615fa3e571de26168a6a066f52bad94c38595102afcd1447721095bd084befc20b3fb3ad420e129";
   };
   milog = {
-    revision = 41610;
+    revision = 75447;
     shortdesc = "A LaTeX class for fulfilling the documentation duties according to the German minimum wage law MiLoG";
     stripPrefix = 0;
-    sha512.doc = "251b73ab0f52ff2672733c3855289e012965151e07ff447da373bea083b1ff6bfeff38adef72419f03ca153545fdb90bb18f3aa254fa7b59d3c5c061ec5d15ea";
+    sha512.doc = "41ad25d28cbb5d007a5a3d54cec009b209abe54300f2830626d29d7253b9ccef6f29ce9047702686ceee7f5d77e0d710c22257ce73b8d455f65e6b2ad9a2afd1";
     license = [ "lppl13c" ];
     version = "1.0";
-    sha512.run = "126942c7be2217843d5dd0a6a927d1a47537ced3b1a083caa54b4905625b57238cc0a3a8d1652da076144b8c2469f418077eb4051527e5d351c2d95f3d3a5f79";
+    sha512.run = "7f03784d9f5593b7baacb1723e9b12792c2b6decd2b3aa1f0773af3d2bc7320120b351ca24f26b1a23d0871942c02cc66f9fd51d636f1e0415ef79bee499aa27";
   };
   milsymb = {
     revision = 66697;
@@ -34671,7 +34723,7 @@
     sha512.run = "b489b66acdd406a97cfd67003a8eb6d930d7ef0d4182c3459925a216b1d9395e5cea611d3b1a40728a6f12fa7599fe90d766ee175c232d41becd30c238274727";
   };
   mptopdf = {
-    revision = 74241;
+    revision = 75495;
     shortdesc = "mpost to PDF, native MetaPost graphics inclusion";
     deps = [
       "pdftex"
@@ -34685,10 +34737,10 @@
         fmttriggers = [ "plain" ];
       }
     ];
-    sha512.doc = "02450a8e33d70c7b3edb67c6f70cabee0360a2db84d04fd4aa96bad49c80d564a5d5e30cccdf7e57af0d7d7c613ff6c172f2233331713ab0f4b19f190841b3ee";
+    sha512.doc = "2e18637c98c7454446d8a156a48374ac790f0f300f85a9d137777e63a0264ed422db0eea629827d34ddf06247f4c7b05625bba8b9ce608a89fd40d1dff4c06bd";
     hasManpages = true;
     hasCatalogue = false;
-    sha512.run = "80a64cf794c76426396f8b5ff2221009d2a4be532c65f9fecf20d160ff3ced35b16f5150bfb83f09ddcc1ab999592b676c1852e5c36e2b7ac314d14e68e7d09e";
+    sha512.run = "b9eb444ce587b544373b9d7589a84038e6b9f4bd996cba00847ca9a2f95b7f4e016390701c624a48017f63643a5463b04488f47d9c2a4e2cd7243b67fa768707";
   };
   mptopdf.binfiles = [
     "mptopdf"
@@ -34908,6 +34960,16 @@
     version = "0.9b";
     sha512.run = "57f9829b100068a84feb8a09a94066b93ec5fe70daf831ea99604089a4fc2f67af76f79505a2eab6dbc8f2b025feed6d908a1f24630e27e0f7606c4a3ebb71ca";
   };
+  multinotes = {
+    revision = 75610;
+    shortdesc = "Typesetting multilingual lecture notes and exercise sheets";
+    stripPrefix = 0;
+    sha512.doc = "c4dfa8dad78967ae52c667d9154561bd47c6505673a0d6f2e58515e853b1b2b3dcffa291eb3f22d80b7f0571549be8a2ad89c3990b7fa2a58cf2c7fb8b92d6b6";
+    sha512.source = "9b59f7e247e2a160ee07624f7638e92473b896447d078112148996e2653d9705694d4f0211c87c8707e3f062a0c2f12bf88797f25505dbb86fd33f5173d3e26d";
+    license = [ "lppl13c" ];
+    version = "1.1";
+    sha512.run = "ba7304fcbc1658a1166a8545623cf5e03a4e13743c2a3439d577b0fe1612938484785902fb8e5cd31fbc74ab66d308a0dc9a0372a8bb244260c5fa801c0cf676";
+  };
   multiobjective = {
     revision = 15878;
     shortdesc = "Symbols for multiobjective optimisation etc";
@@ -35061,14 +35123,14 @@
     sha512.run = "3031b6aa9408bfb0994ff23c36f6b3f770aa8beac0e94bfe1361dc2ec6ac47859a996ddea9f5283833e5711d0308ebfe5aae91bc0ab564c6e83056d7394f14f5";
   };
   mwcls = {
-    revision = 44352;
+    revision = 75513;
     shortdesc = "Polish-oriented document classes";
     stripPrefix = 0;
-    sha512.doc = "17b548e9db8a842c16367cd27b3f5639fdaf418f1967155a72c90e3e91d47a121c87dcf2bf0c6eb9042005d54e04ee40b367e0d81c7e2ff57de04da617f8b1b2";
-    sha512.source = "aff2829633113538493a5634fa11d11a65d643e65afe74255ab31141ddd5fb39f6da59764507af10314b1d458c5c75b1f970b808b1e90c53d211cb4bc11f3b55";
+    sha512.doc = "cec17988b27ce9e7edcab2d06f99862751bffb0fd1251443d021523e1c85b1dafe391c7f2fe746081ed53c05b87fc892a882c8a2f557f1e3c7094efdfb19082c";
+    sha512.source = "baaf969cb96d74e07389c5ef7efa5c572fc5eda622c408d15d56c16769098b393e6d105a4e228489c91bb4559e6129c75fcbae938f4f9e11e5292c51658af1a6";
     license = [ "lppl12" ];
-    version = "0.75";
-    sha512.run = "045fbe4985684ff7bad3a7c493fa0b37e412e698ee5eaf31b4ccdf3e185433d185faeb78bbbae7e11b84354e4dcbc24c8f2cf549a64b81ed0b6adfceb4bc8d8a";
+    version = "0.76";
+    sha512.run = "6dab064a6837acc2a258c6e0cf0abee592fbe3c202b99c6c17e7f3ae0dcc7e6c630564a30dbb49422245e296b0750c166632745c1f8c50a18ac2cb37b97fdd90";
   };
   mwe = {
     revision = 64967;
@@ -35435,13 +35497,13 @@
     version = "2.0";
   };
   newcomputermodern = {
-    revision = 74592;
+    revision = 75536;
     shortdesc = "Computer Modern fonts including matching non-latin alphabets";
     stripPrefix = 0;
-    sha512.doc = "747243d0e00a684e8786e9f362a5486b74a2ee3879a6bf2ce36c07224ae1a2aaa7c3263c6d51a1c93ee1b7fe1dc88a7dc3ec4afa004845f3443b03c39b5c607f";
+    sha512.doc = "9c7db4e2ddc4df7710e59a70e4e85591ea90d9bb1f999b2b7edbfe758584c1e5265a5411cca49bf871d4b813b539f92a4f9baf125065f3df2013f4e0dfaf0121";
     license = [ "gfl" ];
-    version = "7.0.2";
-    sha512.run = "adcdeb2493abe58607e33fc9bb28ab8f12f0024e68d23c2975640db7c84f94edf289834dcdf5866b8a321b30ea6c99693411e5fe0580e7b7f06182c0656d0cbf";
+    version = "7.0.3";
+    sha512.run = "7a9eeb1974d53165b9fb87b023143a201ea130edc057aae83e47369556c318be5ceb6d6b8d9d80290e031c610829d11e93e7cd769dcea276ef877b5f4c02c965";
   };
   newenviron = {
     revision = 29331;
@@ -35493,20 +35555,20 @@
     sha512.run = "88888718c7ddd02cd3fa3286ee63d7d527d836f0df15250d9ddde12be475275bd7517f4a0562f30d738d4a007d61c4a417a7f03c8fb628b3fc981e7a6f643ba0";
   };
   newpx = {
-    revision = 73887;
+    revision = 75462;
     shortdesc = "Alternative uses of the PX fonts, with improved metrics";
     stripPrefix = 0;
     fontMaps = [
       "Map newpx.map"
     ];
-    sha512.doc = "0278db10fb34a5903246de8e2a6099ab2ce8299fa50ec336b30c1596d772ba7beca8154f9f2ed1026727fa6f831b4897e3dcc10c232536888836572e27b595ce";
-    sha512.source = "a4d037fd6c4b937d399db9258afe877b8ae64a6cebc5b34539bf7cd4b09b26700152a7c1731393635d27c2d2c14aea86a1b69281276567b2e2b326f3033d2593";
+    sha512.doc = "27ccadd85fe60bd3af677c4539f6c013168609bd3a2242d58940ff78e7ff6333876458eae117a3fd1f5eea5fa5b475185c06f7af7d757d6a66b632592c578b43";
+    sha512.source = "8390760fc66b95fc2b6c658dda5a7cf9de0a5e744d08c983bd3408fe9abee75b1a80e81851ad963447fd57fb16f80b69367fd3b3a9d93119ed30bf00fb743d23";
     license = [
       "lppl13c"
       "gfl"
     ];
-    version = "1.541";
-    sha512.run = "073edf4565515d5cb63c5510372d879d4f5fe27c1b7f4be6e5f3de231fedcf9f26851b5d4ec792a1326494af566c183db4d35ae722c656febec67bee4abe7ae6";
+    version = "1.542";
+    sha512.run = "5cbd65a50cf67362324eb2b37e3aa611d57b78cca61ab061216f9f13bfa9bc97458e204faa1273da9f42e8126941e817e8d9209c7a0599693d3e0a2549488e94";
   };
   newsletr = {
     revision = 15878;
@@ -35610,14 +35672,14 @@
     sha512.run = "fca0aec60c5c7277dcadb0f86d757617484d700575fae13df8b386775e153ea89c52935ffdb2448c52e351593b396fdf3394f5b97e23a0d2d40dac339e584f59";
   };
   nfssext-cfr = {
-    revision = 72454;
+    revision = 75596;
     shortdesc = "Extensions to the LaTeX NFSS";
     stripPrefix = 0;
-    sha512.doc = "3d7f54c4d79febafb407bd56d26db6c9d01bd5186e61b825a02eacb75ec218e2c7830e4859a1a76287d33297a126e5d4fcb768b64954ef3b05b99f62fb24f2a1";
-    sha512.source = "f5655fd474cd8ca6282ebc1aedffc5b62cdc3153203bad3b2b60db551a9a654e3e277be62b34c38ed6954022ac0aabda3141fb5731d845871e0363cc2e34e8ba";
+    sha512.doc = "98b5a9c2ffe3eebb092bcf1aa2903ce9d473a098dd1a4c821f9dafb82115b9f118063bf1cf0d00695f3f27903ba89945f6c1c33262b6333368e321a32e76b040";
+    sha512.source = "00641b7ade69bcc299791c37719b4312df8776dc270155742e520dd8b6c94d5edc49520027b35496b63ed887c3f49aeb838effacce1a53c5746b4876bc75707e";
     license = [ "lppl13c" ];
-    version = "1.1";
-    sha512.run = "182309dc62e359de96531aa293f1bfdb4c4f0f28d1311b3ec7e418d9203bec80d60a2aa61250c684781046a35972ed413d92ec7e1a10050d4c0ca616461e4ad5";
+    version = "1.3";
+    sha512.run = "4f7ae584b1b9630c0102265a2de5583c6501e364e6a8600cc1e122b921c948cd8ecf70d6eb7324e690358dcc3e284706051a4b4df95c13a0dce73c20805b412b";
   };
   nicefilelist = {
     revision = 74999;
@@ -35651,14 +35713,14 @@
     sha512.run = "58f4595ad99b3d3558cb3d16afd4e76b9f9ccb736377997befe22f8ec30a0f0ad9364261c2db984a488da477c1727c2e872eb2126a62254830df2470cc9f0932";
   };
   nicematrix = {
-    revision = 75044;
+    revision = 75573;
     shortdesc = "Improve the typesetting of mathematical matrices with PGF";
     stripPrefix = 0;
-    sha512.doc = "b062e863182c5ede16cc9b45fd41cb727168366b0b4bd059d1b2f8be8d82b95cd8e08cda00f5d3ec12f27efd8a000c46964dac5935a188ccba5f366d7244bc8c";
-    sha512.source = "b8043e13dd69c68c1d5cab75b6dfedef148b60a33b2da74ebd283f7bbff91b8f2aed9dd865d635ac885fc0a3b304aef631b5f61e6e42de990e7f2b18207b712a";
+    sha512.doc = "fb5191f160215ca7a18848b79ba6489c69e8fcb79c1f935b993fbbd2724204883e4eb48a08e63ac300d3c4772605a0d24354e51b45eced8789c8a412ebae0f35";
+    sha512.source = "a01b11f99266c29f2c5de3d534bb2fc59339ea213e4a256a13698338a9d881a2e8c87d176a5c52f41a5669bfcbbb58d33a3fb547b9bc1a3c39ebc3c03e472b22";
     license = [ "lppl13c" ];
-    version = "7.1c";
-    sha512.run = "ba901d3e1553d861b874eb7e78e1aee806f436c8a6b4c2f7de86a9ca182e720721551974104ee238a399efc81bece7f8f56256565b049c1a35aa254def55274b";
+    version = "7.1d";
+    sha512.run = "56b6baf1c18b16d5fd47ae06ebc3940995829057ddf81139588c70bb966ea57b6a1dc09d1dbd1da81cd05ad0bc92c9f4739593cc47546b9f5ebd1df831d5da03";
   };
   nicetext = {
     revision = 38914;
@@ -35849,14 +35911,14 @@
     sha512.run = "86cbdff9947255bbafa6831ff4051442af519c8edcbe6f36b6770395d7d10c77227b0f049a5dd0a263797776dbd514bbb4af635ba14afd7ea54c1b0f7480cb6a";
   };
   nodetree = {
-    revision = 72318;
+    revision = 75447;
     shortdesc = "Visualize node lists in a tree view";
     stripPrefix = 0;
-    sha512.doc = "a2be6b5c45306669947de9e9e7d927b77de8e2dd69ffded22132471fc0cb2c941df24d21fa27b2e8546838de46bd4dd55e26797f1fc8b3471c7a83d6d94504ef";
-    sha512.source = "6d1bbfa0d1df3084208a1a48362f5f6f24b21aeae46465ae0794323fbe477a05ae1091bd9e4e964dd2d3bc97c290359eecb385d383a97995b99e68e1ea165e4c";
+    sha512.doc = "fb75b00a4c8c9b7bc60ca269ff6135f708c5394acb29548a3ffd1af76e4f6d9c3fe89b365488113baef9691b2d755813f8298fc6bee3b37b227e96360e91ab43";
+    sha512.source = "326fda954fe4788006d6946ca8c7e4c05090db925940bfb90cb352d6424f8139ccbaee6fd0df1fb37409222e31122a7cb2f49b0fe597c1a54842640acef67989";
     license = [ "lppl13c" ];
-    version = "2.4.0";
-    sha512.run = "4c5dc1a3ac721b71a31e6bfb5e6bf7db16774c8e4005821093f4a4718404e25fec90068b7ab02e739839ec1107db2294e445a376e91a052f43253fe9ad8cff29";
+    version = "2.4.1";
+    sha512.run = "f14ddd2022a9551521bfd90a1be64ba900bcaf9f2d7d1225a0790b44796e1ffa1b5a94e0e67017ce4054449b0c864878dbbc6efd42929b888ce903dbafbc4a7d";
   };
   noindentafter = {
     revision = 59195;
@@ -37156,14 +37218,14 @@
     sha512.run = "c07cd3b48fd5cd59ca685b1ae39da7e7d8774348241c26d29a74b41ee6c29fdae0c01a47a79aa669cf6651b0b83a5b79f8424c139c17db5bca20d30186e5b655";
   };
   pageslts = {
-    revision = 73400;
+    revision = 75401;
     shortdesc = "Variants of last page labels";
     stripPrefix = 0;
-    sha512.doc = "f674d0e0f3b9f8260443c6341829940cab00c72c56765fae23b3c541f1851a5744bbc88275784c9a6921ca548860a52990e4237abe3ea00f184ec2b7ccf81b70";
-    sha512.source = "e7f2df5c7282db73bd99b45261beef79e28688564e2d20ca4400444e76c55d022aea32903a6259b064a459e9688f01d3117815c54cfc516c20c6192f4e46bd8a";
+    sha512.doc = "44796683acf8775ba85abede665d099a564fd5b60eb67b4aa67235a70bff6b77c8ac18cf1df26569235a8543c8c82bdf274f2d240b4118d0791c0df7efd4244c";
+    sha512.source = "8689894397b00245d7330fc2be7bf045653398574e283708f53a7ef5d2de023c215bfb4eff53dab5422116ccd52e4b30726add6dae80ca60197578aac7161167";
     license = [ "lppl13c" ];
-    version = "2.0d";
-    sha512.run = "b6047cbe4f5020163be4a3de82e79a7e76d8fc09e2860cb97544d05229985bc835ce10740c44a049a0c0cbcef1bd9e097e3b87285383b23ef5d31ab173e6d35f";
+    version = "2.0e";
+    sha512.run = "388b8bd26fa4a48f00efd2202a66c0f2a418b157920c3fda8edb246b8497225c6ab2df4d95bbf8cb45d4d697ce8bf36ee5b274c7b5cd037c8852f4bce0aa5508";
   };
   palatino = {
     revision = 61719;
@@ -37666,13 +37728,13 @@
     sha512.run = "ddcc125c608eea472c06981c9f5a901a431da978fecaa2a5ecdd08e2f6499ad25632e4de86f7e92445a8e276403ee92bca636b80e5216e78b21ce355910ead67";
   };
   pdfcomment = {
-    revision = 49047;
+    revision = 75447;
     shortdesc = "A user-friendly interface to pdf annotations";
     stripPrefix = 0;
-    sha512.doc = "a7b6f568daa2d2c01574f56641326c1cf46c692d247fb8a8fd7485d6e804241a43691ac42923df35dac4453a23a5433fe1d7a063a88f4675a00780e89675a169";
+    sha512.doc = "5344a407a8438ddaa08a7e44bf9e8fe22bfe89fb15e0b09512471b74aba18071ed9db96a90c0c15b28b35f9754854341f60ec22e8bc245a6349360a6f1147096";
     license = [ "lppl13c" ];
     version = "2.4a";
-    sha512.run = "82e1f9e9dc35f652d1ad348c6f2e03c1472c36c113cb17080061f66777d129f55f56a29c2a94292974ed759d12727d93e1724a8b529ed0b4c8c3e53511ab1934";
+    sha512.run = "47b655dd925dc319b5e5e8c2664a02951a86a697ed3774037b71b7362bdca90260ef826035795fc272f4ab197cd85f2790aa85e3947656afe59ba11218a4fc32";
   };
   pdfcprot = {
     revision = 18735;
@@ -37739,24 +37801,24 @@
     "pdflatexpicscale"
   ];
   pdflscape = {
-    revision = 64851;
+    revision = 75593;
     shortdesc = "Make landscape pages display as landscape";
     stripPrefix = 0;
-    sha512.doc = "c59c598fa494e5a57d2ba058dd6d096edc96aa958bec7ea1240195022b670f0cfc45d15eea0d0b68b499975811505a6fe9a209c7630c74c861fc42ce3904284d";
-    sha512.source = "f844e74588ae5982f1122d9826caa8a93c229d2169813a074537053e0a8387c3917b110ec1653fdddb31513124b4f6974a2e3ba4e96f714a57a03155646bf115";
+    sha512.doc = "ce69b45147b3d1dd34b981d2fe370787f94d16edd634a879082a604b763836052a45db917c13ca2c006f1c5ebbd5d0b09aad0536633918a1cdac4f43f42ada17";
+    sha512.source = "ab509858ed6c298f75ce834125955a9542da4a49976174b98fd6468a83e7e9d0f43bde9bcf81b1c89bc26e1c60d5d8017119e0f19d28618e5efac6702fe8e6a0";
     license = [ "lppl13c" ];
-    version = "0.13";
-    sha512.run = "13c581f774e61de70e97b40c54a59054b9ab0a9fd6e1b71d94fc5d0e072aa96661d8b72bc99c083b322df974f75b2f415a6fcd8bc23f95d2d999a03ffc0a3188";
+    version = "0.14";
+    sha512.run = "e830c5844381859a661192ec8e6c93688752f6884f5d40be45edebc17e9cc3422a8a79fffaa23d99121515eea8d75d0bc705ae54be46a769e5fa4e46b3f957d5";
   };
   pdfmanagement-testphase = {
-    revision = 75222;
+    revision = 75642;
     shortdesc = "LaTeX PDF management testphase bundle";
     stripPrefix = 0;
-    sha512.doc = "64c3ae7d050add180690437a84e58da0361ca3bf18152581013d7f37c3ed51e378473dfb5ed22e0bc68126541590fb0500851fab5057375e00d7caa44e01202f";
-    sha512.source = "baeb4e6ba870cc80669d03ef555f839fd6d387df6701a30f9f07962fd153cc189abc01bb7540d6d4ef98e7b151b4a8c67b419344ba293dbcdb746f904e1ec030";
+    sha512.doc = "7c0139c47a20bcb5256a28591f8ae7eee0f36485dd974a45f57f700011f470e7d1813dfedd667314dc71f7e0f0a656aafecde7a333e5a417de61c24bd7ffaa17";
+    sha512.source = "9fcfcb60d79b792a8017869b33b7a40c04ab285760ebd64995b93de037b8e32b43059fa2bc71e5f7ac7acd0cfb1ff30ff35b96412af747aa9367dcb05aac56ef";
     license = [ "lppl13c" ];
-    version = "0.96r";
-    sha512.run = "a7a169a2c4a1d30dfe54697dead06d928ceede308c59cfab2d55b8fb9fbdd39832b6c5fa917ce87eb4aa28e147e3a2ab6f67b297815f498aa53a7a5c8e7f8aab";
+    version = "0.96t";
+    sha512.run = "e853890fb4505d7373cf4811b9eaaaf2e4e3e20fccd2e47272414a47eee6468f1f92ee4c99175e9e515c8c2dd17bc9951ba69cee3e86a1478189f451abbbeee0";
   };
   pdfmarginpar = {
     revision = 23492;
@@ -38275,13 +38337,13 @@
     sha512.run = "e0f85a77e9d81bf01f5516c3b3baa52a9b7f1b0faaa6f0aab1cae2182732eaf04ea2edb6b0f9091272849f1d7ccb3797cb2641090b926db7f3d0483d08569845";
   };
   pgf-spectra = {
-    revision = 71883;
+    revision = 75535;
     shortdesc = "Draw continuous or discrete spectra using PGF/TikZ";
     stripPrefix = 0;
-    sha512.doc = "1afb353667ed3544cacb9b46525b15833cbecd8791eef51d7bc6655972541f01fd400d0395514f83a38e6f1ce7a586cc17ab8a82339a3447cad41896ad9a8b05";
+    sha512.doc = "33986018d8486330f8012a07017dd0cdd0c860fa39060dfa973d675a78d2b811dd3435af7664947942a9e654f76db1fa09f7becfe20972c05dbae9beb8f5ce87";
     license = [ "lppl13c" ];
-    version = "3.0.1a";
-    sha512.run = "eedd28d4aeb6cefcb8fff55cd88548dfa0d883c8e71c73c2fb84d2cf213836fbf63b9afc13caae061259e645f0b7e3a804171d90425ee4a75904316f2ad5c7b8";
+    version = "3.0.2";
+    sha512.run = "adeb62daf75959d7114d63a4ae4fdd873ceb32e04d3a994d413c7793bc87a7cf9c5a16221556bb8a93c452e4e3c98f68c92aa4f10f744371d7e9dae3527c44bf";
   };
   pgf-umlcd = {
     revision = 63386;
@@ -38738,13 +38800,13 @@
     license = [ "free" ];
   };
   pictochrono = {
-    revision = 73069;
+    revision = 75622;
     shortdesc = "Insert \"chronometer pictograms\" with a duration";
     stripPrefix = 0;
-    sha512.doc = "f83902dab9c195c60cea42679eabde5fd30fb6716b2ae9b5ae28394690183932de76a0459a74be4a14dd2be7cbdadceaad5a5ea4e6f1d435c2b1ce8876ff85af";
+    sha512.doc = "8b4fe84a3108127088989a6790759fde112c13c2862d5f1517cb96312d14611ad9bcc8201ab011ecde10442be8656d3356c013dfa2e2abe82c02473d07a72fd2";
     license = [ "lppl13c" ];
-    version = "0.1.0";
-    sha512.run = "1a0442018564dbc10eb94cb5b3c2429e46abfc618f663881a5b4a1acb2a41024050dd97360d46fd6b66ef83f4df266696966065b5af2a4fc688e9446a3f75ba4";
+    version = "0.1.1";
+    sha512.run = "43e840d6374614a406f12fe89eb9a24f8d484e72aad062f2f95bc05c2e44b6f76f951038de70cf83bd916461ae48c4f924540c6b6005311a482119f1c5e9c7bd";
   };
   picture = {
     revision = 54867;
@@ -38812,14 +38874,14 @@
     sha512.run = "dcc4280ef914ba66210ce471dc276042070b3246bc95ecb93b3d8af55393f49921a1d5e6851223299831344503dfc77fc2893f4cf1b78351dad40058979c20aa";
   };
   piton = {
-    revision = 75207;
+    revision = 75626;
     shortdesc = "Typeset informatic listings with LPEG of LuaLaTeX";
     stripPrefix = 0;
-    sha512.doc = "e1776a9327c051d9430babe6f8a4258056a2fffaa04a032850475bf9c28532409186622904b554319c48eb5b93cc87da6d6429872c8db6e9dcc38791891d3879";
-    sha512.source = "5a02aa3b6682da8848c5cf6d957b75856ed5d25cc03266355a4c0892d46ed385ec14191d195cd918597b189738ab4d7603e45fe48cb594bed8e8f0511706e73f";
+    sha512.doc = "7e00ea04ed1168a38437d467642ac46cff17294577823aea2dc56410112e469066a18669b9ed8c8393584ee097a8987eedff648bbdf5f8021ec43f0da3108493";
+    sha512.source = "8d586c8aaa56b73f4bf17482676576c44d1c4273cbaf2029e34c6a68e9fa70c79e591e037be113e0ab19855e884ebb7cd4b78eadf332e803d23b7b11ca62d9e3";
     license = [ "lppl13c" ];
-    version = "4.5";
-    sha512.run = "46d1732cb1753bc0907b5e06e99c8d8f3bb59185aa797f32188195e26f3bb9e8b77114164e2968c7889a7353d212ace68432fbeed87a8dd3b70369e33fe08de6";
+    version = "4.6a";
+    sha512.run = "6a25818f362e163c9441268e4bc26f644bb8c10b0afe24056bc0e93cc85c6329dc0858e150975cbf82e167ed6514682c5a834cd81c41b9cc49577698ab51cdb0";
   };
   pittetd = {
     revision = 15878;
@@ -39258,13 +39320,13 @@
     sha512.run = "b6e9f00789ad102b6cdcfb0fe48e5ca4f6976a7c207088c0c3e8b0c2d4fa376bbb932500d42133571a6e18747615c77eb6df2b4872ba86f853e3069ef198a671";
   };
   pmhanguljamo = {
-    revision = 73884;
+    revision = 75644;
     shortdesc = "Poor man's Hangul Jamo input method";
     stripPrefix = 0;
-    sha512.doc = "d4b314a8d600a8ec943f7bb5c41ca0f42a0ff4aa2e40faefa312b51eab46a4fc15de79ba55dc42adefc315de140fd8142a748b2fffd31fd7b44c886da61583e3";
+    sha512.doc = "0a4a58606adf6db92d482d7d7141dcf78ae0238a15cbf2808f87220d88fbe32cdefa092a5cab9521caa4635acff7a65e49270566db186a7bd3c6cf99037dd355";
     license = [ "lppl13c" ];
-    version = "1.1.2";
-    sha512.run = "6c278b40bd3b5ee9075e9fbb521f56ac2d58e4f79b90b9f877a4312abc2cd32857bbfaca8f22e4bdd01098b9f2f9a77229de084f3112ddff90d5bc18bebf64ac";
+    version = "1.2";
+    sha512.run = "68ceb2b034cd4300eaba69c66da562303ee13f5058573389a8f2739ec13bd3265557e99c22d80289dd2c87ee451dca48f10e007eaa9613adb177dead18c2d505";
   };
   pmx = {
     revision = 75301;
@@ -39382,7 +39444,7 @@
     sha512.run = "620708dd3f1d2d8b2601377486631c2bdc779d06d2016e1c9ab5869afe00cb88dcb1ebd055b6859ad3e3dd25200c1079b723613283f048c7cd7354977b66b8b9";
   };
   polyglossia = {
-    revision = 75194;
+    revision = 75651;
     shortdesc = "An alternative to babel for XeLaTeX and LuaLaTeX";
     stripPrefix = 0;
     deps = [
@@ -39393,14 +39455,14 @@
       "makecmds"
       "xkeyval"
     ];
-    sha512.doc = "69a56dc9a603f45d133a9565f0fa1286c453b3bb832cfefa1260e061af097532a6c173aac63bbcc4c52480d004babf4f9fd63e7954b4bc8d19b43f3968a0b784";
+    sha512.doc = "87455d765fc8130141223be1701ce86436cd16348d1eb0274298fa9bac88da0fde59f45d7ca0a294df97bd569a7f534883527b52e64a7f76b229ff71da8292bb";
     license = [
       "mit"
       "lppl13c"
       "cc0"
     ];
-    version = "2.5";
-    sha512.run = "a2db71d4c7eb5940fb57a419d41dfb941468424f1f6dd70f00883623fda0b60241d9a2cec11c16c76d8089532799e0a6ff87f4744d87669dbb5286d290830144";
+    version = "2.6";
+    sha512.run = "a66b9c5bc5fffa6ee87c957b3f1413021e5baea268390f66cba5d4ede216cb373a1eb03945db7f3ffd7e87490188ed341df2fee2df0b12808bb2eb35ab53391e";
   };
   polyhedra = {
     revision = 68770;
@@ -39790,13 +39852,13 @@
     sha512.run = "9b243f6558dd449ddb9d9190ea53a71ed5b28d25f5fddc64eddb194144aa688e8d8e946c53f115d40813d0933b77d5d2c78023f24a1887d8eeb70e6c1ad0bc1d";
   };
   profcollege = {
-    revision = 75361;
+    revision = 75490;
     shortdesc = "A LaTeX package for French maths teachers in college";
     stripPrefix = 0;
-    sha512.doc = "9808a6c9f294099a3e8404d4f6c6d58fc0be31a275e18f034f65f2b6db43af840fc728ee97c3783e66d94dd27866ff51511d6ee48245ff4f5f485e623ebd57a6";
+    sha512.doc = "f01ac9696a268c5207002fcaa75a0cf7a48a9bf86acc7f6356780ffebe86681a48b61a982cd04e7758332987730156028dfbd366f0c503e6d2cee2a9b4eeb64c";
     license = [ "lppl13c" ];
-    version = "0.99-A-k";
-    sha512.run = "94db6fd5325b98a126ab7217c3a291808d2f156332359b7bcc7ad940a7df7814dc706b381a7fbe3f41fbcc5524db3ecc18e9fd7a94d633108c66119a44d99b29";
+    version = "0.99-A-l";
+    sha512.run = "5ae632eb81d9d4bdbd180ec9e4c37f78b2c18dfe77d8bdd9e0033e6ead0d9d09b1e1428bde1558eccf9d495259f856fac6f5ca14665672aa148baca16386ae58";
   };
   proflabo = {
     revision = 63147;
@@ -39808,18 +39870,18 @@
     sha512.run = "7270b65b821c303e84eec760126ad421dd65fbb5ff81309142690f8820c4865c3b1ff39b22b2cf700a10920b973e18085a1e73ea3f6c9d90da984d48a19bbca7";
   };
   proflycee = {
-    revision = 75317;
+    revision = 75638;
     shortdesc = "A LaTeX package for French maths teachers in high school";
     stripPrefix = 0;
-    sha512.doc = "a605e06f5e5da37cfef8c9c6e99e67c57670822bf3fca2535ecda2e81cd1cb1a24b394a362b404eb4b7a85d8597eb0918e325537bc5cc1fbbc6cb46b2c29dbb6";
+    sha512.doc = "30809ea76ff18ee2845289701bfc1c0851e536f89fd28d8e2673be9bfe9e6da5e669911a5d4d4d59d7bd97cdbfe82d94e5c178afe22bb4443d3188a7732691a4";
     license = [
       "lppl13c"
       "cc0"
       "mit"
       "cc-by-sa-30"
     ];
-    version = "3.12a";
-    sha512.run = "1d9e0fb66fa8efea7d296f9882c4273af04e7f1f5e7389f890846541dcecd22083f7b562023d1edb24bd74462ff2d7ac3a974c83c8e270a3a810210a69bbbf49";
+    version = "3.12b";
+    sha512.run = "9b4a345dcb5c81a15d162d0fbfbaf9416ea0a60dd056173d34148373392741b7f577f471fa3a0142c878e90a74cc1926803a543b482c697f7763be20f5949563";
   };
   profmaquette = {
     revision = 75354;
@@ -39888,13 +39950,13 @@
     sha512.run = "a3fcb75c408c952be58b45ab5fcc01207074d11dbd22bc047717d52391b9934706c697b1c14c3e942fdd16f0221258739bccd384c4c4b7a6a80cad5a07a01fba";
   };
   proof-at-the-end = {
-    revision = 69602;
+    revision = 75479;
     shortdesc = "A package to move proofs to appendix";
     stripPrefix = 0;
-    sha512.doc = "5c3e4eacadd2aafe86c231d44a340b2567ddcd9d9b737739c3b2e2ed69c0e14d6966174e3026cd10cf4ca4696af61cf305c25584e0df959e49f01b2d95a3f9ed";
-    sha512.source = "088cefbdb746236e400b232079c54c6e8f73d8adf94f022c842f45d5bfe0e83cdcf8540c0dd51214c5538d6609dc0a0cec7fa3b5a2458a28eccd288249f4f9fd";
+    sha512.doc = "ac5bc84ccbf310b788f6a5a04ca6eee936822c322813dc273527fb998b2274a3b01a581661177741cbe05842b2c109bda64f300a41e1a2c312874bc36cbc610a";
+    sha512.source = "0b7557218a87adbcb53eb8546924e6850dcd198f86a9273c5feaa71ec4ba64584e7f4beb919319a119387fe763ac1c3bf0188711144ed291d740872b08a34319";
     license = [ "lppl13c" ];
-    sha512.run = "7859a8ab78c39680922e7131f2b95ca1b253b5e1252aa14fe219c3c7fe9c4357ab30d4b58a54e84c3188fab87de9cc14a23925dc1fc1563a7efec400481d572e";
+    sha512.run = "104d9f696fe512951741d669e1bd9a5fa86fad627bd99d3b2942442d47fa8b141ffa6c1aa6b17a8589fc2ffa06e19ba2e6b8ac6971ae99800a7448d7d59bf18e";
   };
   proofread = {
     revision = 61719;
@@ -41034,14 +41096,14 @@
     sha512.run = "a97af35dfce4a137af97071b49e58c31739e6f271afc62a455db473e573148d25fc27937ce680c6f400a200151ffd73867d5dd8781b12a63c68b7bf256cff5d1";
   };
   pstricks = {
-    revision = 72868;
+    revision = 75486;
     catalogue = "pstricks-base";
     shortdesc = "PostScript macros for TeX";
     stripPrefix = 0;
-    sha512.doc = "99bad68aac2d5e3055cbff9f8900b403cecaa5538799074cbad836a465aaeb546d307afc480d6cde162a4be735927e81324ed326cf5368b886eefc22f7324a02";
+    sha512.doc = "bf2307222797e5568a0b2731e16b8914acd504e42d898c2890a3e9a1322372a9771634bf091088bd7db947e8690e621158044566e0886c6b697f07f0c62ee224";
     license = [ "lppl13c" ];
-    version = "3.21";
-    sha512.run = "4eb2ba617f0483474ebfb711c4e1fd5bff179a1abaa6f35a8cff998e2f94ab3489fed09ab7d740655092a1815ad07560f13c3c9107b638bdab3d0f8510ec8667";
+    version = "3.22";
+    sha512.run = "d696d834d3eefe072a6534cadb2ccf29bb3a598a640bdfaf86ea36f1a274758468d64becb7b07481e447fe25b451866bd01248b4efc84ccbe4bd68240fd6a4aa";
   };
   pstricks-add = {
     revision = 66887;
@@ -41455,13 +41517,13 @@
     sha512.run = "7d400d0cd1af26732effc31e2b7a7e0cb501d712230805204362bb5fc456d379258ca2075f4c902dd6d4bb6004ba154d47ebd6cbbc5febae8d07c113987b1a60";
   };
   pynotebook = {
-    revision = 73069;
+    revision = 75593;
     shortdesc = "pynotebook presents (raw, Markdown or Python) codes (and execution with LuaLaTeX) as in a Jupyter Notebook";
     stripPrefix = 0;
-    sha512.doc = "267d7ff451a1537602e171ac5c696d6b8ba428c4dbdaa7dbf707c2872cd129737f84dd55b78fc21fa793faeb7cdfce4a630bf0b7786be13f7f90f86f001ed016";
+    sha512.doc = "11ab2293965817b4e6d0741519e18ca8f7c495774f7d11c4961b8e226a7067ce27ec2ddb5108964e5b3444a18a0bb49785b748f133e6552367ecaa07d52be13c";
     license = [ "lppl13c" ];
-    version = "0.1.3";
-    sha512.run = "004e8705c4a676c6c96a1d9a3e5a9bc9fa32d74303d3deb43eea58070f85f2fdb42ec2c2c676f10be2cb5ca476ad669fbba5331ad6765037a7c7b0b1b1d97059";
+    version = "0.1.4";
+    sha512.run = "8e1f5f85756b7a37faf6ec4eef0f7e1c3dd6ca0a9c26dd43a517522bdae5df890e5dcf4c188f7fe7fa30e91d707a2a36a290facc2426a118013e7395c1be15f6";
   };
   python = {
     revision = 60162;
@@ -41647,6 +41709,15 @@
     version = "1.0.1";
     sha512.run = "af7a59b5fa4111199351b3ee6a14ecbcd6f6e86041a7f516c97f0cd4349a2d96935f138969e0029e4f5f8b8650b7efcef9554bd631c1231d371ec323d7b41024";
   };
+  quantum-chemistry-bonn = {
+    revision = 75406;
+    shortdesc = "Use consistent typsetting for quantum chemistry related software";
+    stripPrefix = 0;
+    sha512.doc = "94f755309803254ae9579509945fa2ec1764bca6069b672bcdb7e1d0bcf178e4b70f5ff6dd18a42b7dfc408f8fabe65472b4b137e40de49bb0dbbd78d56980c5";
+    license = [ "lppl13c" ];
+    version = "0.1";
+    sha512.run = "24f47a021a556a73168a67368eb21502b19e6578ee4c95d2789749c8d9930b897d4b0a6a5f57c7b6dbd2304137cee28a7d32afc5f2621c961cfb0d80db841a31";
+  };
   quantumarticle = {
     revision = 65242;
     shortdesc = "Document class for submissions to the Quantum journal";
@@ -41656,6 +41727,15 @@
     version = "6.1";
     sha512.run = "432dd6c4365dd1e6dfbd9ea4de2f29f0bf0fe3bb7f29b110354ad7d42c4675acc4df84cbcdabc8a476ff8de260e083d32c1b3e63bf7b6122dbc0d5373847bef9";
   };
+  quantumcubemodel = {
+    revision = 75387;
+    shortdesc = "Representation of quantum states in the quantum cube model";
+    stripPrefix = 0;
+    sha512.doc = "f8edcd622cf28f4fb48bf8875f7afaf2ce9146955cb779485d7e262d4c5cb2da90e342ad1c14bda1e51c5781b14c1856fc1ad77e14cd197ad24994b7ee6a93d1";
+    license = [ "mit" ];
+    version = "0.1.0";
+    sha512.run = "feccf9772fffa3df6991e1171cfabd5b398f2512d763081f8f5364dae08d68980549ba12fca908604cc7f3a34c16d6827d789fbf1cce984615d3e1d4f92489fe";
+  };
   quattrocento = {
     revision = 64372;
     shortdesc = "Quattrocento and Quattrocento Sans fonts with LaTeX support";
@@ -41689,13 +41769,13 @@
     sha512.run = "4950c1c7a4536cb64d70fe8c08a69fd9336825973a7c8a669ba48bd66476888775d1ad288d34d4b83a9d674624960e3d17de1c972f52bd7f329eff971ec0f185";
   };
   quiver = {
-    revision = 67779;
+    revision = 75606;
     shortdesc = "Draw commutative diagrams exported from https://q.uiver.app";
     stripPrefix = 0;
-    sha512.doc = "42bff285adfadd6655941b0221b2cf0d9a457a638997591220b564040acb94b4c57bb9dfccf90679c81e301618e8e4b5ea19c1dad9fb478dbabe1c2dbe4da991";
+    sha512.doc = "638a87e56e3a0e936e0c652922f354efa930cfddb836d9957a3cbd6b9dfea4c8fd067146b84c492639d02cfd05643dbd84d1a4b10254cbf5a2a723e0c0f535b8";
     license = [ "mit" ];
-    version = "1.3.0";
-    sha512.run = "b7eda520bdfeebff570458d36e22b1779bd16c14070192072987c7f1131efa33c6f1e7ff8c16f73c338fbfe6ef80e656c2ef061ad9ee15885b7f5e8f1195ffc0";
+    version = "1.5.5";
+    sha512.run = "d06e975e15cb33f2f395546b57d75cd26d5401d2e732c44defae27e77f3564e8ab51d12d78705edecf73d5686c41843a6645b7ca6443c20f04b7b1a4a7771460";
   };
   quiz2socrative = {
     revision = 52276;
@@ -42126,13 +42206,13 @@
     sha512.run = "3bc28ed41a8205534d34593429429768bdfa64e61cc212017ba4be32f7a985e8d65ab296137cffbb7ad5be4dec90bbfd30d675ab314bb79ec0ea10b277c33d66";
   };
   refcheck = {
-    revision = 29128;
+    revision = 75629;
     shortdesc = "Check references (in figures, table, equations, etc)";
     stripPrefix = 0;
-    sha512.doc = "a87b6ab25848571770bc8a7ac1f47e139c7a2abebf36b9c72b65bc66e02c14b23f7b0d2246c7160b7669460f52afd29063449c6659336f01f3e99df53cbb4428";
+    sha512.doc = "38dd62b9afa002ac0435f9b677b4278745321de8b630a0eedd0d9bfd33160335dc67da7ca2db7fbb697b5bf9ca51f3cb5a3668c96c1d3559b4f495b908c72f63";
     license = [ "gpl1Only" ];
-    version = "1.9.1";
-    sha512.run = "46dde83ed04d4586eb6a2af393ab925aa7238a30c23f49ea33f0da331e2a5071447c5df22b31c2cd9b10bd37458794fe15e53e0e79f002bbcf95b0471d6a7d02";
+    version = "1.9.2";
+    sha512.run = "94f81e733268b735d5ff028e5ad8588ae3b6a39f17aee2d46d3e5942a547383e1220017e6292672e31f62266ad67df5f3843ad94dc7c36b650d360a368e44c31";
   };
   refcount = {
     revision = 53164;
@@ -42308,18 +42388,18 @@
     sha512.run = "984909185000a9741ccde3b851dc1cf2f0d8fcd13d4812c4556459c09bb21ebccef9a6de0a4885c051f438f276ee8a97d1a3b77761fc69f53688d6d7f1cfc3a7";
   };
   rerunfilecheck = {
-    revision = 63869;
+    revision = 75559;
     shortdesc = "Checksum based rerun checks on auxiliary files";
     stripPrefix = 0;
     deps = [
       "atveryend"
       "uniquecounter"
     ];
-    sha512.doc = "7c570d38c989aaeb7db5271501c5384ba8b8601396f629d7ffee32baaf1c289592bb5d69d2cb2784cfb2008fdc047098d43dc20803e4b90eac59848c15dd0cb7";
-    sha512.source = "2d987c01bc0f67708080d4578f308444ed3220a37ee11ef1a95c2a9bfa0ab49a46ab46d291153f0c748935f473124d70212a821233b22f1e606be6183e4afe81";
+    sha512.doc = "4db181dc2f12fb779dd17c25c3ddf97743842cb35e241f0277e2e44453572c459e31ae34d541c865fd03abe625b00d1b481373f20c9e2017a85d8f666f1d765c";
+    sha512.source = "552f01424c772ab03580ea75c56b9505febe7912b2e51afec0105f5fc5a207568caa36182fc89feffbdb7be5e8e1851b3404f0ba9f7ef1152edc7da53b69b6a4";
     license = [ "lppl13c" ];
-    version = "1.10";
-    sha512.run = "464daf4ee4f443f4ff329e28b928df94e83e83696e3e5604de7b51beb61c25a0ce50dc00b35d2cc8d0cabb32d10bc28c3c06069f5dd7eafd9fdb2d44a3adf313";
+    version = "1.11";
+    sha512.run = "ca028efba24ad60e33ff1f01e649694054c3e084d028d469f35cfea20874771a094091fff6ea2cad7e8c10314bc5bedd36efae9a27f62718412b5f9b5c6eeb6e";
   };
   rescansync = {
     revision = 63856;
@@ -42350,14 +42430,14 @@
     sha512.run = "8d4ae90bcf4e2228268d6b291891a39fa4b47c86ec1260e43f48cbb00960e23342ef6e22002cd676ba4a50506d546d68bb2333e3eef3057378e06e61da69408b";
   };
   resphilosophica = {
-    revision = 75163;
+    revision = 75654;
     shortdesc = "Typeset articles for the journal Res Philosophica";
     stripPrefix = 0;
-    sha512.doc = "7342ea6b8756e87679cd37d08ec20ec4fd92e3b8019978e7622743e237a0775da396c8b28664662401a892a52cf401072beb40932d48a5c77e9dfa8e0ec383b0";
-    sha512.source = "784872f82343036fe851b41033c1a8807a63127291bfaba131c32af0f50d312fbc4d9efe082cb57083b72a08f79e0b4a46796d9593288686448f210efc317b6b";
+    sha512.doc = "bac65a93411b3446d142ddc092fdf7d3851f9ece55be6ba181ffb0764abb1a1a03aab9f11b96c1bfd4b09c2da1212d31ee436aae026eda47ca51ce4262de2fe1";
+    sha512.source = "6d48c8b290253971c908cfb66cb869da279f92fabd33d99546c10045bca35e6bd0ec3f4f654a6f8ca2653b252f067decc0b37ae5c5a502748915438e9d7e7d4d";
     license = [ "lppl13c" ];
-    version = "1.36";
-    sha512.run = "625e8b02bbc01bf0a2d801b11d9f98700ab32e93ed692f3aa5966429a30139cf156240c9d91cb43e6fcd32b1bf2bd10a9dd97e4c935fd4f76a503edfdca384cc";
+    version = "1.37";
+    sha512.run = "ea8ee3fbffc084b05fec420c8acdd5c8481554371f0ff9f9e41fae134e6faf222ed0772cb35b9bd79b25beb86b6338b6b88fb7718dda64ac648ca22ffae7585f";
   };
   responsive = {
     revision = 71800;
@@ -42735,13 +42815,13 @@
     sha512.run = "01cdc4c8443c50a91dd408c52122e8ae65257344176227a508cb082f92d61bc02756d47e27f75d7862d3c87c26add2003604956ad00b448f63b4f6417c520ba6";
   };
   rpgicons = {
-    revision = 73609;
+    revision = 75659;
     shortdesc = "Icons for tabletop role-playing games";
     stripPrefix = 0;
-    sha512.doc = "1c28bb34b5457aa010013aeffd0eb863522f01beb8186185c439e3749b4556c5441bdf88de59135469823a1cef443e502887d7253ee6175cad7fe2c42c0d4e26";
+    sha512.doc = "c7401f02cbd8250061345b73f5c04b2bafcf7892e3d6d930e080af24782f9d7ce2a674d063a1a1373dfc781a8317043e29fbb01321845464d0bb1f3d98a278b0";
     license = [ "lppl13c" ];
-    version = "1.8.6";
-    sha512.run = "5a1987499d38dbea817c37c8aaa41d420aa163fb2ee5c90ae3fa32e56925001eba7fc8bf3d99c5ea7279202a6cfd8cfe60253d9b2113c921ff5c931e967d222a";
+    version = "1.9.0";
+    sha512.run = "643e9e8116012942e6af785bc349b4fb30bf2b4a3067ae11035f021a98365120953696de44d307c41bb0aa80cf2fb05758ebf4007c38a10efe2db4650fe74c1c";
   };
   rrgtrees = {
     revision = 27322;
@@ -43269,29 +43349,58 @@
     hasCatalogue = false;
   };
   scheme-context = {
-    revision = 73338;
+    revision = 75426;
     shortdesc = "ConTeXt scheme";
     stripPrefix = 0;
     deps = [
+      "almfixed"
       "antt"
-      "asana-math"
-      "ccicons"
+      "circuitikz"
+      "cm-unicode"
       "collection-context"
       "collection-metapost"
+      "concmath-otf"
+      "context-animation"
+      "context-calendar-examples"
+      "context-collating-marks"
+      "context-cyrillicnumbers"
+      "context-filter"
+      "context-gnuplot"
+      "context-handlecsv"
+      "context-letter"
+      "context-mathsets"
+      "context-pocketdiary"
+      "context-simpleslides"
+      "context-squares"
+      "context-sudoku"
+      "context-transliterator"
+      "context-vim"
+      "context-visualcounter"
       "dejavu"
-      "eulervm"
+      "ebgaramond"
+      "erewhon"
+      "erewhon-math"
+      "euler-math"
+      "fontawesome"
+      "garamond-math"
+      "gentium-sil"
       "iwona"
+      "kpfonts-otf"
       "kurier"
-      "ly1"
-      "manfnt-font"
+      "libertinus-fonts"
+      "lm"
+      "lm-math"
+      "lua-widow-control"
       "marvosym"
-      "mflogo-font"
+      "oldstandard"
+      "pgf"
+      "pgfplots"
+      "plex"
       "poltawski"
-      "pxfonts"
       "tex-gyre"
       "tex-gyre-math"
-      "txfonts"
-      "wasy"
+      "xcharter"
+      "xcharter-math"
       "xits"
     ];
     hasCatalogue = false;
@@ -43601,13 +43710,13 @@
     sha512.run = "7b095c07e8ac47f3456776de8388b2090de1c00ded4e4ca14f0387057826d0069cf39e6308546f0be3e41de904f9b0edcb51b466b1aa65717e6437511c0de919";
   };
   schulmathematik = {
-    revision = 74961;
+    revision = 75635;
     shortdesc = "Commands and document classes for German-speaking teachers of mathematics and physics";
     stripPrefix = 0;
-    sha512.doc = "c76da9875c1d999263c55704e2d3cb8a981fee5fd4832dc11fd8eef26561c8fff6bef5dc12cc8ccdd280990b6594311e5093e401a2b7985f7f2d6643f3750fff";
+    sha512.doc = "2cd6612ef7ebde1a721e8750986dc355b6f75b52f10334bf1dca20fb2b489085679ae5ad84174be4e48cb0c935e72d20e5981b2b78cf8f3b5911f75bdb6b392f";
     license = [ "lppl13c" ];
-    version = "1.7";
-    sha512.run = "ada01f5fcb776c5e0a547cffecffcd8f26c9d6cd7a595d8eeecef728c850f3e6ed932997a326d5f217c9b60d87d0dc1889b2d0cd96dfd5ab40cb8488e0ba16b1";
+    version = "1.7.1";
+    sha512.run = "56ddd366c43c7a17f1cb996c32bae8c0513442e6112d58f7b7436657fde0a178a8075ff9cb261f3123835c0ae4dad3668acd4ed255f6e5560b057bd6da5fb821";
   };
   schulschriften = {
     revision = 59388;
@@ -44371,6 +44480,21 @@
     version = "1.3";
     sha512.run = "6e78bca7425e0b23d7520af19494d9de303b86fae7a013ef85b2d512ee86be1f478ede2293650b435ab579811e444b570995e2ae8720afc60b42c0c26d7489a6";
   };
+  show-pdf-tags = {
+    revision = 75482;
+    shortdesc = "Extract PDF tags from tagged PDF files";
+    sha512.doc = "a1d80263813ad6e9ebef52e27294f4d34fef7e05d88cf4a06e919b0a6c36e1c013bb0582d4a750afb0c8b6e66aafcf6755168e04d9ccb9de921874ffcd1ecd7f";
+    hasManpages = true;
+    scriptExts = [
+      "lua"
+    ];
+    license = [ "mit" ];
+    version = "1.1";
+    sha512.run = "41d96947db60245c849a73dcbdbfe1a81db58c3d5f07ca610af827a323ef8a621aca117244f2eaf1f086e592c5a48367cadb30b9ca2c4c8c27ee145a7d0cd24c";
+  };
+  show-pdf-tags.binfiles = [
+    "show-pdf-tags"
+  ];
   show2e = {
     revision = 15878;
     shortdesc = "Variants of \\show for LaTeX2e";
@@ -44620,16 +44744,16 @@
     sha512.run = "c67e9200925ac86386efaab35a8edbf20f0fda700c00c3b0350eadbe62f39fc02f502493a73acc768a4727ad1162561d7baf38193d57d1fefb4c8083ebe38c35";
   };
   simpleicons = {
-    revision = 75301;
+    revision = 75630;
     shortdesc = "Simple Icons for LaTeX";
     stripPrefix = 0;
     fontMaps = [
       "Map simpleicons.map"
     ];
-    sha512.doc = "8de501cc2f06dde638b590d1293d2a9ba2d6bdc51f62f4c518edd95107a65894628c2bbbb79bd06df63cb8e6b2e5c8afd654b0e91d95c9570494a66ee29d9843";
+    sha512.doc = "861cce4a21e0db30207f98b575463a27334f10f676274f1600c587bab0dde841762a8be765470731b9ab8458fe60ea3dcf6e364d2387a698419a261263380a9e";
     license = [ "cc0" ];
-    version = "14.14.0";
-    sha512.run = "8274d833e164bd11cc1cf31d4348c215ac75d4b0d66bcdcd45e32c56488c303b91400a995cb1aef195ff30afe56570a327bff4e625aab4a3bb752decc1020de8";
+    version = "15.3.0";
+    sha512.run = "478512ad7eb482bb957a755e7d8663d6c983a6edb666a0044083ce1ac6f73add08b8027df9c9ef1c04c1de0863959c094661c39d5ee4fcdf697dc219c8955acd";
   };
   simpleinvoice = {
     revision = 45673;
@@ -44640,13 +44764,13 @@
     sha512.run = "8d3d905dd9dc418503bde7cd51c90ff6fc6f688502ff871040f9eb6bf96b6c1ef999d3dd98b16c8739ce9518a22a8e99a23b5cc66c437504b3837c30ea19cca1";
   };
   simplekv = {
-    revision = 75371;
+    revision = 75515;
     shortdesc = "A simple key/value system for TeX and LaTeX";
     stripPrefix = 0;
-    sha512.doc = "29145b9d8422fef80c50b19d1348330eaa08b1de980d12273a67e6c1120072e4b3c7d48e82cb6564e0d9cc290236d3c27fb2f3e4ae8eb6d1bc61b99d50550cfd";
+    sha512.doc = "f7857c39418a380bef8483ee424c7b07acde0a172752f830e2b96b19f72eb5215c05cd60d011d2a73ccf4609bae595d78c17fead6b26bb65023b7af619db1c45";
     license = [ "lppl13c" ];
-    version = "0.31";
-    sha512.run = "7b45c8ba6778f534ee65cf73f3a93a0c9b3b69fb92e13882b4fd4e91e48db8d9126201a3893dcc2329114266f067e0c79eb87175f61162a93ba38327ac25005c";
+    version = "0.32";
+    sha512.run = "14f8e0beb91aa97e941a313bef26fdadae72f6006263bf736e6183d02bc358c3b7528791e278ec644b627330a0b0fefd0c3499b34009d9c4cc6bf508e602786f";
   };
   simplenodes = {
     revision = 62888;
@@ -45231,13 +45355,13 @@
     sha512.run = "44c467fc1de689bc198acfa224aa1109c47bcdfce8b161673752f73d59877465b0c4b87f1fcd4a8f589a78fb05ef5efd42edaff2fbfe7910a1ab7b409d9a7e5f";
   };
   spie = {
-    revision = 75301;
+    revision = 75447;
     shortdesc = "Support for formatting SPIE Proceedings manuscripts";
     stripPrefix = 0;
-    sha512.doc = "e7f1268a434dfa14849766fd3499a130a64e5404414fadadaacc1487d85831f509d526fc760e485b06495864d2e5e7b29b09a269ad6548d48644aad0389a11ea";
+    sha512.doc = "0dbc0b3ccc7cb4a65623d59ca35d04b0c217a8c3e1f977f5a7a9adf14805c92a017a6019ffc6babcda01211859eb78177c9f95870cfe5183ecc2dee9cc9247b4";
     license = [ "lppl13c" ];
     version = "3.25";
-    sha512.run = "b52c2d37199d1b4bc9ac58a02bbc03cef1c9f9e57033febb05bf250eda5b4f2d6e185712c218be6ffda44305227fb2530d3eeadefd1bf26e95277392d43c59bb";
+    sha512.run = "7fa7cc1875dff41277fa6d2a7d643e7fa014fd7d2fc306856a853109f08062c1d4031f6a21878a96e4dbf71329915021b2d90a0c861511a8ad7864736a5d4023";
   };
   spix = {
     revision = 65050;
@@ -45855,33 +45979,33 @@
     sha512.run = "a92eadf53e3bad0a1e54246b75b10c99d84dc509ea31cc9fb30ed5541e3d757afcb60aab7fbb7515be335a2caa2f29d7fc211b561f073e25a8a1cdbcf90d2d5f";
   };
   struktex = {
-    revision = 47931;
+    revision = 75565;
     shortdesc = "Draw Nassi-Shneiderman charts";
     stripPrefix = 0;
-    sha512.doc = "261a9f7ef5036bc8eebb87ba503b604b158647e82e88844758be506ac5d389103661f681689a836c0048529446bad0d6537a6fc6ba273dd2ed29abee40336360";
-    sha512.source = "98b06394519aafc81a565c7b12fb1ad86856ca447cb5ccae14aacc95bded9663a72bea301e7f5998eb9cc2a6358c978881736e564c3672eef456c6c44efcce0c";
-    license = [ "lppl12" ];
-    version = "2.3c-0-g7d3fc5b";
-    sha512.run = "3d81817eac5cc8b8bd468537406db6a26fecdaad1db269c2ceed582cae84fc2b549eaf527d4c356be7d4f2f16f9db4746251e9b69db0f0fc3cc8acd9f39d1f50";
+    sha512.doc = "df7adbc78b22c16f18dfc395b9cc1da9a8d1e0ae6c07c2861b2773ad10a6d56ab3bb1611778b5e874fa5129ff31383bed7331cab866dd2bdb7079daa3d2f3902";
+    sha512.source = "3f8951d4f1af6dfd3e066786995e2f8382c9fec076983c85c271bc38fa4edc7f8b8eab807f7566e0160fc50490989879c1e45c09c5361ee821bc675813c18f79";
+    license = [ "lppl13c" ];
+    version = "3.0a";
+    sha512.run = "cd85b883d51856622d5df839ee5602393300de934af40560a60bb9ec61aa2815b26c07628a1fefe5ae88c46e9127a6e6f243919ab7371842788e6d955b7461b8";
   };
   sttools = {
-    revision = 74941;
+    revision = 75613;
     shortdesc = "Various macros";
     stripPrefix = 0;
-    sha512.doc = "c2040221f3c9e218503a05f866dd2ebd5b3044f476e5cdf0428175197c6d62d73cc8fed8316b19a77c14afcc7a3ff8b5fe978b5b5b89e900ebff86edf94bd5ed";
-    sha512.source = "80dc16f14e040e5ed1cd8335d61da48a662b1b3d51474b5f3530f4170fe1f40c8ce475edcc618d9a39b66a31eea133674fea50527f5b832bc4e7f3efaeb39fc9";
+    sha512.doc = "aa78d5298cfb22c7101c2197127c360a67b6875df3725c3fd928b10b818b4e55bcfc3a1637094d9988b17a06dd7e7324fbcec153fe7d92ff7bc3b6f9eeaf9716";
+    sha512.source = "72ada8096f07c895b49eb1f8ef3255d616bae9f6224e49cfe6c529d55dff1b337bc5efce82757e04747c8adbfd773deb187f616f1dff55c598b84279b0c23d4a";
     license = [ "lppl13c" ];
-    version = "3.1";
-    sha512.run = "366ebaed2e2f390d431f46b70ba2bc8b9332aae3cc75bcf7e343b1e622effe2f123a3055e2ba8b2e3a9b9957b8fe5a948954f537b1e2a617caa12cc9759672b7";
+    version = "3.2";
+    sha512.run = "d8eb30504ce333d2c6d5b98b2c4795761fda5f6bf483fcd5deb75e7eae4f13add1e60aa37e89cb70246031c75f7084e9c261ea7e3abffd3336d6b9d597c00c74";
   };
   stubs = {
-    revision = 70341;
+    revision = 75437;
     shortdesc = "Create tear-off stubs at the bottom of a page";
     stripPrefix = 0;
-    sha512.doc = "70e33cb97d9496fe47e9b431662fdab59c1b84e7f9332ef76575e381557899152478e7a20601b4fcbaa9255cf0c85f956de48f14867edd126b9c00680c222164";
+    sha512.doc = "4300949d1ed6c58efbe592e56758483738c5b45da85c6bb8f6dd76b46f95e0e39eb1c7c57c506f9984439167479869be7c2d128edc54b10f1385d1e0c9f6581b";
     license = [ "gpl1Only" ];
     version = "0.1.1";
-    sha512.run = "c801c5a46814b26571698b6971085631943fe70b18f741f2625e273f4bb4f143eb3210ae37616d185728c60f28b75f5be807123278d00c0f39c2b3f275568c1c";
+    sha512.run = "2882ca55afc924994301bb7d125379d3f0fa85002378739d030a54bf127b2bf52d77edd88c8d7e04743844d07310f84b788df09bf4cb8b355ee19f92995adcae";
   };
   studenthandouts = {
     revision = 43516;
@@ -46401,13 +46525,23 @@
     sha512.run = "3fa23536373a41957d985e5a0aac744473459d195c1e7e00e60f2b4aeab15d8f150bc76fab05068d5ae4994ce52ba4dc35380ab042cc9917a23962b2f0a7094a";
   };
   systeme = {
-    revision = 75349;
+    revision = 75527;
     shortdesc = "Format systems of equations";
     stripPrefix = 0;
-    sha512.doc = "f98439a9a193eb3cafb6ac39c522d9ecb5006eb3fd69fd7402543011393d4a05e656420ea7cf406bd3e12e350c9d6f2ce4f704a8cb4c1b8edc75e2d53d547984";
+    sha512.doc = "bda5c6315765ccb05591f22528e3c06bd19c294a48836fac58c1eec8f083f84fc200c2a9a00b72d85c586df967f6292bfd093ab99b2f7cbb7a08201a426c0c1a";
     license = [ "lppl13c" ];
-    version = "0.42";
-    sha512.run = "a887b76bc0e557635b5cff17ee9df601f3656c7d058baf5907d4c24e016cae36f8c08889916080db9f948e340f5f262221f46543977c44dcc7788bc374affd75";
+    version = "0.43";
+    sha512.run = "29fb6a883a981da46ed21e82eec07724612597a11460e41fab2d136a898c8ee01e474f34623582d9e6c499d3a68c59911e0af1ac06a5086de4f11635698f1002";
+  };
+  sysuthesis = {
+    revision = 75666;
+    shortdesc = "LaTeX thesis template for Sun Yat-sen University";
+    stripPrefix = 0;
+    sha512.doc = "295578da4d49d54375bb4c42bb52dc5438674b488d094da401e5d8561dcb3d050e4e4b0c1e6844a4bf94f8aba0a92c27b4826c3273e036304c62abc82a431ac9";
+    sha512.source = "a713731ad7ed418ad36e1aa439e34649a77d96dd143536e7c9151bbde479c6861a0b90eec1fafbcd052ec345c234cf6e9441e732a1adb0c2799e45befdec022f";
+    license = [ "lppl13c" ];
+    version = "0.3.0";
+    sha512.run = "d923983259cf8b1f7086a39d711301e8aaa26c4808723b1c1e77fc20cb7751759491e75bb7ee35f0bda44e2286c6eb23c00044195c6030b15b3d368c5cfa4365";
   };
   t-angles = {
     revision = 71991;
@@ -46669,14 +46803,14 @@
     sha512.run = "146c2e957965fb7ad9976a4b3b6c40d28b8d0cdaf0c8b9627f51dd55ba88b32ad7490bf000bb853a416b5dcc091243b9d6e92999431327a05879adcf89809d7f";
   };
   tagpdf = {
-    revision = 75244;
+    revision = 75634;
     shortdesc = "Code for PDF tagging using pdfLaTeX and LuaLaTeX";
     stripPrefix = 0;
-    sha512.doc = "14dc6e2ec3005713768be1c1578887e9010c8ee8ed62b56c715ad944a7120e150280d1cbf7a5c6b08c0857211e95ea5797541d65c70a5785c1738e5cf63bdfa9";
-    sha512.source = "262a3b5f599f564e702f6a2461a01e71d91f84053e632304455220681a3322730680191374cdfb3556aa84304bb839611d6707ba22ff5d5aa6c9f7e5896234d4";
+    sha512.doc = "51657d6b48363306564827af1921238c55c6a28029e0154555031fc20b1ff6f007d6bdf4c536703a2267f5a10634204683c61078887e72c5de91ff8b0410aea4";
+    sha512.source = "675888ae9cb9c4f4e120b9cfc6064e26aa9a44bbd77dc334540d674a841b4fe59ded4fa09b926c26b35286671255c819f67aa17cc71b1797271b9e8a4ff57792";
     license = [ "lppl13c" ];
-    version = "0.99q";
-    sha512.run = "ad7c82ee90f81f278efdfbb084049ab35bdd72ff0314f9f0dcf9b303f97ed81548d1c65127fbb6768afb555696402a33318dbdb4abbc322707e5e9ad05170eff";
+    version = "0.99s";
+    sha512.run = "d5a6814eda4e22ee722fc10c0224fb5a995dccc4df9adb51ea0c023734c00e668d2c51661ddcb79efdbdb54a2946a92964c53abb13ae903556af217cb1b1a690";
   };
   talk = {
     revision = 42428;
@@ -46793,7 +46927,7 @@
     sha512.run = "82348df3f6dcedc17a3cd50f709d01b1f2b0e4be9345e63d40ee6ad2aff908f97c7d19d586431e3fe8399a8d076505ceaadb5afe0116093240a6e59a335934c9";
   };
   tcolorbox = {
-    revision = 75269;
+    revision = 75393;
     shortdesc = "Coloured boxes, for LaTeX examples and theorems, etc";
     stripPrefix = 0;
     deps = [
@@ -46801,10 +46935,10 @@
       "pgf"
       "tools"
     ];
-    sha512.doc = "c1ceb5be8abac94dc79b49081f8c5f3c599c88823fd179dfa4188f2b9596cdacd2a211f4dce474920b6f21d8f42ee52a8a6ef057784e484fa985e6d6b6830892";
+    sha512.doc = "6650a5826ac12a1bae8164c4b75ccd1f9db79152f30398c2b8a9fe6abeaecb8fe935c66b27a6e27a55d685dda7251c2121ef41e72ee23da04c45445ffa8c7cf8";
     license = [ "lppl13c" ];
-    version = "6.5.0";
-    sha512.run = "18c44f0d699d8be4568282bdb4902d03471627127215e7503219f69aef06bcb29f2bccd1b32904d1f4a57a77e9db9ee6bd280534b502702e5952dd3fbc7b25b9";
+    version = "6.6.0";
+    sha512.run = "e3355ea002c2a11864922fa3c51eea96c845184088253822374d035ba27d06b2ed9007c54108953c2e73784a021bc25eccb798b7402359a191738ba34b363835";
   };
   tdclock = {
     revision = 33043;
@@ -47206,16 +47340,16 @@
     "tex4ebook"
   ];
   tex4ht = {
-    revision = 75380;
+    revision = 75646;
     shortdesc = "Convert (La)TeX to HTML/XML";
-    sha512.doc = "62e792ea7d2371d220d6a9f29cabc9f27209aca3775dc6582977d929b8fe9abefc5e75ed70c50f64847f300b1d992cb53bbb1e09b7393591ef2c2a70b4340197";
-    sha512.source = "2e0588b320966408d04210e7b5eb03909d068184d3174cad1d6ffebcc75f2416ddb403b769443e3d13de73816c9a4846d8a2ba78ed833fd48046652be410f6b4";
+    sha512.doc = "a9ffa9e7a9c260de2fd025a2e580214f4c8dd6f0fb7a5fe9bf1953fadbc9b5b6a45c485db489e7e1e98dd5666bbdb666e9824926327358975b4ccc4ca9722a06";
+    sha512.source = "4abcd76be9a7d2d48c406438f085b916486e0b35314aa35205bae8a9428f72ae6460baf445c92e318ed61a34a128e71abc710e1aac5e1420960c7f531fe5297d";
     scriptExts = [
       "jar"
       "lua"
     ];
     license = [ "lppl13c" ];
-    sha512.run = "33dbede49e5fa5818b87f27baa085d3a0760dae9b9b588df37802f20b60466bbb06dad1efacf06e5266bd02536908e4d85b93f32fc964b8a17e0e94b6215255b";
+    sha512.run = "676b48d34a1f27dbde87de5f5c09f16ea0832b248e6e57940a28167d584418e9127cf805d7e3d2881e0e408988588e7fc16994cf5f53d71097c9910b19f272cc";
   };
   tex4ht.binfiles = [
     "ht"
@@ -47427,12 +47561,12 @@
     sha512.run = "fc73ce5601a10d638ea78fe815978d395001a73be75084539498644ac7f3fea0f3a57e95bd80e5f38659891adfd9c817e6068acfe04972a836938d733e0d4382";
   };
   texinfo = {
-    revision = 74726;
+    revision = 75615;
     shortdesc = "Texinfo documentation system";
     stripPrefix = 0;
     license = [ "gpl1Only" ];
     version = "6.8";
-    sha512.run = "575cd323b6164d6d13dbeb594ed5e8aae74f43a55b065ade0d9554329f7e78f02f5f9ce5d299b0b3615892f8abe8c2136733dc6fe83db8246c3f1982ac7629e5";
+    sha512.run = "325a011075eee75fdfdf700b2e55b52a1b34fd71e346b2e8c5180550d836a34300723ca950dc53a2f7a4fa861d5116367b7e72b31f4c29a23bc62162fdd5ab0c";
   };
   texlive-common = {
     revision = 74241;
@@ -47492,11 +47626,11 @@
     hasCatalogue = false;
   };
   texlive-msg-translations = {
-    revision = 74865;
+    revision = 75420;
     shortdesc = "translations of the TeX Live installer and TeX Live Manager";
     hasRunfiles = false;
     hasCatalogue = false;
-    sha512.run = "e70ead8a2ee4e00114df33f67c285c370eb2a1f24104430537ca165fbcd00d12e11abe54cd86a0c78f48a65fe8eaef857c6908d4463cad3cec125d363a36a705";
+    sha512.run = "f24515e600bbc99d6b3b08bc47f1a1ec49bc2fc2bd762e528376cc0e047665a957d7c7076f6dcdf9c85deb568d08effa106536535cb2953d9e9cc60703f6d607";
     hasTlpkg = true;
   };
   texlive-pl = {
@@ -47514,7 +47648,7 @@
     hasCatalogue = false;
   };
   texlive-scripts = {
-    revision = 75382;
+    revision = 75669;
     shortdesc = "TeX Live infrastructure programs";
     deps = [
       "texlive.infra"
@@ -47522,14 +47656,14 @@
     fontMaps = [
       "Map mathpple.map"
     ];
-    sha512.doc = "8823ec492670bfc9379e17619cf9dbc691a432318b30b12eb51741c054213f224457764785d9f94f52f3e76c1173e57ccc36d217b99450120b9b1f5637ae5bf8";
+    sha512.doc = "b3eff5a874f8b60aa054e4bf14ce64d053dde308b3fc06da5cf642df1825f93fbb4bf42b6ed8cdfc06bb192eaefb71457fece3a10de8c34db2ceb8f075b8ecf4";
     hasManpages = true;
     scriptExts = [
       "lua"
       "tcl"
     ];
     hasCatalogue = false;
-    sha512.run = "b0dbcd4e083df05638e6e8c97f44fffd6e89041bfd28ce7c468049a52c0957f4ac0057d671ea1b625a8a8dc1a10f6be9897fb00d25b7707714c7abaa9a2aa3e2";
+    sha512.run = "9e91640b40c0ff7dc0967faa564b6cc8c712f6b40711da60f7b0413effd9efb831038fa349c92ab7ec2f1a816de7e133bd34051e62b143a1db1a93362db8d457";
     hasTlpkg = true;
   };
   texlive-scripts-extra = {
@@ -47590,12 +47724,12 @@
     hasCatalogue = false;
   };
   "texlive.infra" = {
-    revision = 75215;
+    revision = 75590;
     shortdesc = "basic TeX Live infrastructure";
-    sha512.doc = "2fa2dbbc6a9e9f8c2e451fc65b120748df3b50e41a4f27d01bab2da36de554212a2e6d040d8f7c9ab36b1d05dc453752333dcbe890e40424fefbec260e1741a5";
+    sha512.doc = "a02605d66c3ae1811e6d92910a1e467bb1c880e495276d4bac7292324efd5a1d85e366eda34172ef7b2c7d62dd86d5ba7341f8fc7f0ef17a2d99cfbb6cd6d79b";
     hasManpages = true;
     hasCatalogue = false;
-    sha512.run = "765dfb3882711dd91eee80d4dcd8461fc3fe0791749fb3dc10e0eeb5101f82bd7168de9077a89fc150ab2d67304c2a10f99b090cc1900452a8bbc55d8f4152cf";
+    sha512.run = "b15bf9b4b0ea4d1d2de9defcb90064c141f24a280235956aaa5e361c0490591b9ec98a910e9c00e5c5c751009e54f728016030c43eeadc5db2d791a9db990f92";
     hasTlpkg = true;
   };
   "texlive.infra".binfiles = [
@@ -48253,6 +48387,16 @@
     version = "1.0";
     sha512.run = "92bebbf5a5e7ccf7be09c205d9007a780422c625d9a308eeeae50b2ec4ba3cc6755a37fd8a49e24b7a381894cc3791fbf50f54348c3ac584a2c0d9a693f93a56";
   };
+  tictactoe = {
+    revision = 75564;
+    shortdesc = "Drawing tic-tac-toe or Nought and Crosses games";
+    stripPrefix = 0;
+    sha512.doc = "88ab2e728cf2145c6449d97c7acb17e1ac21225bb76c81f49acc2bd22e546690a247d6f46daf14486c0095e75ee93d13f6ce8cdbf41526235aa47b6f9f564e8f";
+    sha512.source = "afff5a2cb8167e8d2669702ef3967209333c560a86537e96518b67e409f52daa59da139a27a171a5f467fb4f332f7fcc80c308b71b22ec641b935a96b274b615";
+    license = [ "cc-by-sa-40" ];
+    version = "1.0";
+    sha512.run = "efe515af49453a55c3e8236f9d624feb990b3af5435332c07dce3c81a5a86d087a9ebba86faaf0edf32052544ea541c909c632aa01beb543ef4f05692eec5b84";
+  };
   tidyres = {
     revision = 67738;
     shortdesc = "Create formal resumes easily";
@@ -48345,6 +48489,15 @@
     version = "1.0";
     sha512.run = "abe5952a90172dd74ddfd02834ec9fc632f26da00450c310eab2528d5b52750e80225219b75e778d1f87b2279e654bb743804da19ec7da91f12e4105f9ec3447";
   };
+  tikz-cookingsymbols = {
+    revision = 75636;
+    shortdesc = "Draw cooking symbols";
+    stripPrefix = 0;
+    sha512.doc = "5f8470b882188220be8c92feedfd8e80840debb033e56fb7f0912bdcaa58e476fb42ff4041e8dbddccd208932b18413db6a747219e8594225ff116d831129d4f";
+    license = [ "lppl13c" ];
+    version = "2.0";
+    sha512.run = "cb0671627b3efd1b8aaca43fca6bc1d31e167f93f744a290456d86a609a2a8cd866e30281dee0b5026ab952f507da7fb2f8b9f37360dbd8a2fa098afb375a9aa";
+  };
   tikz-decofonts = {
     revision = 74781;
     shortdesc = "Simple decoration fonts, made with TikZ, for short texts";
@@ -48840,13 +48993,13 @@
     sha512.run = "9da38e2e02c651e2f89a0e9ea917fc5147626026acc7302b7e32aa2cbee072f91311fbab73e44852a2c237290de76e560f2b45e88639936b542e6986d90a9b4d";
   };
   tikzpingus = {
-    revision = 72990;
+    revision = 75543;
     shortdesc = "Penguins with TikZ";
     stripPrefix = 0;
-    sha512.doc = "4931a649171d1ea46852a4621fed831a00410c8efec10b9acee319c870b8734b2d98fbc3d58762a242910bee1c18c4b012bb95092dd11cd94496b899a4d442b9";
+    sha512.doc = "7374741baa44d8fba452492aebd7fda31a5e54a24f724164b827c0b7a8609db518076331645db2e6d6686f52ec4162d7b4f935ff3140c8b4fa70f8e2576d1747";
     license = [ "gpl3Only" ];
-    version = "1.2";
-    sha512.run = "4d05519b0f0ed87a90f4fbad696a3f05b65bf025bc7fd96b2906a98d470f35a022021816fd3413e512dca5a44d881983f54cf2c1fc076984df1bf73b4363c1c7";
+    version = "1.3";
+    sha512.run = "d145f43774944e3ccc3be6676a5a1d5fb97e65bcb6a0c9d1bf7630542ea2a3a0e84ba3f682e39447b4f20235fa80ac41cf9ef25246a9468e69db2d99361c8d81";
   };
   tikzposter = {
     revision = 32732;
@@ -49158,13 +49311,13 @@
     sha512.run = "ba4c220f4a53089f8e6cde73cbdd7e1b8eb68f4828217dd5dbd3360086bb946fbfc30a993c678bb8c6e4987579016f610875fb2edc796fd19968c3940a0f4402";
   };
   tkz-elements = {
-    revision = 75316;
+    revision = 75523;
     shortdesc = "A Lua library for drawing Euclidean geometry with TikZ or tkz-euclide";
     stripPrefix = 0;
-    sha512.doc = "5157c8c16e1d5c56841b1a0cf801f0462d24dfca5e92611f6c3ad4a17fb643005ff5939f35973339230928f7358ac0513bc336c48796e2daec2a4016530d0e46";
+    sha512.doc = "5b2ca58112d482f039f4463855971b387fe576a4d2da564e00d69ac96e45784684b5b76952f2f462c0c990892ff18fbba16a8312d91359ad2212a01c0f40ac57";
     license = [ "lppl13c" ];
-    version = "4.00c";
-    sha512.run = "80a171cc1e611ce657ff3d679c3ca4d203379a48d4793a1adb3262f0a7daf2bb9a59535bc25d304006a7828a2303b80017aa90209bcbeccc75a3b1f6675363b1";
+    version = "4.15c";
+    sha512.run = "7dcf9eb02790aaf6830d517d1304549575202926c7f97c1226e6a50701ab5f48c541931de8e87c040f7cb0edace463974801fdd59f44f5b89c3ee553f36cc3c3";
   };
   tkz-euclide = {
     revision = 71131;
@@ -49287,14 +49440,14 @@
     license = [ "gpl2Plus" ];
   };
   tlshell = {
-    revision = 74646;
+    revision = 75412;
     shortdesc = "GUI frontend (tcl/tk-based) for tlmgr";
-    sha512.doc = "a370657926dba8d87d89ff51ce1c96bc78afe1e58a1da57087799429000198b501ea86872aab3f2791bff13156459499af24dedd7ad1d2fa47d045c1e481bd26";
+    sha512.doc = "5b382c339cabf618cf78ca3fbe93f0bdd249b19c6a5f9647e0ca81adb26d7b2d705ed44f104f8e786dea7e305bb8ae95ffc16a2c1e8778e84a21e9df0bf2ccb2";
     scriptExts = [
       "tcl"
     ];
     hasCatalogue = false;
-    sha512.run = "d99e468b446113d1fc75c052539a978463c9e80fa9f128aef42f7b862015870c1f9aa97134a7ab3be04b5e1d66672208b56e8b3ef5031aa9145742666b99a753";
+    sha512.run = "b69a7b528e3222bc4f1c27f0b400b964868ecfe4f7161edf887e6170dcea3ab621326dc4b441332ed56ce04512a31efbb77ea6e4fb90da9aede9e99e2db19abc";
     hasTlpkg = true;
   };
   tlshell.binfiles = [
@@ -49398,6 +49551,15 @@
     version = "1.1.0";
     sha512.run = "5174ea1b9c6c02fb8245db5315ccc7b65239d1343f719ee23428bd530dfd70edf26822bde25d672603d268a63360ba31b4a9fdcddf426b82eef440cd7f449d8e";
   };
+  tokmap = {
+    revision = 75599;
+    shortdesc = "Iterate over a token list expandably, without dropping spaces or braced groups";
+    stripPrefix = 0;
+    sha512.doc = "273b9d4fd843df6f067097972c460464286ba5bdf7b6ae4081140bc66ceb6ec4abfbd9efba7cade8ebcf1a5bc897fad4f9637750ee137e875186f059a9ff7ded";
+    license = [ "lppl13c" ];
+    version = "1.0";
+    sha512.run = "a1e4c235b3af8e6fb1e002c459e9d7f564cfb563b84cf95a081933a21deedfd81667a8d7b60db9c08b3d4776ec30bf87972a2ed777a92bcf48bec9b89c6f44cc";
+  };
   tonevalue = {
     revision = 60058;
     shortdesc = "Tool for linguists and phoneticians to visualize tone value patterns";
@@ -49418,14 +49580,15 @@
     sha512.run = "af5320de678474075998f9497be0b766e826b0105b344939a66c5c1377e7c345623e2de18b73cb43f93c8edc241fca7a99fff1ca4b6bd3dfba52bf2ff476f18f";
   };
   tools = {
-    revision = 75374;
+    revision = 75470;
     catalogue = "latex-tools";
     shortdesc = "The LaTeX standard tools bundle";
     stripPrefix = 0;
-    sha512.doc = "fbabbcb5c678e9594edfe767f143309764e93a2b990ee5d8a35beca7381a657e157f466cb93a6fb7a60be8649e7925bc5117f42034364c5c97c8ed7fc240e72c";
-    sha512.source = "4ce963c135899cebf4309287c7621535dd4df51e0974e2d2685d709c1fbc4cac6c3c38da6c411cc81bf45d42232a81cceb4a11931c5d859c6f27f388a01129e6";
+    sha512.doc = "faf46956525b6e47dae860acdab5a3e5d50d35fd1c2cde4dd09b3a044dc737ce3b6f52d0ca267b64af01638d5be76261b646e1bdc3d4da3261ad47b1077f1e98";
+    sha512.source = "0aec5a7f001772a503c0d94923f8aff367f0bf424f95b3f6a9606d640958b5026f219fbbf9159d48251ed9d7ca34c04ec9c010a7586efbb56eb82b565981afc1";
     license = [ "lppl13c" ];
-    sha512.run = "daac4e663925d78f384f4f1627d78b9bb7552fa5c554fbd3a2e7305d2c5f9dc61300a0107729145610e86304cbaf1e37206f0232ab7f3270cf1edc675aa1b6fb";
+    version = "Patch_level_1";
+    sha512.run = "74536120b8dbf98f615513b8e98e9a83586cb26d296b201de8b6329eaae1607d106aa3bedd7d196db38d70c79b7a2aa6ae68603dc148d2bfc4d08ce37373f8e8";
   };
   topfloat = {
     revision = 19084;
@@ -49685,14 +49848,14 @@
     sha512.run = "5700b0b8a95b244c93f17c5e1bfc74d4defec842892eec358b308dc55f45ffd5bef050a1ed938c9100cad771ce5ccd53bfcc917083a9ba23a60a3b339d241f2f";
   };
   transparent = {
-    revision = 64852;
+    revision = 75593;
     shortdesc = "Using a color stack for transparency with pdfTeX";
     stripPrefix = 0;
-    sha512.doc = "73942fa07c9bcc6e8f08b91837f96a3c781f2f60443078b67232092b98e0bfaab07e57bd43e54345df7fbb9ea20bba8bbbc10c9dc58d5cf2d0b6f6bed469d894";
-    sha512.source = "b37938a27dce42366234f7ec2ad1287e4864f53426584ae72dfd801055a06dfd15cd7abffcc0908e22971b01eafe11521c01eaa36a9d0f15fa8b1e61d3d250f2";
+    sha512.doc = "eae6580ca49992e832b06127a587622be250011187a9cbfa2e785c6ffbad20f3f7400679862b547a201b05667566126c1baea3e4105d847e9c11bb2b25fa6a37";
+    sha512.source = "ed9968c2bf0d0980ebb61eaba9e1d0bf1ddc1ec585adc6d7027596998884591a375c6d05964a3f9bc0b657a51b3372ff9e5a3a202464d92728aef10705e0b99e";
     license = [ "lppl13c" ];
-    version = "1.5";
-    sha512.run = "58ffa6219576a994955be228a412835c8da328c351ca0cc5dfa9d3a9fdfe8b38324890ecde9ec8ed9ccc49231169786d704ef65cdd3dfd860f5aa761a18c57d9";
+    version = "1.6";
+    sha512.run = "65aa526c12691eb2abfd9468157773ad010b583545684a2b9c3fbac9d975018baba9cac609e134a213c076a9ee63e09f41c61c824e7fdb7ad99f4a82b10e3035";
   };
   transparent-io = {
     revision = 64113;
@@ -49766,13 +49929,13 @@
     sha512.run = "25e07373c53a6d4c92a5f2f19fa0d70c86202435863b8b3cd036f2d12f74a477a33cca6508794f67256a877117bea821a11b9bff235e1a894c90b71810bbcca4";
   };
   trivialpursuit = {
-    revision = 75119;
+    revision = 75600;
     shortdesc = "Insert Trivial Pursuit board game";
     stripPrefix = 0;
-    sha512.doc = "b61fb48ad4d62e3f0894fd69b580952a568a0cd40be147da40c9be1c3fac79ecc2d5b9c81d103338151eea00b6246f9b7d816a63fe6312d5c0e426759551b007";
+    sha512.doc = "f9bd168c6e73aac0dbab055c92cc6b337bd03f9baeaa96ddd4a0b00fd717503dccf838eeb87e15d90f155eaee287c4c2d155b9ba9681e8fa2b1eb5cbbb34a80e";
     license = [ "lppl13c" ];
-    version = "0.1.4";
-    sha512.run = "24c30460c80153a5047e96a40f311873f2c460b23a87e6aa1b987b69eac8ab19319ff8ad309e2d7f188a94a95bdfcc43acef21167f8ae8a96c5372196c1e9350";
+    version = "0.1.5";
+    sha512.run = "c0df6e86bcba7304c0ac9e17b186c3fcf61efa0c4036b4b066487b2091fe35acee4121fac794213f3a04cec0e68634785d33bddf435fa114ff19ac3d579b4b80";
   };
   trsym = {
     revision = 18732;
@@ -49908,13 +50071,13 @@
     sha512.run = "1216bd48fbff316d27b9c3b3bfc9408dc116b7c741b14752d674582ea4c4bb1ffd7fa95d3d53bff2e88339d22836339b81d398198ba7e4b979a8afdb94ebbc51";
   };
   tugboat-plain = {
-    revision = 72675;
+    revision = 75521;
     shortdesc = "Plain TeX macros for TUGboat";
     stripPrefix = 0;
-    sha512.doc = "64435ccbf6be7d4cb3dec523217ee383b810cf67c45f5745ecc785aa7cd4163607df8d0e2b5200f7af9c3650c6884718899d04938947613231c16007171043fa";
+    sha512.doc = "b22d26ea6e223069958e78f12012b4f133124b0a3b232dfa4bfce1c36c21296f4e6cfb96e1ecf7c56ad5b7bc57ada83acb266a26d0ba11ad4471e409e11c50d1";
     license = [ "free" ];
-    version = "1.31";
-    sha512.run = "d4cf21d3dbc8be3e4c68efe79eb1fb4f2482615d20edb49bc8d49b41114ffa0ecd3f3a263626422fa4f0083b01d4b6b86091538fbcfa00234382a07c9a83d1d2";
+    version = "1.32";
+    sha512.run = "0fbc359cebfebdccc598d774f1aa5a7246ca06b0c3b9de4235481fd06f7b1441ac4c806af5d688d35ed9cd2a3e50e40a7f9ec94ada10fdef03ab465a68b8dada";
   };
   tui = {
     revision = 27253;
@@ -50251,14 +50414,14 @@
     sha512.run = "0295f6188b02644a76f31087de065acafcf6a0d40813e1d6814294bb74f565823c4496a238c37678fc03dedeee4a3ada072dcf171b225110d1b9d48ab9f19c82";
   };
   uantwerpendocs = {
-    revision = 75353;
+    revision = 75385;
     shortdesc = "Course texts, master theses, and exams in University of Antwerp style";
     stripPrefix = 0;
-    sha512.doc = "904ab46e6ce6bea6496036f70c1d32b000796960ef1a2016970025212d4da426f259bf57c3deeec47381d3ad766ceba59503e6bce4b87e3515c0ffbb330b393b";
-    sha512.source = "1640e346620660ae01453fac7ba816dbb95b33923a00880ac16dddaca880457a04faabe57d468407aa2bfdf3246228348da5a0503007177776acce68b5f73856";
+    sha512.doc = "3d0214d1c8bfd557111bf958c7c55b54bbc208a716c3eb44f5274f2df3549dbcce183cf6e3e5ebca5b237441a2ae8d64da9b465d05bf50fb4b3899a5491a4d66";
+    sha512.source = "24b87940679ef71eba6946f96933b0d90d1d5a668300a4ffb06d0d1dd5c8f41bcb04267b399c0bdb8d71732b66ae6f91b7b944165323271a04c70f6d4c7ea299";
     license = [ "lppl13c" ];
-    version = "4.10";
-    sha512.run = "5e2e0f46e99b9a94e3d54398949baa2313283aa664498ae9cadf8f0b4146d9c94c2074d069dbbe6062a4cc3e8d1a0ea605c5a7ecdcdbcdf6c8b58ac005cdd9eb";
+    version = "4.11";
+    sha512.run = "af095866743b74649b885198ba1324515f80542140acd05a063f5fdc296bd553931dbe6392162003589c0381bc14aa9e1c2d69d96bebcffe1e294634a28ecd38";
   };
   uassign = {
     revision = 38459;
@@ -50704,14 +50867,14 @@
     sha512.run = "9cf9a73ba3c2190da7999c3b770e92d8afb43c640d651173c126e930155e9f87f371392accd4eadae8922ee846a5e02c0eeab845561dea943b34b185164bba3c";
   };
   uni-titlepage = {
-    revision = 68917;
+    revision = 75392;
     shortdesc = "Universal titlepages with configuration options and predefined styles";
     stripPrefix = 0;
-    sha512.doc = "1198414d70aac8b31e23c73bd167586be5bf2f2745ad492fe516381a1e202e9e0720a389fc8c12eec2a21747f7e5c85fd754243b09dd5a008b2dcfa9a7257e57";
-    sha512.source = "3eb42ea4fc401d4a55362f66c96db5295fb6ee66cfd840786ea5aa640c9f2b92bb5718f614d832d7e84427af20334be407ab59e155d135212a00769bbbd50038";
+    sha512.doc = "22014e77d163aa360eec79ed62deae6d1d9511183e9c1bd058c1834ec21e2790bb2203cdbad8d0700acdc32f07edee1ac19741cc5cec57752ffbce2efd1d5ea6";
+    sha512.source = "9d4898d12c25f9930f7c7015bfbe98ae2ff4d1b2c5c16424c76de0e50c56162a026a1b2a0adcc19694ad58dcbe2d15e5cd1baf5e108cd4f0746ae34df7eb226c";
     license = [ "lppl13c" ];
-    version = "1.2";
-    sha512.run = "980f748d37b5b4a3118b1f34db2957b71cdb7551595cf7673e64d75b70688e882b90bd83132ad43bfdbbbb2bfa2752fc2028f3164fb9ee5e9565b84740b303eb";
+    version = "1.3";
+    sha512.run = "e9c3bc3e15366c6d56aba9abd24f53dcccd014e6eef9099b1c8a8c1822e73ea7d86c35b081d80648cb5313014789d520837dc19f8d0956661fca088e32b1a09a";
   };
   uni-wtal-ger = {
     revision = 31541;
@@ -51115,12 +51278,12 @@
     "uplatex-dev"
   ];
   upmendex = {
-    revision = 74401;
+    revision = 75593;
     shortdesc = "Multilingual index processor";
-    sha512.doc = "fe4140b355ef2a7cbb3866649b6d6e1130c138f71677f15a37cac0e2a67778a7bdf169d3b78b2696c7635a8aaa227f86ca89e36e73773aa1d35582ea59008711";
+    sha512.doc = "5fed613d1016e644b143332cbf35b327228723a9393b0e6b937c36880117bd22a1869cceccaa5431cb62b4080107e90ec6e642ee9ec1525fac6bcb8c9dcaed0e";
     hasManpages = true;
     license = [ "bsd3" ];
-    version = "1.11";
+    version = "1.20";
   };
   upmendex.binfiles = [
     "upmendex"
@@ -51803,6 +51966,15 @@
     license = [ "lppl13c" ];
     version = "0.65";
   };
+  visualtoks = {
+    revision = 75574;
+    shortdesc = "Typeset TeXbook-style visualisations of token lists";
+    stripPrefix = 0;
+    sha512.doc = "4626caf4d171c6c4630af0bcd2e61f9471e37aad596c16cdd55ff425fb2fc68ba866f9bc6d6f044520c0612d8cce4041fc02807400a9a2a8cc48d073d81b8adf";
+    license = [ "lppl13c" ];
+    version = "1.1";
+    sha512.run = "b90235e3d72ad9417c395e9140d86d883f0b87b780be7db2d89de482f4bd8cb7e0e8d3ed12522acd530875a339c372b3f6d0845288068662ace9b8eb5e0bf0bd";
+  };
   vlna = {
     revision = 73908;
     shortdesc = "add ~ after non-syllabic preposition, for Czech/Slovak";
@@ -51928,13 +52100,13 @@
     sha512.run = "2d603ccfa92e8ef9abe91f5afaf490c7c8476061679f7a54c22879bb90b4d874f9e0e533e25aafb94fee2ff512f689ec96d25ed7ed42d0ae90c5e05985daadeb";
   };
   wallcalendar = {
-    revision = 45568;
+    revision = 75649;
     shortdesc = "A wall calendar class with custom layouts";
     stripPrefix = 0;
-    sha512.doc = "e4816b91f08a26e99b03892b3d70f4d81110e476461dec505225335d46955f9f3790d883faf19afa4d7a31ff05afac4fea870e37299f45827c5a8155d4bbaf4c";
+    sha512.doc = "634f12dae1c28f5a0816b90c8e5e1a5216c765c444229a9cad01f23e0e9c116c9ce76a1ca81d7a763dbfff493fd5c98411f2b3b8a1e1129584ae3e0a82b947a0";
     license = [ "lppl13c" ];
     version = "1.3.1";
-    sha512.run = "43a682e78a3a80784180dfd84627e5584af9199bef965bb5551b203df7f939512d4307c450ed1ee55caab611154c1511fc339831da2907527c06ab738350e05a";
+    sha512.run = "90f91bae81b0975031ea7f349b7f55bd902303708be32af21af409a48ab2298a2c10a5fd4ce0aed8bb303916475b516e21e74f1e060eb6722d456b135132b771";
   };
   wallpaper = {
     revision = 15878;
@@ -52065,13 +52237,13 @@
     sha512.run = "7102186b0326dece11772847b9f3ae986c4ed7a078281533a0d5f65ed9342555efa554090fafacfba6e8d1684b1d3b16faea0a304cdb1dd12341ec1f88cfd126";
   };
   whatsnote = {
-    revision = 72966;
+    revision = 75447;
     shortdesc = "A LaTeX class designed for taking notes or writing books";
     stripPrefix = 0;
-    sha512.doc = "13d948adfdb4cc2aa08165f25f395a034fdd58eab62d7efa73c8d59fbba8394e5c52040cbfe263e3077732096479d512c1ab425ebe660f2a9a0b94726cfd2446";
+    sha512.doc = "fdcfd70c93f0e6a6834f9404fc35d487745034b73acd6184dab565b4d6bcaf948a169ddbfc12228addc80b8632b6a2b2191fa8a5ce49705a5a8280fbd510bade";
     license = [ "lppl13c" ];
     version = "3.0B";
-    sha512.run = "735fa48d528edcd7884da1f3d131d154e105afa361c93f7b4bf16b55f950ed9887f9ef30847ced898795383bb91da81914eb962570ac51165a73b7f7c73bf588";
+    sha512.run = "b3427658ecf28fa36fc6a5feca8f12b4925008125beb662fecd416016529ad6a5252695fe69a2b6b1eb1663fc2f6a4e40b1b9ea9494f5889cd52f1dd043704bf";
   };
   wheelchart = {
     revision = 71928;
@@ -52914,14 +53086,14 @@
     "xindy.run"
   ];
   xint = {
-    revision = 63562;
-    shortdesc = "Expandable operations on long numbers";
+    revision = 75447;
+    shortdesc = "Expandable arbitrary precision floating point and integer operations";
     stripPrefix = 0;
-    sha512.doc = "a1ecb80e4ebb43b5b3979493f426b89d7b952c03a388f3eb36d3496506820b97e15926736f44f94195336224e3d382139458ad8c6f6060bb5129ce4edf9d3e39";
-    sha512.source = "c05b56b92a09c51eaa9a3e12bfe52e85408efd97175a2ea8f1c504bc5fcb6800776360e9453b970d048e97b129da2316ae5fd5c257978c3423bcee04f5c864db";
+    sha512.doc = "0811ebce10dd67471386e80b9fc4c7b12f0c97c17310f4bcd4889709c222c155ef79a54d5c2abcfdf148eac2ee219045748248d96491235bcf41e825ddd33346";
+    sha512.source = "513872517a8db6d38284a6ce5186fb0fed7aa86d567cc22980adac4ba346e87a759fb1c5b5f0ba4e05e956a4a587b06eab3320f0c80b8f3ebeb2b9ed5d8b43be";
     license = [ "lppl13c" ];
     version = "1.4m";
-    sha512.run = "7c98cd18683bc57dbae80c74fcf30995519f5c6176b5af4865ecf3adce844ac0a58c5cef2bb96e30f9d244da37effbc0b164a544dbdfb9f69ef0314c0be1436b";
+    sha512.run = "2b10dfa7bca9cb265bf74f70c7f75b629e7a49912dcaa2939066e87544ef96cba31b993499105251c4230518c06db7a6fe4c3d459915a144b789389b879dfa01";
   };
   xint-regression = {
     revision = 75111;
@@ -53644,13 +53816,13 @@
     "yplan"
   ];
   yquant = {
-    revision = 68997;
+    revision = 75563;
     shortdesc = "Typesetting quantum circuits in a human-readable language";
     stripPrefix = 0;
-    sha512.doc = "bd0f9428c7a0930b6d714ba69f0020217021283021b9492bb71c2077fb70e86f3a49694251f88e91605604bda7049ce1f06bf1ecc1b668c63e080d1bcb087fd6";
+    sha512.doc = "49e2bc94d52d1b5b6e95009cf24686d64ba95028d7a95366ee2d855b63038b5de037781e2d7cb909e2be3e0d22ef94c7ac6af7d4d5a230a29a4ee4713803f58a";
     license = [ "lppl13c" ];
-    version = "0.7.5";
-    sha512.run = "2d9dbde5bbc12186a054624f4dfc30ab9cde606440e5568de12f9bcbc0f0c7f872141a2f1745e2f9729884e59e8c36ffddb77ae5b813cf837ea7e2ebea7d7109";
+    version = "0.8";
+    sha512.run = "302e1c9e570c36b1a50f6945785f5b458ca621a7623997dcb6ddfdb3995e9c1fc6ddcda7f9426033218ebacb98e07a1634f0518e81655d3cd5982915f077dda1";
   };
   ysabeau = {
     revision = 72800;
@@ -53832,14 +54004,14 @@
     sha512.run = "80816556a2e23cfd8345b7d22224142a5448105ccc5c1143f33c4560a4e4ab432115c2fc47c5d4c6ba599031f4c36b481465a5fa7b32afde888beac69a6e6c62";
   };
   zref = {
-    revision = 68278;
+    revision = 75450;
     shortdesc = "A new reference scheme for LaTeX";
     stripPrefix = 0;
-    sha512.doc = "24cf22b54cb13e1458266f4962ba589fa9385f3b8d58493747824d815c372cfa6fa8a8a24d0310264b299ce43148ca001b5c6b73961d1504e1ab6e8a4ac246c0";
-    sha512.source = "251cc99a193371ca0e11d1690ce6ce545cdf077a483f81d2d5ac5c3495b24c25f383ba6b73e9607578adb0940441247ac4027c7719d2ada0c1b77f7876f9767a";
+    sha512.doc = "7cc167a693f1636216c98faf70c44ea1826a0a887f02303b18204b8165138219be7ff8ca413a5af318287d1c57abd02a5b05ad2766c456a0b3001fa5ea2c415c";
+    sha512.source = "db715d495e70ae7e28d41052ccb20eb622201704308f858da553ef60b9e3cef4d7861d5288df95a9852e2f5396f0b47a56d87062cd79723ed38502f029959fb9";
     license = [ "lppl13c" ];
-    version = "2.35";
-    sha512.run = "1c21d99dc4f1627520914ed3620606c724f22754662797b93c4161aaf3e36d5a42a586ae7e4b227cdf67d55c88d3979635e78661d7029f1a5967c503a9f9dde5";
+    version = "2.36";
+    sha512.run = "f5bb679efada440d14dac3fbfc590db6655e056f73edbace1f279c6d0aee320d6fb0ea156de40aaad6662defbe084e0ee126f245499776e036e635c8a146a29f";
   };
   zref-check = {
     revision = 72994;
