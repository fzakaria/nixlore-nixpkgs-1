From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] kde-qt: 23.08.5 -> 24.08.3
Date: Sun, 22 Dec 2024 16:28:09 +0000
Message-ID: <367400.patch.b882d488fdc2@nixpkgs.nixlore.dev>
In-Reply-To: <367400@nixpkgs.nixlore.dev>
References: <367400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367400/commits/b882d488fdc2200893c8f580ad6c042bf298b2c9
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/fetch.sh |    2 +-
 pkgs/applications/kde/srcs.nix | 2076 ++++++++++++++++----------------
 2 files changed, 1063 insertions(+), 1015 deletions(-)

diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index de4f09e09a0c..0475f7e96e1c 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/release-service/23.08.5/src -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/release-service/24.08.3/src -A '*.tar.xz' )
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index af83cc951be8..48cd59e19b09 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -3,1956 +3,2004 @@
 { fetchurl, mirror }:
 
 {
+  accessibility-inspector = {
+    version = "24.08.3";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.08.3/src/accessibility-inspector-24.08.3.tar.xz";
+      sha256 = "0gl60zcsh2s7vr84gg85syjh7a4ri4l2kbvlhlsxraril6wfqjla";
+      name = "accessibility-inspector-24.08.3.tar.xz";
+    };
+  };
   akonadi = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/akonadi-23.08.5.tar.xz";
-      sha256 = "0f2gkifli8aslcrcqclai6kv9vrimmsj2afp378nljh8q4ldpnxb";
-      name = "akonadi-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-24.08.3.tar.xz";
+      sha256 = "0ss6zjhcc07aqkvgbh9jniklc69sxa8siv0yxqk6hxf7p1b1qglm";
+      name = "akonadi-24.08.3.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/akonadi-calendar-23.08.5.tar.xz";
-      sha256 = "1jirjckcix5ny3dqqk7qf1089kwfvzibk2jaxr437v8jji0ak3fg";
-      name = "akonadi-calendar-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-calendar-24.08.3.tar.xz";
+      sha256 = "069yhxzkqx2zi4p3lj810g3w8r1vllaqpynahr572a1ksjka24sh";
+      name = "akonadi-calendar-24.08.3.tar.xz";
     };
   };
   akonadi-calendar-tools = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/akonadi-calendar-tools-23.08.5.tar.xz";
-      sha256 = "1al0b11cln9axh3fhv4hlns73v7z36yq24z1v8i6ka4n81445fw3";
-      name = "akonadi-calendar-tools-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-calendar-tools-24.08.3.tar.xz";
+      sha256 = "1gqfv994q55ycf6c2ak1384q99xdmjb3v146d29l8xvs9zcyqwzy";
+      name = "akonadi-calendar-tools-24.08.3.tar.xz";
+    };
+  };
+  akonadiconsole = {
+    version = "24.08.3";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.08.3/src/akonadiconsole-24.08.3.tar.xz";
+      sha256 = "0f6s51p151sjpkkcj6mssfaz0f7j4b4cfkxkw97xjrdx2h49zfxs";
+      name = "akonadiconsole-24.08.3.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/akonadi-contacts-23.08.5.tar.xz";
-      sha256 = "0la2rxcngxffm7pz6xmmv3zv2qzand88194q8c3xpnxlddyb7977";
-      name = "akonadi-contacts-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-contacts-24.08.3.tar.xz";
+      sha256 = "1jii0lph4fbx23rd0qbhp78qz1wgn2crydhgsb9ghp7qmqfsp0ks";
+      name = "akonadi-contacts-24.08.3.tar.xz";
     };
   };
   akonadi-import-wizard = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/akonadi-import-wizard-23.08.5.tar.xz";
-      sha256 = "19jdk7bcb0cyd28lwzfm1nyzsvh9wm664c27mhfadsin0jy9dj9w";
-      name = "akonadi-import-wizard-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-import-wizard-24.08.3.tar.xz";
+      sha256 = "0srq3bf003fm86dnr7m64ylfxqwvc3nz6lgjhdysfxmahlli87qh";
+      name = "akonadi-import-wizard-24.08.3.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/akonadi-mime-23.08.5.tar.xz";
-      sha256 = "0cy8wl6r9arzy6zb4mmzy7nxy7j647kklrwms43q3zkkxacyah7x";
-      name = "akonadi-mime-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-mime-24.08.3.tar.xz";
+      sha256 = "1ykq7inry8ww1iv236r7i5ihcq57psfy8ddqhpkg73yrxbfl8y2b";
+      name = "akonadi-mime-24.08.3.tar.xz";
     };
   };
   akonadi-notes = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/akonadi-notes-23.08.5.tar.xz";
-      sha256 = "13l3wnmbips201xpa8wk7gj35m4fnw1aqd8js15sinc7r768wfpy";
-      name = "akonadi-notes-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-notes-24.08.3.tar.xz";
+      sha256 = "1ppgdwjg9w4igwqf1b0b1xzbc1c4j3z67ha9381ncklpd227nxvq";
+      name = "akonadi-notes-24.08.3.tar.xz";
     };
   };
   akonadi-search = {
-    version = "23.08.5";
-    src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/akonadi-search-23.08.5.tar.xz";
-      sha256 = "1d5dh5jn1a7l1w0ab0vabrcbhj3sy18g9ya9p50agvk8fh5ka8gg";
-      name = "akonadi-search-23.08.5.tar.xz";
-    };
-  };
-  akonadiconsole = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/akonadiconsole-23.08.5.tar.xz";
-      sha256 = "171apc4vdwlg4904am5cnb3rcsv4f9bfcpk4y46ki0dvi3x4vj31";
-      name = "akonadiconsole-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/akonadi-search-24.08.3.tar.xz";
+      sha256 = "0s30x6ys5w5wlw2jw9a84a4myxhikrhw5rmzcy0vxwwmyqgqm6b3";
+      name = "akonadi-search-24.08.3.tar.xz";
     };
   };
   akregator = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/akregator-23.08.5.tar.xz";
-      sha256 = "12q2d3w4jk6mzglabzx8djmsd6y5b5bfx02gnncgpm2n5a3iydsj";
-      name = "akregator-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/akregator-24.08.3.tar.xz";
+      sha256 = "06zhbjfng44pgrmmy6kpvj3aqh5cvjmm2rx1ifnvyclv5dqgirkq";
+      name = "akregator-24.08.3.tar.xz";
     };
   };
   alligator = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/alligator-23.08.5.tar.xz";
-      sha256 = "17h0h2gl3ybawnnlj1v1mz7izb6vj3rkan3fkdvjb1w63fm7pgaa";
-      name = "alligator-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/alligator-24.08.3.tar.xz";
+      sha256 = "1c4axssv33mxj7rsqg3k9y97mgnx7nljd6w0j2a3fhk0laj1fgsl";
+      name = "alligator-24.08.3.tar.xz";
     };
   };
   analitza = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/analitza-23.08.5.tar.xz";
-      sha256 = "1h06nr5fclkp6f98pdw45ibn03bv29js294czi0y7n3w729kxzs6";
-      name = "analitza-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/analitza-24.08.3.tar.xz";
+      sha256 = "13nnj3yaf357404yp9lbjsj32p97sg6dr9nl64hpqpazx9ip02wz";
+      name = "analitza-24.08.3.tar.xz";
     };
   };
   angelfish = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/angelfish-23.08.5.tar.xz";
-      sha256 = "0rpc4kqvmxmx393vbj92303phzf72k5djgy1c6fmmbx87myj2aic";
-      name = "angelfish-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/angelfish-24.08.3.tar.xz";
+      sha256 = "1x5dzvc2l2q1yskz3kfm05irknqr9pb3vrc2zj0djds2x6nv87cf";
+      name = "angelfish-24.08.3.tar.xz";
     };
   };
   arianna = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/arianna-23.08.5.tar.xz";
-      sha256 = "0rf3538940zxkgfsi34zha0k0k1895dj9sbl86kr0bsqjsjvpzgg";
-      name = "arianna-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/arianna-24.08.3.tar.xz";
+      sha256 = "0z0vn46z445vd9z3gz5xpbd2ljsdswf0mq8haxy58rhd5l0x4svp";
+      name = "arianna-24.08.3.tar.xz";
     };
   };
   ark = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ark-23.08.5.tar.xz";
-      sha256 = "1sygmsbrd6ps8zjy29n7nsfilij3737x50qld49m3qnlw9jcb0b0";
-      name = "ark-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ark-24.08.3.tar.xz";
+      sha256 = "06rj5xh2q2iqnbdi8k4d67wi1kjiiijp8qkjj7wbh4l5pc7i0siw";
+      name = "ark-24.08.3.tar.xz";
     };
   };
   artikulate = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/artikulate-23.08.5.tar.xz";
-      sha256 = "18bb67l0hklmyaxciwpfd92n4xyqlmr6qismf7kzsksjv2k9n2d7";
-      name = "artikulate-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/artikulate-24.08.3.tar.xz";
+      sha256 = "1lldvm1xjqs987c5mlm5arwmrwqn19wms2816d8whp9gi4wvv70p";
+      name = "artikulate-24.08.3.tar.xz";
+    };
+  };
+  audex = {
+    version = "24.08.3";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.08.3/src/audex-24.08.3.tar.xz";
+      sha256 = "1635cbn5nkygsqkbr8dxxn32liiyqfpdw9mxjpgbj0lgvj1mlq6x";
+      name = "audex-24.08.3.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/audiocd-kio-23.08.5.tar.xz";
-      sha256 = "1ir383qwfcabdc0x3203x60k6vpkzcjmay5dk6vk4ra5hglvrj2m";
-      name = "audiocd-kio-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/audiocd-kio-24.08.3.tar.xz";
+      sha256 = "1kz7p27zyr3klpw0k5snhlgv923kxv3nhpz6w493w1fpk5g0wa1y";
+      name = "audiocd-kio-24.08.3.tar.xz";
     };
   };
   audiotube = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/audiotube-23.08.5.tar.xz";
-      sha256 = "06bx8bsz784z19937vf723dylpfk7xah2w0p4c1vhv47mznqn991";
-      name = "audiotube-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/audiotube-24.08.3.tar.xz";
+      sha256 = "01s70lvp5bv3cr75j7ckrcw30c0xk8d112znrmcfkwyn28s25ryl";
+      name = "audiotube-24.08.3.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/baloo-widgets-23.08.5.tar.xz";
-      sha256 = "1m1q77qagyiv9bnnsyzwi6mh48slwdgb725k1awkisyzfiznq6a9";
-      name = "baloo-widgets-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/baloo-widgets-24.08.3.tar.xz";
+      sha256 = "1ph9r5mvqx287x2ch32hlzv3sjqvnmqgnignm6lmrx28ian6x9bq";
+      name = "baloo-widgets-24.08.3.tar.xz";
     };
   };
   blinken = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/blinken-23.08.5.tar.xz";
-      sha256 = "1im3gci81bdh3il0fyf9d2pxdkdcp1pkn9ib5z8isyy9ffclpl2a";
-      name = "blinken-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/blinken-24.08.3.tar.xz";
+      sha256 = "1dmfxyd10s3cgrfkii5gsp22i5kzrzvb0ba1l1vclrra8ja4m2q4";
+      name = "blinken-24.08.3.tar.xz";
     };
   };
   bomber = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/bomber-23.08.5.tar.xz";
-      sha256 = "12mk93y3y006n6rm4p1n9xcx6wq84rnxgjc9rnvf46hg99fb37kn";
-      name = "bomber-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/bomber-24.08.3.tar.xz";
+      sha256 = "1gs5hcjhdjb76mr92p3zpapxy14ilwbhrkxmi6x2mx7ql552khfs";
+      name = "bomber-24.08.3.tar.xz";
     };
   };
   bovo = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/bovo-23.08.5.tar.xz";
-      sha256 = "0jqy3yjq9qjl52bcph3pycslqs7rbw40axzmznr4h4wzj36b6yfv";
-      name = "bovo-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/bovo-24.08.3.tar.xz";
+      sha256 = "1rzcqr3anaxvrlh81gsha1xj0wkxd2inybgzf6kn0iadrllvw7p3";
+      name = "bovo-24.08.3.tar.xz";
     };
   };
   calendarsupport = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/calendarsupport-23.08.5.tar.xz";
-      sha256 = "1wrydz0nn6k9f8vwcfcsd95dc9b0y5y6xycwaynmsl8rgskmryk5";
-      name = "calendarsupport-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/calendarsupport-24.08.3.tar.xz";
+      sha256 = "1d5hh7x3dr18cq4q6liqzdr157gdps07yik8n1d1s4s058jn2mra";
+      name = "calendarsupport-24.08.3.tar.xz";
     };
   };
   calindori = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/calindori-23.08.5.tar.xz";
-      sha256 = "03ls91vr495i3qxs49whl4ks7sx8frnfqw4prs9nxpx9gjysn13a";
-      name = "calindori-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/calindori-24.08.3.tar.xz";
+      sha256 = "18bj95j6kdzgpbdpdscff3pjiyc0ki8lawkv9f6b8cr0b3b439vx";
+      name = "calindori-24.08.3.tar.xz";
     };
   };
   cantor = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/cantor-23.08.5.tar.xz";
-      sha256 = "07fq3zfcd3hxgi1pa6ma7gw852ry4x9fzj1yy7a2bk2lz2b0p5mz";
-      name = "cantor-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/cantor-24.08.3.tar.xz";
+      sha256 = "0k698l7x9y9327zs2zip71msxxqv3y5z9z71jib9q0h7c9dgc8an";
+      name = "cantor-24.08.3.tar.xz";
     };
   };
   cervisia = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/cervisia-23.08.5.tar.xz";
-      sha256 = "07vzn6g87m737nbxb8qqsds3bc5spkn9z060jjwyzdpjj3sld2b0";
-      name = "cervisia-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/cervisia-24.08.3.tar.xz";
+      sha256 = "0sdr279vqxp7bqlgs1jxb8gr9d69h3rj0q0cryv5rd86s440bxin";
+      name = "cervisia-24.08.3.tar.xz";
     };
   };
   colord-kde = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/colord-kde-23.08.5.tar.xz";
-      sha256 = "1f80dqax0wk4g94140qd0lij2vf9083kbsdl7hkc19ric6y2fss6";
-      name = "colord-kde-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/colord-kde-24.08.3.tar.xz";
+      sha256 = "1lh2da3vws2bp4n54kfpwx60ml28fx506b28ibw7pry3zmf5x2df";
+      name = "colord-kde-24.08.3.tar.xz";
     };
   };
   dolphin = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/dolphin-23.08.5.tar.xz";
-      sha256 = "1wziw71xyjz2457hb5l8f9sg5l4f340z341pd87qkzkdavdan2b3";
-      name = "dolphin-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/dolphin-24.08.3.tar.xz";
+      sha256 = "0vc0hm96li0jvy1yh7sizmq5yqhzxkc5yjnaqry0ryqrc23wxfwm";
+      name = "dolphin-24.08.3.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/dolphin-plugins-23.08.5.tar.xz";
-      sha256 = "0pf0ddg8dz8l959yd6sig54411gylp8il1wjpfr7ihcd8zm8wi1g";
-      name = "dolphin-plugins-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/dolphin-plugins-24.08.3.tar.xz";
+      sha256 = "0c6nwndm3mk1g3j4vcbxa4i67h9y9gzcblysy532zvvn5cqmjwm6";
+      name = "dolphin-plugins-24.08.3.tar.xz";
     };
   };
   dragon = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/dragon-23.08.5.tar.xz";
-      sha256 = "0w8ml7087z4vikp92mh6cm2mzxp4zjk0cr8mxzvap745vbxj21j1";
-      name = "dragon-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/dragon-24.08.3.tar.xz";
+      sha256 = "0k3bnxn0v52m1fxv8m3c2vq8kb6bzkkjw2mrpf7kc6zi0jni1br4";
+      name = "dragon-24.08.3.tar.xz";
     };
   };
   elisa = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/elisa-23.08.5.tar.xz";
-      sha256 = "1hml0bmp1cfqc9x9q2a1lz2f6ab7ygblf6xz0qlwjxripvqw8b47";
-      name = "elisa-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/elisa-24.08.3.tar.xz";
+      sha256 = "1myvrhgdah85bsxqk4d89dgmjjm86427lhzm2f15dz05dvrynslv";
+      name = "elisa-24.08.3.tar.xz";
     };
   };
   eventviews = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/eventviews-23.08.5.tar.xz";
-      sha256 = "06qwmzxayfxsyzmg90j1xycvfs6ynyggvk0xkrf7gfp682ckba99";
-      name = "eventviews-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/eventviews-24.08.3.tar.xz";
+      sha256 = "00vy8alz6ssa9kxnamavcp34whnq9039fvxj0sdpwh4v27l84cns";
+      name = "eventviews-24.08.3.tar.xz";
     };
   };
   falkon = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/falkon-23.08.5.tar.xz";
-      sha256 = "0xxhhdqlxfs97qphfpkb8gfmsi1gk3cbpd2y4rj0zrd668a5y2l0";
-      name = "falkon-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/falkon-24.08.3.tar.xz";
+      sha256 = "15wvih40jqbf7wrkrs233wx6apdhh3819xpdyqzmkyjr7kd0yi65";
+      name = "falkon-24.08.3.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ffmpegthumbs-23.08.5.tar.xz";
-      sha256 = "1pz5bc52z5lkydl1w9c6bhvbdjn07p3r4qgx36xl3wfc5zi3rn6s";
-      name = "ffmpegthumbs-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ffmpegthumbs-24.08.3.tar.xz";
+      sha256 = "1i6aqfly95jjcszvw6sqvng15sk4bdxhs3qknwl8hwz6d063ci8r";
+      name = "ffmpegthumbs-24.08.3.tar.xz";
     };
   };
   filelight = {
-    version = "23.08.5";
+    version = "24.08.3";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.08.3/src/filelight-24.08.3.tar.xz";
+      sha256 = "0dygpx5j7p30d69kfpkhhn0kbb1ac68c7q936nv78r5iy6qac3li";
+      name = "filelight-24.08.3.tar.xz";
+    };
+  };
+  francis = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/filelight-23.08.5.tar.xz";
-      sha256 = "08kmy39r6l6akkkl00snjvw5zf5115gc5czf1m5xr189zjp4vz5p";
-      name = "filelight-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/francis-24.08.3.tar.xz";
+      sha256 = "06dsb3hxwa9f2mjvw474s47abpj60nksaj9fc4cycp42h1j46rj3";
+      name = "francis-24.08.3.tar.xz";
     };
   };
   ghostwriter = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ghostwriter-23.08.5.tar.xz";
-      sha256 = "1nfhnjf627p3qgfamy1nb09dvqavv0qh5cs6czpy4ghz8i4mddx0";
-      name = "ghostwriter-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ghostwriter-24.08.3.tar.xz";
+      sha256 = "18spalv7svjgz76s2rvqnlkh5x26q57bnkvaap9q4pjjl0nzvr75";
+      name = "ghostwriter-24.08.3.tar.xz";
     };
   };
   granatier = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/granatier-23.08.5.tar.xz";
-      sha256 = "1vi9cws499g9962k4hyjzl13sbsrga0qyjqdp9i0v5pr3mi4l1zh";
-      name = "granatier-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/granatier-24.08.3.tar.xz";
+      sha256 = "1hr46ayg45wxz7m0r2al7yysapw6jkifqic09159n803n5rrqnjl";
+      name = "granatier-24.08.3.tar.xz";
     };
   };
   grantlee-editor = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/grantlee-editor-23.08.5.tar.xz";
-      sha256 = "130a57bmg6ydcj0jn21i39ilf61prsisz2f2lw9gcq5g1s2xbk9j";
-      name = "grantlee-editor-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/grantlee-editor-24.08.3.tar.xz";
+      sha256 = "099wc05idak40dgzv5lkb4y8ywcngxc4qg8y8nrdg58z3hqv0n1r";
+      name = "grantlee-editor-24.08.3.tar.xz";
     };
   };
   grantleetheme = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/grantleetheme-23.08.5.tar.xz";
-      sha256 = "1xa2y8zxn6s9hvs6nsf2bzkifg1xcdk9mz7r2pj2h3gvl2rq2qv8";
-      name = "grantleetheme-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/grantleetheme-24.08.3.tar.xz";
+      sha256 = "1sl6bc22xgakpw4p6zfxifjsy5qgw8plbd8m0s456ch8f66np4lp";
+      name = "grantleetheme-24.08.3.tar.xz";
     };
   };
   gwenview = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/gwenview-23.08.5.tar.xz";
-      sha256 = "0f4h2vf8nkz1jcrxw98n52divvdmxh434659m1pd4l5pag0d3z54";
-      name = "gwenview-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/gwenview-24.08.3.tar.xz";
+      sha256 = "0ikpmf3w441y7jikkx92dmgc0v1pjwl0pj9gjfznkhns59bix9cr";
+      name = "gwenview-24.08.3.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/incidenceeditor-23.08.5.tar.xz";
-      sha256 = "153kh0syw4v67sfjfhq45s34mlsz6lz96mvmfrl9lm9dn5bwyq6z";
-      name = "incidenceeditor-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/incidenceeditor-24.08.3.tar.xz";
+      sha256 = "10nb3mz76l693512lnygm9hf4a8iwxcdpkh51d57wsk18cs0dhn2";
+      name = "incidenceeditor-24.08.3.tar.xz";
+    };
+  };
+  isoimagewriter = {
+    version = "24.08.3";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.08.3/src/isoimagewriter-24.08.3.tar.xz";
+      sha256 = "0hh2d18a05d8vf1gmdwcfq3az11fs0ifq29vslsr0j11vqijx9li";
+      name = "isoimagewriter-24.08.3.tar.xz";
     };
   };
   itinerary = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/itinerary-23.08.5.tar.xz";
-      sha256 = "19r7k64a4dalarxm7j2jf2p86cnxqxah0iqj68ibazhl1sdqrqs2";
-      name = "itinerary-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/itinerary-24.08.3.tar.xz";
+      sha256 = "0py72d4hs72751ra11vmnb8iih1sq5lmcaahbw8drlzfhz432vr2";
+      name = "itinerary-24.08.3.tar.xz";
     };
   };
   juk = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/juk-23.08.5.tar.xz";
-      sha256 = "0wddl5sp2sbi8c8vxrqikipv2d6b65w28nxzsinz703cliyjcx67";
-      name = "juk-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/juk-24.08.3.tar.xz";
+      sha256 = "1aicx1n6qq2h2ms27spb8yzfyd12nwi6z6yxfmqz4130f81b8nil";
+      name = "juk-24.08.3.tar.xz";
     };
   };
   k3b = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/k3b-23.08.5.tar.xz";
-      sha256 = "16ihb7xnzjbcywfki6vx932m3wi691n70ribzl85fl688n5m32f7";
-      name = "k3b-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/k3b-24.08.3.tar.xz";
+      sha256 = "17y1layazwcy2lbj6cs5w7ds473xwxwzmmavq8gwlf11zd5c75xw";
+      name = "k3b-24.08.3.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kaccounts-integration-23.08.5.tar.xz";
-      sha256 = "1f99s7hiix1ccp8zz2z6vb1xf13ffpaan6sqqz4xz1y3jmaf4bn0";
-      name = "kaccounts-integration-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kaccounts-integration-24.08.3.tar.xz";
+      sha256 = "1ip35wj8gknhmz3g5xfhca2wgylgq20gifw6iid43hvp8rrckbvn";
+      name = "kaccounts-integration-24.08.3.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kaccounts-providers-23.08.5.tar.xz";
-      sha256 = "1ig5k4aalqcq6jjj0y6kg914zj2a0bc3pvws6kjhcyc1kq1q0g88";
-      name = "kaccounts-providers-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kaccounts-providers-24.08.3.tar.xz";
+      sha256 = "1r0h48g9c24vsdziblnwjq37bcy8xiq5vf8bm63dg0308yn22qdg";
+      name = "kaccounts-providers-24.08.3.tar.xz";
     };
   };
   kaddressbook = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kaddressbook-23.08.5.tar.xz";
-      sha256 = "08lbkbscqaa5ir7knby457zi0ig79280rcan1fak7gapvpipwhd8";
-      name = "kaddressbook-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kaddressbook-24.08.3.tar.xz";
+      sha256 = "1mz42cp96h7qsmrgxjmqigl70qwbfwf73sk5i4as2zrfp2x92jm9";
+      name = "kaddressbook-24.08.3.tar.xz";
     };
   };
   kajongg = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kajongg-23.08.5.tar.xz";
-      sha256 = "05ji28lld3y80smj6krwrv5hb74j4wchv65b2q046snk5i5hlf0p";
-      name = "kajongg-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kajongg-24.08.3.tar.xz";
+      sha256 = "1q9jqdaanknjxax2a2as4c8lydd7nkw2i81ac5bbq6sakr262p0v";
+      name = "kajongg-24.08.3.tar.xz";
     };
   };
   kalarm = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kalarm-23.08.5.tar.xz";
-      sha256 = "1g85pm0l5wjd1hp10klsz8prnic9g7jcbp56a1wkf0f25pzg1pq9";
-      name = "kalarm-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kalarm-24.08.3.tar.xz";
+      sha256 = "0qqgbixmbf24nczzwg92a080adqz6pfk5qsvk0hsxb5sfhr9a4p2";
+      name = "kalarm-24.08.3.tar.xz";
     };
   };
   kalgebra = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kalgebra-23.08.5.tar.xz";
-      sha256 = "0fjkx5m34qwgad9amjbgql4awbl8irqhfyrfrxjpwp773lhifbq4";
-      name = "kalgebra-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kalgebra-24.08.3.tar.xz";
+      sha256 = "1mam07bnz1nnjjzc2pw0l9w1ahqcri4mrj2cn17634284g1mh3s4";
+      name = "kalgebra-24.08.3.tar.xz";
     };
   };
   kalk = {
-    version = "23.08.5";
+    version = "24.08.3";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.08.3/src/kalk-24.08.3.tar.xz";
+      sha256 = "061dkn3r21f3400iq60ka9snxspj10pkhyf314670iknb7zaia1p";
+      name = "kalk-24.08.3.tar.xz";
+    };
+  };
+  kalm = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kalk-23.08.5.tar.xz";
-      sha256 = "1q4p6f4xrd73iqw1dqk2z65sly123dh9gwvi07i71dk49r9ykrfr";
-      name = "kalk-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kalm-24.08.3.tar.xz";
+      sha256 = "058mb6vr637camw280x62jshfb58la7llvkrnzj947z1jgr3zi71";
+      name = "kalm-24.08.3.tar.xz";
     };
   };
   kalzium = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kalzium-23.08.5.tar.xz";
-      sha256 = "1134q2z6vx8p244grk8szxnlw942ry50a72j2qfyf96ksrs5bz4v";
-      name = "kalzium-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kalzium-24.08.3.tar.xz";
+      sha256 = "10y45avsr91snya0sazk6kjkf9x47siw8vfp1rik39yxqva5h2r8";
+      name = "kalzium-24.08.3.tar.xz";
     };
   };
   kamera = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kamera-23.08.5.tar.xz";
-      sha256 = "1chddpy4larjavd2c2blzxk23kay7hbpsm06fxfa052344qqd5j6";
-      name = "kamera-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kamera-24.08.3.tar.xz";
+      sha256 = "0742k19dr7nq3fc4mgbvwcd2qd2z3q7rx9pqmyqlw9wzi1rr56dp";
+      name = "kamera-24.08.3.tar.xz";
     };
   };
   kamoso = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kamoso-23.08.5.tar.xz";
-      sha256 = "00cdy2yyaw3p6vv0hg4zgc70yyggy6v6yzp97m8c21i9v8w4bk44";
-      name = "kamoso-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kamoso-24.08.3.tar.xz";
+      sha256 = "1c3bk706m6n0ync3i9jm0aknk9nl17hdk9p57m2z73cfkq731w7p";
+      name = "kamoso-24.08.3.tar.xz";
     };
   };
   kanagram = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kanagram-23.08.5.tar.xz";
-      sha256 = "0163sja60kysny0zbq76q438hxfmv2a9hxrbzhqsniy38w5zr44j";
-      name = "kanagram-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kanagram-24.08.3.tar.xz";
+      sha256 = "1yxlv21187iq0jw4w9582lsbgdx1ij7g45121xm8724vwxmhrrlp";
+      name = "kanagram-24.08.3.tar.xz";
     };
   };
   kapman = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kapman-23.08.5.tar.xz";
-      sha256 = "1rx1rrka76r4y5d71kxin8zb8b4xgfndf8g5875ygfij0l05yxg3";
-      name = "kapman-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kapman-24.08.3.tar.xz";
+      sha256 = "13zr8vjjhpf5ng4qz6jhbbzmd05vcanwq4wp39iwfa2hls1a65vf";
+      name = "kapman-24.08.3.tar.xz";
     };
   };
   kapptemplate = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kapptemplate-23.08.5.tar.xz";
-      sha256 = "0lan9219l29vdg974cpnchndwsl9g59w13kdkz8hmcb1fycxcy4v";
-      name = "kapptemplate-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kapptemplate-24.08.3.tar.xz";
+      sha256 = "124gnzdydpwnm8vrnlyjrqqv9v6mmrrx6cw4x9sj8cp5ky7mypj0";
+      name = "kapptemplate-24.08.3.tar.xz";
     };
   };
   kasts = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kasts-23.08.5.tar.xz";
-      sha256 = "1n5n2rlfsp4fn34xsmcsvmacgy3h88md5aynsxaw8hf8mhl7hrwh";
-      name = "kasts-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kasts-24.08.3.tar.xz";
+      sha256 = "0xpwmjkffri24mgsvccksv5diqlr799z0h7ljqjnx0vjg3rs2lqq";
+      name = "kasts-24.08.3.tar.xz";
     };
   };
   kate = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kate-23.08.5.tar.xz";
-      sha256 = "0dsfiwd0v0chmcc0v2s193fdyals4ijpnq0bcssd9axjqkcljg38";
-      name = "kate-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kate-24.08.3.tar.xz";
+      sha256 = "1wnla0n44hlh9dqi2r4y56zn0mn0l8039nf2wh5dw7zwbr1mddnc";
+      name = "kate-24.08.3.tar.xz";
     };
   };
   katomic = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/katomic-23.08.5.tar.xz";
-      sha256 = "0hmc873kydzgrz0shz53qaii5bqm4rwh2c12w1d9xrml38yxpchd";
-      name = "katomic-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/katomic-24.08.3.tar.xz";
+      sha256 = "0l8hw3srdc1hnlcxi7nml1rrwf875lh4nq75qkc5fivy45j6n9cy";
+      name = "katomic-24.08.3.tar.xz";
     };
   };
   kbackup = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kbackup-23.08.5.tar.xz";
-      sha256 = "0pxyqvn2m9q6qh77156vx7spjj53a4shn3sqqyvlqv7acxd4sv51";
-      name = "kbackup-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kbackup-24.08.3.tar.xz";
+      sha256 = "139gwd932s8xx6b686v2m5fnrpjbnaxbfy795mdd1wpzp3zgkw4z";
+      name = "kbackup-24.08.3.tar.xz";
     };
   };
   kblackbox = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kblackbox-23.08.5.tar.xz";
-      sha256 = "0n918g1146fpi2h86sphaxjqpad3ff9mawkh8wzr9jqb91bjw200";
-      name = "kblackbox-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kblackbox-24.08.3.tar.xz";
+      sha256 = "0nanpj145w1y24x0wdgy6r1jwprdn01676icgy768aidbqwrwl61";
+      name = "kblackbox-24.08.3.tar.xz";
     };
   };
   kblocks = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kblocks-23.08.5.tar.xz";
-      sha256 = "09xadysjcxpkab805a4hdg9qsp9wv1jkbrmmy4dmbghv7rl9fjcg";
-      name = "kblocks-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kblocks-24.08.3.tar.xz";
+      sha256 = "0746drc1nydzsjzn0x102k0ca317p5ym7qgy1a0ljmnxvlzli4lx";
+      name = "kblocks-24.08.3.tar.xz";
     };
   };
   kbounce = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kbounce-23.08.5.tar.xz";
-      sha256 = "1yxcy10bkz3wj48dys9ag4nm2r7acn7syfj76ss508mdysxw00gi";
-      name = "kbounce-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kbounce-24.08.3.tar.xz";
+      sha256 = "1nraknma6fpn9122zq9knawvpdrsnx8pbkpw3agzd0w12i5cc9fa";
+      name = "kbounce-24.08.3.tar.xz";
     };
   };
   kbreakout = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kbreakout-23.08.5.tar.xz";
-      sha256 = "0j5gcqvbpr9973bkzxsl0pcic4rbc3x5f9ry20cqb3z311mkhbyh";
-      name = "kbreakout-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kbreakout-24.08.3.tar.xz";
+      sha256 = "1l2z060qx4i6j4ndy2rf10rwvql6v71085da18ncw22y25nrwmfj";
+      name = "kbreakout-24.08.3.tar.xz";
     };
   };
   kbruch = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kbruch-23.08.5.tar.xz";
-      sha256 = "10hiw23kpil059vsscpz0xssxj5x7036jvm84icgzj9vhbklfzfv";
-      name = "kbruch-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kbruch-24.08.3.tar.xz";
+      sha256 = "122d5yh4gh9ligfvd7qryb94hwdxgpnqprhm8y81jy58a5c00j9p";
+      name = "kbruch-24.08.3.tar.xz";
     };
   };
   kcachegrind = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kcachegrind-23.08.5.tar.xz";
-      sha256 = "1dmpvg1h6zfwg25zl4rkkf43n7q5lyawyf1pa2q9s15hmnvqfrh5";
-      name = "kcachegrind-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kcachegrind-24.08.3.tar.xz";
+      sha256 = "06rfpzxh6kk2b4ks8bkmlm5hf70qc2sy6wkr9my1fnw58h7aclbg";
+      name = "kcachegrind-24.08.3.tar.xz";
     };
   };
   kcalc = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kcalc-23.08.5.tar.xz";
-      sha256 = "0zj32xipmzq7bipdi5yj2wkig5sfgdhl0b7z9q5lhnzji5rxcig5";
-      name = "kcalc-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kcalc-24.08.3.tar.xz";
+      sha256 = "0804id3vg3h9bism9g7s2f70qh82gpm81qb91wvygwijvfcrkhvy";
+      name = "kcalc-24.08.3.tar.xz";
     };
   };
   kcalutils = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kcalutils-23.08.5.tar.xz";
-      sha256 = "0gbahhzx14zd0rkwkpxxfhvs6dd9m3ajzajwrqyy6kd9zbfwgdlx";
-      name = "kcalutils-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kcalutils-24.08.3.tar.xz";
+      sha256 = "086qcg7d5cp2w8n27kmz1isd0k495ji3v6sxxjcw7l9164pcx1vn";
+      name = "kcalutils-24.08.3.tar.xz";
     };
   };
   kcharselect = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kcharselect-23.08.5.tar.xz";
-      sha256 = "11k3x06r9p7jgjl2rpkm10gkqkjj0ysrb7116482d20i09n348mz";
-      name = "kcharselect-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kcharselect-24.08.3.tar.xz";
+      sha256 = "16szpdzph283am18nhbw2s575vw5pw6ssvlf30l9xkw3rqykfni7";
+      name = "kcharselect-24.08.3.tar.xz";
     };
   };
   kclock = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kclock-23.08.5.tar.xz";
-      sha256 = "1cdqpcngg096vig7q04n0p9blrrxynphmkhq9y13vaywjvq744yx";
-      name = "kclock-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kclock-24.08.3.tar.xz";
+      sha256 = "17rciv73z5gdw3cvlk95rmqi39n9zpawq1dkf6hx480vhs352rv4";
+      name = "kclock-24.08.3.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kcolorchooser-23.08.5.tar.xz";
-      sha256 = "08dvjaczf88kv8ii754v30b6r1p8cm0l4r81jds7ffs23wcphan6";
-      name = "kcolorchooser-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kcolorchooser-24.08.3.tar.xz";
+      sha256 = "0cj12vzlk6y3chjhpfkykd8j3s0h48710iq7g5p4l0cj3byvyqwp";
+      name = "kcolorchooser-24.08.3.tar.xz";
     };
   };
   kcron = {
-    version = "23.08.5";
-    src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kcron-23.08.5.tar.xz";
-      sha256 = "0hnwkn2pvmmx9cqfchbwiw1pka893izs9pw7ina2am7x6x0y7s82";
-      name = "kcron-23.08.5.tar.xz";
-    };
-  };
-  kde-dev-scripts = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kde-dev-scripts-23.08.5.tar.xz";
-      sha256 = "1wn1g8sgxw2hhc4w2xs0fh45yr6vbfizx5npxsr7qqnl9d2q5c8c";
-      name = "kde-dev-scripts-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kcron-24.08.3.tar.xz";
+      sha256 = "1ns5f5b1sf8x87l2hq52ny3z6c2s7zhjj5xc37aldxybbspkmx2w";
+      name = "kcron-24.08.3.tar.xz";
     };
   };
-  kde-dev-utils = {
-    version = "23.08.5";
+  kdebugsettings = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kde-dev-utils-23.08.5.tar.xz";
-      sha256 = "10zfdznf0n57q18q9nqn3ckgx200m10laylyl20qv65kh4zzbp96";
-      name = "kde-dev-utils-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdebugsettings-24.08.3.tar.xz";
+      sha256 = "1j4150fb21qjyigp3cc9qhy5nzlzapi15d89ifdxndhf6l3crxsf";
+      name = "kdebugsettings-24.08.3.tar.xz";
     };
   };
-  kde-inotify-survey = {
-    version = "23.08.5";
+  kdeconnect-kde = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kde-inotify-survey-23.08.5.tar.xz";
-      sha256 = "0qwcwzx25hvvais13bq2mdvhk0lsj8k8mw34h075rkhrbgir5j1q";
-      name = "kde-inotify-survey-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdeconnect-kde-24.08.3.tar.xz";
+      sha256 = "0s7z9x1i32lclsbby0dwq9zahh00z4dfq1vdicfjj0mapn4mxq0h";
+      name = "kdeconnect-kde-24.08.3.tar.xz";
     };
   };
-  kdebugsettings = {
-    version = "23.08.5";
+  kde-dev-scripts = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdebugsettings-23.08.5.tar.xz";
-      sha256 = "042bw5jmdg9ahwxv24yg8yzcd7fr2xdnph4r83z4jiz7z8f01ccq";
-      name = "kdebugsettings-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kde-dev-scripts-24.08.3.tar.xz";
+      sha256 = "1n77pkl2wl7mcdncy9z9vx1wbyi6hpvixpy70msk0587kx7gnzsl";
+      name = "kde-dev-scripts-24.08.3.tar.xz";
     };
   };
-  kdeconnect-kde = {
-    version = "23.08.5";
+  kde-dev-utils = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdeconnect-kde-23.08.5.tar.xz";
-      sha256 = "0r0d604nki60g0x06131hsn0fqdy59xi9iq9vlnvmf94z1kcshjb";
-      name = "kdeconnect-kde-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kde-dev-utils-24.08.3.tar.xz";
+      sha256 = "1r1k6ihgv959wnprwycbvyy7kxas32lji6qjiiycnsp5fzkvnswx";
+      name = "kde-dev-utils-24.08.3.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdeedu-data-23.08.5.tar.xz";
-      sha256 = "0d139xqm3iv5h7ns57wgxxm3rynvb80f991aa1dsc768170nbnli";
-      name = "kdeedu-data-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdeedu-data-24.08.3.tar.xz";
+      sha256 = "13x2z8pnz3vh1y47s61r7kgjpidijwnwvbpsgkx3y387wys7xq8w";
+      name = "kdeedu-data-24.08.3.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdegraphics-mobipocket-23.08.5.tar.xz";
-      sha256 = "1z53132pll7w0z2p4iifcny19ahgvqnk0bm0pdgi815hqwdsjkvi";
-      name = "kdegraphics-mobipocket-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdegraphics-mobipocket-24.08.3.tar.xz";
+      sha256 = "0jm3gw2ssvqa3x9hdzl7wchid90x4n9dm62vf4z3nxfrlsd9akpf";
+      name = "kdegraphics-mobipocket-24.08.3.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "23.08.5";
+    version = "24.08.3";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.08.3/src/kdegraphics-thumbnailers-24.08.3.tar.xz";
+      sha256 = "0n1vqxwpb871b1w26bxcd39rb9mvcyqi8mgbrmvylb5sj6pl79xm";
+      name = "kdegraphics-thumbnailers-24.08.3.tar.xz";
+    };
+  };
+  kde-inotify-survey = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdegraphics-thumbnailers-23.08.5.tar.xz";
-      sha256 = "0c3gk3badbparz327a1d2i78qwg335i2k36y4sh9s1zs74008nmh";
-      name = "kdegraphics-thumbnailers-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kde-inotify-survey-24.08.3.tar.xz";
+      sha256 = "0fmma3vp01bckcg8pj51y310xinr3rdjb09i769xbrzqn3hmdndp";
+      name = "kde-inotify-survey-24.08.3.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdenetwork-filesharing-23.08.5.tar.xz";
-      sha256 = "1pkq11dn0gf841am57bg0i3m8dzx8bkbh2n3fp9452qbg0i6319z";
-      name = "kdenetwork-filesharing-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdenetwork-filesharing-24.08.3.tar.xz";
+      sha256 = "0kjx9kf4779gpaw7j5lz0wy5j1l6bcr140kf121c6ihbnvnjnsaf";
+      name = "kdenetwork-filesharing-24.08.3.tar.xz";
     };
   };
   kdenlive = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdenlive-23.08.5.tar.xz";
-      sha256 = "1nw338bfak806p77329z1wk401ql190l2lw4z4iw6mx2wrc69scs";
-      name = "kdenlive-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdenlive-24.08.3.tar.xz";
+      sha256 = "17dk7c51kn9wppx9kl32db3zgfgpaj4w1cvbh7z5f5mx7g2n06xn";
+      name = "kdenlive-24.08.3.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdepim-addons-23.08.5.tar.xz";
-      sha256 = "1c24vlvqvfk0rfbq7z9mvjywjmf52h8xdziha8drgzk64spyklsq";
-      name = "kdepim-addons-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdepim-addons-24.08.3.tar.xz";
+      sha256 = "0jd5n6jzrd3fkjkahcr0pxkcyzhcj8lbb4bk4v1ncdv77hy07chd";
+      name = "kdepim-addons-24.08.3.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdepim-runtime-23.08.5.tar.xz";
-      sha256 = "1xvpqlx1n3hcigdd19q3g1l86wvz1bdr0d9szilc2yqn5zb0f6zy";
-      name = "kdepim-runtime-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdepim-runtime-24.08.3.tar.xz";
+      sha256 = "0vyyzj345fpvgjrr52wip605m01fhk16m82xp9iczdl7bxbrnhbc";
+      name = "kdepim-runtime-24.08.3.tar.xz";
     };
   };
   kdesdk-kio = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdesdk-kio-23.08.5.tar.xz";
-      sha256 = "0dfgzm8q4raycjwc38g651gkz3m4jfl0hhc3ppvnpq71wapdjdvy";
-      name = "kdesdk-kio-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdesdk-kio-24.08.3.tar.xz";
+      sha256 = "1xsjv5aazamk2dlbbbmvzx79ipdn10sk2h0pwk1vi4lmsxbh1csg";
+      name = "kdesdk-kio-24.08.3.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdesdk-thumbnailers-23.08.5.tar.xz";
-      sha256 = "1yz44jf3sm7ja2ifqqjdiipjz4g77dj9ywkzjrcbh0qby56497i5";
-      name = "kdesdk-thumbnailers-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdesdk-thumbnailers-24.08.3.tar.xz";
+      sha256 = "1wrd39nzkc8gp4xf6p3ymlrlm9c7aqh5ic2rd61i8097zk3l9sxp";
+      name = "kdesdk-thumbnailers-24.08.3.tar.xz";
     };
   };
-  kdev-php = {
-    version = "23.08.5";
+  kdevelop = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdev-php-23.08.5.tar.xz";
-      sha256 = "0xrfgrs14mq7dkw4k90srkxxhrwq0r321s006qfpjyd4za7jjqr6";
-      name = "kdev-php-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdevelop-24.08.3.tar.xz";
+      sha256 = "0wfgyhd70iclkki5cmpa9jji2vab44m4572d1r8n9070fab0qsd1";
+      name = "kdevelop-24.08.3.tar.xz";
     };
   };
-  kdev-python = {
-    version = "23.08.5";
+  kdev-php = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdev-python-23.08.5.tar.xz";
-      sha256 = "02knvrppybs76xmsyyz1q21lacdkxna14ws6mfcmb1rhpghlkgvs";
-      name = "kdev-python-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdev-php-24.08.3.tar.xz";
+      sha256 = "1dp8ar0dnq3jld2d2bih2igp65nprq6mdv12a9xl63wlhpy1s9wj";
+      name = "kdev-php-24.08.3.tar.xz";
     };
   };
-  kdevelop = {
-    version = "23.08.5";
+  kdev-python = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdevelop-23.08.5.tar.xz";
-      sha256 = "1y71rvz19akdzsq7ky6w5aarj65lpbwa47nyyabi0vicyy3z4d6n";
-      name = "kdevelop-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdev-python-24.08.3.tar.xz";
+      sha256 = "1hnw1p71l8aq731fpxczvxgcn510lh2kz00zak5m3z8b0cq4qr05";
+      name = "kdev-python-24.08.3.tar.xz";
     };
   };
   kdf = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdf-23.08.5.tar.xz";
-      sha256 = "0zqpxam34s22wv08cd4x49raswyqpvx0pcbszhgng8bb162bi3ma";
-      name = "kdf-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdf-24.08.3.tar.xz";
+      sha256 = "1jlfhq2rgrzrrhp2az3g0hlq8bc2l5ca5fhw1rly548aw26xksxm";
+      name = "kdf-24.08.3.tar.xz";
     };
   };
   kdialog = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdialog-23.08.5.tar.xz";
-      sha256 = "1p56dmndvaqbm9mw6hki5k4jr4p5w9sg26wvr13s7jcnyca21hqj";
-      name = "kdialog-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdialog-24.08.3.tar.xz";
+      sha256 = "1hvgg52wp8dpl950j60dimmnn5agqpm3y39ck9nz0qv58ndjw6kq";
+      name = "kdialog-24.08.3.tar.xz";
     };
   };
   kdiamond = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kdiamond-23.08.5.tar.xz";
-      sha256 = "19kjg5r0260rim4gl5d1bi547p4mm2ac56pn6w423my8cjzdrgri";
-      name = "kdiamond-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kdiamond-24.08.3.tar.xz";
+      sha256 = "1bv8nsk99skajls8drc7dnlhpr5ygsdqj2wign3yrp3vl56i65j5";
+      name = "kdiamond-24.08.3.tar.xz";
     };
   };
   keditbookmarks = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/keditbookmarks-23.08.5.tar.xz";
-      sha256 = "1h8al2kryvfm7a45axxg0n72nr5myampbqyjgfqm1ibzkfgf4skd";
-      name = "keditbookmarks-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/keditbookmarks-24.08.3.tar.xz";
+      sha256 = "18f25b48wkjygba91yzsd0jh8lrfs7z3cgvj49nbyyl7z526ad06";
+      name = "keditbookmarks-24.08.3.tar.xz";
     };
   };
   keysmith = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/keysmith-23.08.5.tar.xz";
-      sha256 = "0nix18xvy3kdz1kw9a7annl8yy43f1x9a50him85dbkk9bn7731g";
-      name = "keysmith-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/keysmith-24.08.3.tar.xz";
+      sha256 = "1fd7dn8gsy0mcdrb24783iavizvp836dr2xqpzj6fidkvlfjfyv9";
+      name = "keysmith-24.08.3.tar.xz";
     };
   };
   kfind = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kfind-23.08.5.tar.xz";
-      sha256 = "1j1fihfhdg1x5glayfz57xz2k9j54lyrnkj3i9x8pzvrkznfj55s";
-      name = "kfind-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kfind-24.08.3.tar.xz";
+      sha256 = "0hvr17fzglsvyflvdxs82nl5h8x4frjs5hkmrl07gmb8b4vf8vlj";
+      name = "kfind-24.08.3.tar.xz";
     };
   };
   kfourinline = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kfourinline-23.08.5.tar.xz";
-      sha256 = "1fnprcpm6jpdl0kzwjq2jq36swv3z3vvmxcnz5mzjl5gnh51223d";
-      name = "kfourinline-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kfourinline-24.08.3.tar.xz";
+      sha256 = "0d37nh88xpq3x17v668j1irfdv56nml8jvyc4nb6b8mh86caajjr";
+      name = "kfourinline-24.08.3.tar.xz";
     };
   };
   kgeography = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kgeography-23.08.5.tar.xz";
-      sha256 = "1wcy2fxrj73sa283n0xbj6zyrbgmhkxw4dn01w7kqix2afwa1wdm";
-      name = "kgeography-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kgeography-24.08.3.tar.xz";
+      sha256 = "0dn6a5jyh6l7fiv1g1kf096ih9yj9j5vg6zcdrl0k6d3qnqs58fd";
+      name = "kgeography-24.08.3.tar.xz";
     };
   };
   kget = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kget-23.08.5.tar.xz";
-      sha256 = "13pkvcp8sfl23l34lwnrgl80d8wcg7k5rvvzvzyafvkjy1xjpaif";
-      name = "kget-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kget-24.08.3.tar.xz";
+      sha256 = "106qfxk6irzibd5mvvb92m71395b8zkm4l34c5yblfgdfs6l507c";
+      name = "kget-24.08.3.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kgoldrunner-23.08.5.tar.xz";
-      sha256 = "032v02z825d363yhbbyb6blaff7zwrg41k2jlzhhqldcnd814qpc";
-      name = "kgoldrunner-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kgoldrunner-24.08.3.tar.xz";
+      sha256 = "0vz8w2pd1hzry4526ggahyy12ah4gggalkcvynhnmwknd0qlir0c";
+      name = "kgoldrunner-24.08.3.tar.xz";
     };
   };
   kgpg = {
-    version = "23.08.5";
+    version = "24.08.3";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.08.3/src/kgpg-24.08.3.tar.xz";
+      sha256 = "1sk8i85viaqjiqhyd52cy45w29yygfhsr60rr4sq8lf32j44pcch";
+      name = "kgpg-24.08.3.tar.xz";
+    };
+  };
+  kgraphviewer = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kgpg-23.08.5.tar.xz";
-      sha256 = "14l51g4m9vfwzmja3qknb6jdx43sqhgrdy5xnng401gfjhir2b1q";
-      name = "kgpg-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kgraphviewer-24.08.3.tar.xz";
+      sha256 = "0ivnq9iyw015im8lnyqh711183gzj1id64f8123xv2m13mxiif12";
+      name = "kgraphviewer-24.08.3.tar.xz";
     };
   };
   khangman = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/khangman-23.08.5.tar.xz";
-      sha256 = "1xjnrlgwpccgjf0cawy7vh554l6jpnp4b2x3lp6s226s39y021s3";
-      name = "khangman-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/khangman-24.08.3.tar.xz";
+      sha256 = "117wxsaysxd9fdjh93criw4h26c7azgsnnvx76jb0l178w7c1vdd";
+      name = "khangman-24.08.3.tar.xz";
+    };
+  };
+  khealthcertificate = {
+    version = "24.08.3";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.08.3/src/khealthcertificate-24.08.3.tar.xz";
+      sha256 = "1rr3cb6vw50zfjjl5h1qq7gh87960c74771drz2a5g8r1qsdzrrn";
+      name = "khealthcertificate-24.08.3.tar.xz";
     };
   };
   khelpcenter = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/khelpcenter-23.08.5.tar.xz";
-      sha256 = "1mvzflhiqgpvgk7a1av9hf6x2halxb32ppcy7f34q3m8apxnj3sc";
-      name = "khelpcenter-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/khelpcenter-24.08.3.tar.xz";
+      sha256 = "1hl6pvnw4dp6fl4ri3a8hhyww0j1bk5wk0nn61acs1qmaa4pbfv0";
+      name = "khelpcenter-24.08.3.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kidentitymanagement-23.08.5.tar.xz";
-      sha256 = "00bjswh55aciphzifmakw118v1pknk4bsfbpi8cjsjx24vpzgmxw";
-      name = "kidentitymanagement-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kidentitymanagement-24.08.3.tar.xz";
+      sha256 = "0kc3bx4ans4bvcg0ksdg510sw57zycj6qjkh95kh8x7bj1d5mrwf";
+      name = "kidentitymanagement-24.08.3.tar.xz";
     };
   };
   kig = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kig-23.08.5.tar.xz";
-      sha256 = "0pkh5l5nn70ag5fcld30n43i6mwfk9wxdq1bpm741pa0ji6vsq5g";
-      name = "kig-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kig-24.08.3.tar.xz";
+      sha256 = "0f6glgg4n0jlawn6qc3ly8c91l549a7hia8j0wg2y2xafs8d1vn8";
+      name = "kig-24.08.3.tar.xz";
     };
   };
   kigo = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kigo-23.08.5.tar.xz";
-      sha256 = "1x4anmxcgd7jb39cmfc1klg1vqmp9lxpbwlab1m60542r5s7rh0a";
-      name = "kigo-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kigo-24.08.3.tar.xz";
+      sha256 = "16a7yl8l5n4kl3jn5b5yl7dyd7fpqngyyb3j3ij4v9wxvqyy0iiz";
+      name = "kigo-24.08.3.tar.xz";
     };
   };
   killbots = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/killbots-23.08.5.tar.xz";
-      sha256 = "0j1m8f3zmskk7m47i9vqfvrf3c7fd6bi23pwhlhraabixpd9wv9i";
-      name = "killbots-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/killbots-24.08.3.tar.xz";
+      sha256 = "0c0bkg03mi4hzlc9cvxr7g736irgyihbxvvm0ks4sw21panmcn9s";
+      name = "killbots-24.08.3.tar.xz";
     };
   };
   kimagemapeditor = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kimagemapeditor-23.08.5.tar.xz";
-      sha256 = "036zj278mpfnh35h0qvwcjgb7661xkxnqccib3v55w0vdpn8y9hg";
-      name = "kimagemapeditor-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kimagemapeditor-24.08.3.tar.xz";
+      sha256 = "1i0pgqrhs8s6vz0r2v5sjgaqy3k6wz97wp48hjs9pr4cz2v5i2pj";
+      name = "kimagemapeditor-24.08.3.tar.xz";
     };
   };
   kimap = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kimap-23.08.5.tar.xz";
-      sha256 = "0gbq8pc91a1ak0yg55m4xpi4zgz2dfajvxgwq0simnm7mhcj1za2";
-      name = "kimap-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kimap-24.08.3.tar.xz";
+      sha256 = "0zrqinc0sr7v1lkvw3l96q7sij0w7grgc9m9fkyky4vy156rp4gj";
+      name = "kimap-24.08.3.tar.xz";
     };
   };
   kio-admin = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kio-admin-23.08.5.tar.xz";
-      sha256 = "0bksn8vpqwp0qfwyapbm33karf46hlmcmkhsybn6d8wljb44cq48";
-      name = "kio-admin-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kio-admin-24.08.3.tar.xz";
+      sha256 = "0wilwi0z76z0z9351nm6lvkr39gva22kcsy3paz6ypw1j3zvww8f";
+      name = "kio-admin-24.08.3.tar.xz";
     };
   };
   kio-extras = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kio-extras-23.08.5.tar.xz";
-      sha256 = "0gr63gmnivxz5rfhfmky1skx8r5krqljdjyq8vxd97r3qwffrq0s";
-      name = "kio-extras-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kio-extras-24.08.3.tar.xz";
+      sha256 = "1ak839b3yalw6qyn0rsz7hl3l30ix09p2wigp8qcg9gjw8bmf5zl";
+      name = "kio-extras-24.08.3.tar.xz";
     };
   };
   kio-gdrive = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kio-gdrive-23.08.5.tar.xz";
-      sha256 = "19pdspi0ysx9589zqrdlkj3hly9rxl80pgqvas1iwhw4aahkx66m";
-      name = "kio-gdrive-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kio-gdrive-24.08.3.tar.xz";
+      sha256 = "1vg5xls9pm9pz9psbr89fj9ffsz2vqq4amwqjqv0f1zk726hqqzq";
+      name = "kio-gdrive-24.08.3.tar.xz";
     };
   };
   kio-zeroconf = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kio-zeroconf-23.08.5.tar.xz";
-      sha256 = "0d0an6i63gkrr2gxpi6xdzdpzwav9wvghcy299dc1xqipdk939h9";
-      name = "kio-zeroconf-23.08.5.tar.xz";
-    };
-  };
-  kipi-plugins = {
-    version = "23.08.5";
-    src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kipi-plugins-23.08.5.tar.xz";
-      sha256 = "0sjkxsaxhns0d21n36zlzhxzysr3y3675z9vbc4ji10gjlskxq10";
-      name = "kipi-plugins-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kio-zeroconf-24.08.3.tar.xz";
+      sha256 = "1150ly125zky7g4yx9wrwq1gzhk20zxaq4knr1csvhcgdh7q4qnd";
+      name = "kio-zeroconf-24.08.3.tar.xz";
     };
   };
   kirigami-gallery = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kirigami-gallery-23.08.5.tar.xz";
-      sha256 = "0my44hmjgn551bm1j3ij6dynmxag7pxlkxvvvdizr1imcd0p1qy4";
-      name = "kirigami-gallery-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kirigami-gallery-24.08.3.tar.xz";
+      sha256 = "1n3xq46f5xs1c30hsw5849hphzr9fsxxml6mp1fi14hrj2zgn82i";
+      name = "kirigami-gallery-24.08.3.tar.xz";
     };
   };
   kiriki = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kiriki-23.08.5.tar.xz";
-      sha256 = "1mnyd9w5cf0sm4m8fg6fhg1cxrwmhmbjhn2k8h7zxp1k80k4gcy6";
-      name = "kiriki-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kiriki-24.08.3.tar.xz";
+      sha256 = "0xs7bpg55ym6d6js488j0hpg1x2dn2bbqcsj866hnsc3phxrhd8a";
+      name = "kiriki-24.08.3.tar.xz";
     };
   };
   kiten = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kiten-23.08.5.tar.xz";
-      sha256 = "0fk264sm6yfiwikrjpva8ybxh2bnwh42mqsyryng76vwxdmm3s0y";
-      name = "kiten-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kiten-24.08.3.tar.xz";
+      sha256 = "08133r5aqnkimh450cgbv3mndpin7kgbdvryw99pfv6s7hb1z0s2";
+      name = "kiten-24.08.3.tar.xz";
     };
   };
   kitinerary = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kitinerary-23.08.5.tar.xz";
-      sha256 = "1a3qw7s5qwd4x4f4phxwis0y13yf5j463wjai2awr641zq121gdf";
-      name = "kitinerary-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kitinerary-24.08.3.tar.xz";
+      sha256 = "0jyirycgz99lsx4lf3g0f35fymplmk8aycj4v5q4gqlk7h84vzzh";
+      name = "kitinerary-24.08.3.tar.xz";
     };
   };
   kjournald = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kjournald-23.08.5.tar.xz";
-      sha256 = "1l7d4zqsxak2c2yvsqx1x1mw8b6sxx54svg0lxznjrk4va1h55zp";
-      name = "kjournald-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kjournald-24.08.3.tar.xz";
+      sha256 = "06qcqnzzqqwgfsbjr5619npyg099n26xwqhq821w66zbv8dhhxdg";
+      name = "kjournald-24.08.3.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kjumpingcube-23.08.5.tar.xz";
-      sha256 = "0w4wsc1n6qlz8m3kjdqbjw6ccfqzc3fpa2n11k5vhb1vysxa3vld";
-      name = "kjumpingcube-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kjumpingcube-24.08.3.tar.xz";
+      sha256 = "0ifr0n1c7rqmmhz4zq1g7zqg84fn3llw8466haab2pva2rxr9i53";
+      name = "kjumpingcube-24.08.3.tar.xz";
     };
   };
   kldap = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kldap-23.08.5.tar.xz";
-      sha256 = "1gkc31028fqdvf5yf7nwhyqii1zy3sxggnid74xxwfknr0pxqacx";
-      name = "kldap-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kldap-24.08.3.tar.xz";
+      sha256 = "131611x9ddf09g05rn6p48pzr4ipgripfpayn8l7bn5b2zl5q00y";
+      name = "kldap-24.08.3.tar.xz";
     };
   };
   kleopatra = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kleopatra-23.08.5.tar.xz";
-      sha256 = "19pivdjnq6b0m79gy4mfqyrl604mnlhd41c3zr432xnkkrcidi59";
-      name = "kleopatra-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kleopatra-24.08.3.tar.xz";
+      sha256 = "06kgk49bwsnk74vi80kqzpgyry2l0hsg5247b9blkp460amwdkjf";
+      name = "kleopatra-24.08.3.tar.xz";
     };
   };
   klettres = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/klettres-23.08.5.tar.xz";
-      sha256 = "0zl1r4b84a5yq593lbla6wfw823l1qnqg9zxpzip10vrzji2gjga";
-      name = "klettres-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/klettres-24.08.3.tar.xz";
+      sha256 = "17hy1b39fliijnwcrffh1x2vra600lk9xf8kqp9wr5aq9ckk197s";
+      name = "klettres-24.08.3.tar.xz";
     };
   };
   klickety = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/klickety-23.08.5.tar.xz";
-      sha256 = "11wir03ci5x4s2m4j14qbmid5m9grgd4n7zqrvjrsr9mipbm5p39";
-      name = "klickety-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/klickety-24.08.3.tar.xz";
+      sha256 = "00ilb7z4zfr64waqb1hkizly653cabq59y88yx0m1k1fnb5kgmi2";
+      name = "klickety-24.08.3.tar.xz";
     };
   };
   klines = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/klines-23.08.5.tar.xz";
-      sha256 = "07ipifmjpfszifi8jy8g1rmbi0jx4l4jqf81wvhv80llbna48ypx";
-      name = "klines-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/klines-24.08.3.tar.xz";
+      sha256 = "1qvqlyr3f5dwdlvlm6wqcyz7p6pfnx953cq2l9331kc9h5748d13";
+      name = "klines-24.08.3.tar.xz";
     };
   };
   kmag = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kmag-23.08.5.tar.xz";
-      sha256 = "1jaf97dyc8lcdmmlva11ivkylkcpbim48lrrm08cvsvs3iw66vr5";
-      name = "kmag-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kmag-24.08.3.tar.xz";
+      sha256 = "1ilyhvb38rs1rhzyhka1z7c9g5b6p38d3vaxv4kd4y5xphsn3vk9";
+      name = "kmag-24.08.3.tar.xz";
     };
   };
   kmahjongg = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kmahjongg-23.08.5.tar.xz";
-      sha256 = "0id838z75xppc7lwg94w1a7xy5jzy331xz2x80nsdn425fhgyhw7";
-      name = "kmahjongg-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kmahjongg-24.08.3.tar.xz";
+      sha256 = "0nc6zdsmdaqq7k3rmjpxf8v04br3dzrsplk5hl6q7g2filrmr48x";
+      name = "kmahjongg-24.08.3.tar.xz";
     };
   };
   kmail = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kmail-23.08.5.tar.xz";
-      sha256 = "0mdp5ax7215x3mfi90cspp181l1cmhdwlhpijcnqq842gdjaqf3i";
-      name = "kmail-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kmail-24.08.3.tar.xz";
+      sha256 = "0aj685h2ir1n3ly2njspmmj9j2p2dqvq0c96mcx4ajrfaspilqjn";
+      name = "kmail-24.08.3.tar.xz";
     };
   };
   kmail-account-wizard = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kmail-account-wizard-23.08.5.tar.xz";
-      sha256 = "1fjxzyg8sb16kd85nqrw6xql143mmm4wz463flc0hsjdpcnfb297";
-      name = "kmail-account-wizard-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kmail-account-wizard-24.08.3.tar.xz";
+      sha256 = "08c58mv5az4kxb79j4k7khz779709kpx3a2dh29a96rw8ihxd5af";
+      name = "kmail-account-wizard-24.08.3.tar.xz";
     };
   };
   kmailtransport = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kmailtransport-23.08.5.tar.xz";
-      sha256 = "05f4kp4rwb4lk82av4aqzllbcizam25994wsvyxcpddfv37jpd63";
-      name = "kmailtransport-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kmailtransport-24.08.3.tar.xz";
+      sha256 = "0s9f6s8ildwidhn07laach0j9m0kqf8al9j0skp56xs4vw1gl6mv";
+      name = "kmailtransport-24.08.3.tar.xz";
     };
   };
   kmbox = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kmbox-23.08.5.tar.xz";
-      sha256 = "007lrmzbm44mrp46n7j510hqgg9wq947g0b7zbxfp5dr1rxvi0z5";
-      name = "kmbox-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kmbox-24.08.3.tar.xz";
+      sha256 = "0asiwcfyigy0x7bnwirsr88nbarb82vqxmyvh2f8kyi6lcd5kbj2";
+      name = "kmbox-24.08.3.tar.xz";
     };
   };
   kmime = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kmime-23.08.5.tar.xz";
-      sha256 = "1nizvbjn3prbcgzgg03vfgffpjqmpxy7pqvxzjs8yfmz79rlx2dn";
-      name = "kmime-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kmime-24.08.3.tar.xz";
+      sha256 = "0ivw8f0kc33v5z1i34dkar6dpy6j2h635ra1lzhd6kx9scy1zwhp";
+      name = "kmime-24.08.3.tar.xz";
     };
   };
   kmines = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kmines-23.08.5.tar.xz";
-      sha256 = "0lwkiq5vcw10h8lvqsb4jri8pghdsp3b8jp4c5ihwawjzwl29cyb";
-      name = "kmines-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kmines-24.08.3.tar.xz";
+      sha256 = "1fiikkk2bbipp975m5bzgd0xbw0iv1mj0nq5nb2rs2n19g4khbkr";
+      name = "kmines-24.08.3.tar.xz";
     };
   };
   kmix = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kmix-23.08.5.tar.xz";
-      sha256 = "10415kj94d63fpx2i5xhbrj93i4d91hn8d1bbj484375vflsqwc6";
-      name = "kmix-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kmix-24.08.3.tar.xz";
+      sha256 = "0wgg657vlnn9b9d0b8c0lfzn5v997r7mlnrpvajbc06kwpd7cwd6";
+      name = "kmix-24.08.3.tar.xz";
     };
   };
   kmousetool = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kmousetool-23.08.5.tar.xz";
-      sha256 = "01wmhd0kb0xbyg5lr0vbj8nrk1ri5nllq5fd9pyq9whxvsar4fyz";
-      name = "kmousetool-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kmousetool-24.08.3.tar.xz";
+      sha256 = "169bxlz205js32vwzmkbaim5ndnx8nq93n5lq24ck13mkgslpxnw";
+      name = "kmousetool-24.08.3.tar.xz";
     };
   };
   kmouth = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kmouth-23.08.5.tar.xz";
-      sha256 = "15sa5q37fd9228m78d7w7xdfsy18hyd43snvrngiiw4317x9km4n";
-      name = "kmouth-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kmouth-24.08.3.tar.xz";
+      sha256 = "0kclp04d5l5ww1h23bbr32qfd3fdp5q4ii8f9pbg6lwmr7cf1gnj";
+      name = "kmouth-24.08.3.tar.xz";
     };
   };
   kmplot = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kmplot-23.08.5.tar.xz";
-      sha256 = "05rdpjc7hlwkh2klhvybjjq73g15apysk31wph2pljg46mwh9sc4";
-      name = "kmplot-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kmplot-24.08.3.tar.xz";
+      sha256 = "0sfl2q00pr9b6dgyp9q76mrm348yf638nkcsxs3182pw5vb0k2lb";
+      name = "kmplot-24.08.3.tar.xz";
     };
   };
   knavalbattle = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/knavalbattle-23.08.5.tar.xz";
-      sha256 = "09s7lax3yd4vx6rp29540vzy555b2yp1m7lq5pd8ighiww78pznb";
-      name = "knavalbattle-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/knavalbattle-24.08.3.tar.xz";
+      sha256 = "015yncmx80p6mj9q2990ca0c27dhr0yxz8w2a15y9lsn4qf6izkz";
+      name = "knavalbattle-24.08.3.tar.xz";
     };
   };
   knetwalk = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/knetwalk-23.08.5.tar.xz";
-      sha256 = "0d47650cc4cabycilhbc6zbrbbbsn4awiswsk91lzkp47jpvjfqb";
-      name = "knetwalk-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/knetwalk-24.08.3.tar.xz";
+      sha256 = "0gfwic82jwpxjqka1j2g89iir4bdc36z5yhcir5hyvk68iwkyiz1";
+      name = "knetwalk-24.08.3.tar.xz";
     };
   };
   knights = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/knights-23.08.5.tar.xz";
-      sha256 = "10xy3cr2z10l6zp2fp5kv8s94wbizz39afcg2i7n30w1r9pj6csn";
-      name = "knights-23.08.5.tar.xz";
-    };
-  };
-  knotes = {
-    version = "23.08.5";
-    src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/knotes-23.08.5.tar.xz";
-      sha256 = "1bh2f10z2djvf77rsdlrwg0s4crkirjqaw0cwjapv2d2y03blgx6";
-      name = "knotes-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/knights-24.08.3.tar.xz";
+      sha256 = "12yvwb8qipp5h2v23a6xfnjazxwhz65jn9ffqiamr3iqqg0grpyy";
+      name = "knights-24.08.3.tar.xz";
     };
   };
   koko = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/koko-23.08.5.tar.xz";
-      sha256 = "0drs0yj7r5qm762x2y5ixczvcnlk8gy7qsh3h88k0cb95wxgz7dq";
-      name = "koko-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/koko-24.08.3.tar.xz";
+      sha256 = "1b704ya5dzrg5lxc9y91aa79cc29yn7n3rh40h0i8mbi7mw6rakz";
+      name = "koko-24.08.3.tar.xz";
     };
   };
   kolf = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kolf-23.08.5.tar.xz";
-      sha256 = "1cfmdbplhabaz62zs0jrf0p146rm688riiapckg19mcqzcvqq8cq";
-      name = "kolf-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kolf-24.08.3.tar.xz";
+      sha256 = "1m7m2kdrf77fkap913rphs9gcism9xs2b2rp9fm0yrx2mx4wnaax";
+      name = "kolf-24.08.3.tar.xz";
     };
   };
   kollision = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kollision-23.08.5.tar.xz";
-      sha256 = "15amfmyma1p0gpq0xx3yix6n0wj469gws8pydpynmn75z89r61zz";
-      name = "kollision-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kollision-24.08.3.tar.xz";
+      sha256 = "1fha9g3341qwfzfhqyf1245bjg1j38aq0j925hblh3x4066v94i5";
+      name = "kollision-24.08.3.tar.xz";
     };
   };
   kolourpaint = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kolourpaint-23.08.5.tar.xz";
-      sha256 = "1kjaxab9iasszgn7zfq5lhb2nkxrkd42x16y6pqs9ar4ixc6nbwl";
-      name = "kolourpaint-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kolourpaint-24.08.3.tar.xz";
+      sha256 = "0nzip8vbk8dj7jlyr4kg2jxc2rri0rfiagv55kwyqsqh7vwzikqf";
+      name = "kolourpaint-24.08.3.tar.xz";
     };
   };
   kompare = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kompare-23.08.5.tar.xz";
-      sha256 = "0yajvzm98rqs214lp2rfrzz925ddgqgjmdxq7zm74qarixq3kyic";
-      name = "kompare-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kompare-24.08.3.tar.xz";
+      sha256 = "0bi8kk2wzpdygwvrza25bq27xm6zfi3i345p399dafa5dq7ng5sz";
+      name = "kompare-24.08.3.tar.xz";
     };
   };
   kongress = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kongress-23.08.5.tar.xz";
-      sha256 = "04mb4siivza5gjcyb68cv34vlkd9xsk79nv0z6g7f2l7ir7q9l42";
-      name = "kongress-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kongress-24.08.3.tar.xz";
+      sha256 = "1qk3bnqv1rp9fnjw5zzxnii90m63p370z0knbipvyc0sz7klbx27";
+      name = "kongress-24.08.3.tar.xz";
     };
   };
   konqueror = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/konqueror-23.08.5.tar.xz";
-      sha256 = "1yhc6yyw8549qmask70rqja1p70wcwbkg8hiln16bxsb6ngl9aw4";
-      name = "konqueror-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/konqueror-24.08.3.tar.xz";
+      sha256 = "1l0557bgh8f6w9zi09cym19i3d7g5j488fzxmq6sac080zw2zsld";
+      name = "konqueror-24.08.3.tar.xz";
     };
   };
   konquest = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/konquest-23.08.5.tar.xz";
-      sha256 = "0c04lzmacmx5ch5awsxn2wx0vyv632qazypak0vp45jm885fg059";
-      name = "konquest-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/konquest-24.08.3.tar.xz";
+      sha256 = "13c7r7v7l6caafi3ivwhdmqiwj5m5lx92v8nhkjy13vp8bzk23pz";
+      name = "konquest-24.08.3.tar.xz";
     };
   };
   konsole = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/konsole-23.08.5.tar.xz";
-      sha256 = "1jn1c01cc6xsgd5b6c2q0fbr9fdn0nqzfc9fwsy4cyn279sj1yy6";
-      name = "konsole-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/konsole-24.08.3.tar.xz";
+      sha256 = "1njqa33bgxhy9av0dr7yh4xz7iqw5whr9g55v6gm8l40xfkrhx38";
+      name = "konsole-24.08.3.tar.xz";
     };
   };
   kontact = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kontact-23.08.5.tar.xz";
-      sha256 = "1p205y9z0y7khvpbl9lq9yl1z6pvnpl98yj8baj42rfynnvj5sx6";
-      name = "kontact-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kontact-24.08.3.tar.xz";
+      sha256 = "11jqn33j0yrvaz8d3bs22p069ladd5z6qpdsqwdnhi97fl45f8ha";
+      name = "kontact-24.08.3.tar.xz";
     };
   };
   kontactinterface = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kontactinterface-23.08.5.tar.xz";
-      sha256 = "1gxjb3g3a2prbiki6f980vm9jdkiicnw138p8clvarw1zqr6vwgd";
-      name = "kontactinterface-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kontactinterface-24.08.3.tar.xz";
+      sha256 = "0982np07c9ph1xcn183623mfrxrx7dbfhk045y701xzhv4mircds";
+      name = "kontactinterface-24.08.3.tar.xz";
     };
   };
   kontrast = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kontrast-23.08.5.tar.xz";
-      sha256 = "1azx1x3136z2qzf3drw52k9l8g8vffc0jx0pvfpqhgkpi471l4vy";
-      name = "kontrast-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kontrast-24.08.3.tar.xz";
+      sha256 = "1hgr9k16555sc6x2fhz0m1p3dh3zasigi2qjlbsgjc6jfsam8gf3";
+      name = "kontrast-24.08.3.tar.xz";
     };
   };
   konversation = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/konversation-23.08.5.tar.xz";
-      sha256 = "1gi57pk10cs8cnaw26xjp8ffyqi77azvns99c5mmk29pfwb6ymv0";
-      name = "konversation-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/konversation-24.08.3.tar.xz";
+      sha256 = "0nxkgh2cl4zgj61n4v41m4zbci7rb9q0iyzy9lhrbs6gj14adxbm";
+      name = "konversation-24.08.3.tar.xz";
     };
   };
   kopeninghours = {
-    version = "23.08.5";
-    src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kopeninghours-23.08.5.tar.xz";
-      sha256 = "0ihrjdyxaw5a5wvyjx6n0gl5l37djrqlc30mwaf9ihwrbvvlqb16";
-      name = "kopeninghours-23.08.5.tar.xz";
-    };
-  };
-  kopete = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kopete-23.08.5.tar.xz";
-      sha256 = "0ccf3flphc1zh59np8y0pl6rvq0ff9qfrqqmaqzfqmn2y02piy0a";
-      name = "kopete-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kopeninghours-24.08.3.tar.xz";
+      sha256 = "1d5fkknqj01blza51pl58qxrw9b09a9wma9ca2my11wqmva80y44";
+      name = "kopeninghours-24.08.3.tar.xz";
     };
   };
   korganizer = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/korganizer-23.08.5.tar.xz";
-      sha256 = "1hgdrnax7m5ngjh8qcxsxr2aq3cdx56bkzl747byh08klrmbx9n4";
-      name = "korganizer-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/korganizer-24.08.3.tar.xz";
+      sha256 = "0q4zssc092g61v0lzccb01v8crqvqg1f5f57wgsd7278zql51smb";
+      name = "korganizer-24.08.3.tar.xz";
     };
   };
   kosmindoormap = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kosmindoormap-23.08.5.tar.xz";
-      sha256 = "00xb91x3d3r3wmlyw83975f4h2igmbybi3ac951jal1nfpix8yv4";
-      name = "kosmindoormap-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kosmindoormap-24.08.3.tar.xz";
+      sha256 = "1ybj9a8r25wbbrwlh2y2799jhf9l5bh9v33xiy1gbw15qp65ks1p";
+      name = "kosmindoormap-24.08.3.tar.xz";
     };
   };
   kpat = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kpat-23.08.5.tar.xz";
-      sha256 = "1grilk4jdaygfi63h7km8q1iv82sz2azsmgzbzz67alg4add1k6m";
-      name = "kpat-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kpat-24.08.3.tar.xz";
+      sha256 = "06wc51w14q5fsl0hw0sk28fx81wzy4qchd0nqvbfky0fgl55w3vy";
+      name = "kpat-24.08.3.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kpimtextedit-23.08.5.tar.xz";
-      sha256 = "1ir7wxlbfmagnnmh15b0k7gqhvlrl2mzmin9nf9c20l21hmrdp2f";
-      name = "kpimtextedit-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kpimtextedit-24.08.3.tar.xz";
+      sha256 = "150gq6vgmrr16kx80fq9f17s80kvmqhpm80p52ykw8nx7y8fw93x";
+      name = "kpimtextedit-24.08.3.tar.xz";
     };
   };
   kpkpass = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kpkpass-23.08.5.tar.xz";
-      sha256 = "1cfsgky40zszyjbil7xjf12dbg1aymza2db70ghkvjjsp2xn17nn";
-      name = "kpkpass-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kpkpass-24.08.3.tar.xz";
+      sha256 = "0j7a8gncrr4pfn0dwc5pkni51r1snc9irrpip6jxa4np26fjmkms";
+      name = "kpkpass-24.08.3.tar.xz";
     };
   };
   kpmcore = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kpmcore-23.08.5.tar.xz";
-      sha256 = "0yj1hpg53w3rfahhchslhgiw7yakxc99jyf59kzdv4z55mql0jml";
-      name = "kpmcore-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kpmcore-24.08.3.tar.xz";
+      sha256 = "09f27v7s4gz86l8lrm4lf41bkw1rnixjjqd5z1p5jswp8yni0ais";
+      name = "kpmcore-24.08.3.tar.xz";
     };
   };
   kpublictransport = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kpublictransport-23.08.5.tar.xz";
-      sha256 = "0n2s4l5vrsnmyj0p2icqrjc8qc3g5cm8nkhq4q6k29lbkrpfbxz3";
-      name = "kpublictransport-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kpublictransport-24.08.3.tar.xz";
+      sha256 = "1zb4pkba9rrh7n7w3kvpbxniq54gvf9x71g5x67006fwqvbvhn33";
+      name = "kpublictransport-24.08.3.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kqtquickcharts-23.08.5.tar.xz";
-      sha256 = "1zikypr3v8kqs2qxc1x09acr25i6blcqfhqlgy65k26gb9qk1xk2";
-      name = "kqtquickcharts-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kqtquickcharts-24.08.3.tar.xz";
+      sha256 = "1yvp31cdy6cwh6dzrh91ic5x6cxay3rjhdxkljpwj0h7v0s5kn23";
+      name = "kqtquickcharts-24.08.3.tar.xz";
     };
   };
   krdc = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/krdc-23.08.5.tar.xz";
-      sha256 = "1x2ry209mqazv2l9cx51x86ivpw5wia5cc3cbp7034ianbmprif2";
-      name = "krdc-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/krdc-24.08.3.tar.xz";
+      sha256 = "1w0ah69yvrvklwv8l3hv6jgh86j7qf9h375gkkjaw0j78c4a811g";
+      name = "krdc-24.08.3.tar.xz";
     };
   };
   krecorder = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/krecorder-23.08.5.tar.xz";
-      sha256 = "0198wy6pa9nc1lly4szfxyma2np693pkg408iljxx3pxxi8vvvn8";
-      name = "krecorder-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/krecorder-24.08.3.tar.xz";
+      sha256 = "0y6kzqy9bfa4rgb3jaq59dr0zfd0c1q2lymjh5rzmhivd68pfsak";
+      name = "krecorder-24.08.3.tar.xz";
     };
   };
   kreversi = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kreversi-23.08.5.tar.xz";
-      sha256 = "1mddxiawjyzjpwvb72jrh10012kq3q7nlvi33v02xs4qlw1npyy0";
-      name = "kreversi-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kreversi-24.08.3.tar.xz";
+      sha256 = "0w3zal8dvlsx56ykfh9yvpv8kaznigjlxlqa0b7cm33bz85x6dl4";
+      name = "kreversi-24.08.3.tar.xz";
     };
   };
   krfb = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/krfb-23.08.5.tar.xz";
-      sha256 = "0xmkzrg408qab1nrv48kkpghxds6vm981iipqrfc2fv8b2khmr46";
-      name = "krfb-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/krfb-24.08.3.tar.xz";
+      sha256 = "0zlckbi0dchg285anf8rg061g6l5shmhxqq5chq6rnvb6n3i6qjb";
+      name = "krfb-24.08.3.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kross-interpreters-23.08.5.tar.xz";
-      sha256 = "0yzs6y42m9dx02ig9i2m932q6qcclg0r67sd4k53c038giri0y1m";
-      name = "kross-interpreters-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kross-interpreters-24.08.3.tar.xz";
+      sha256 = "1wmh2amba3zyjimqx2djh0lfagjw3ql3251qy2idbwdg4vqk840r";
+      name = "kross-interpreters-24.08.3.tar.xz";
     };
   };
   kruler = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kruler-23.08.5.tar.xz";
-      sha256 = "0gilrz96yidqx698vs42gymb552d16vjwynmnpxs8hsr2z8snsqs";
-      name = "kruler-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kruler-24.08.3.tar.xz";
+      sha256 = "1inmxi2chzh6k5vhprixfnbmw4y1y8q0xji5xkyjxszxv4f8iih5";
+      name = "kruler-24.08.3.tar.xz";
     };
   };
   ksanecore = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ksanecore-23.08.5.tar.xz";
-      sha256 = "18lv3lvh4cx4jwsdwa2ip9qngf7bd1vdf62xhfyb969py75c869x";
-      name = "ksanecore-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ksanecore-24.08.3.tar.xz";
+      sha256 = "1ypgzrcawh19hfkzm2i02sbjh6h48nacrp72463ndgwafvp43ckr";
+      name = "ksanecore-24.08.3.tar.xz";
     };
   };
   kshisen = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kshisen-23.08.5.tar.xz";
-      sha256 = "1xa6nmgcavxxsiw0igjqfkzlr6qv5d620mp606afi890qw2firzj";
-      name = "kshisen-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kshisen-24.08.3.tar.xz";
+      sha256 = "0ii526004gr7zigb7dbh6d7byj8lw74r65gd0nj61h0zvdi6xpgv";
+      name = "kshisen-24.08.3.tar.xz";
     };
   };
   ksirk = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ksirk-23.08.5.tar.xz";
-      sha256 = "0rggnzv6kaabqb6nhr6ldxfbn4lndr60vfch34lhwwgpb5f06d3a";
-      name = "ksirk-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ksirk-24.08.3.tar.xz";
+      sha256 = "19i8y30fdjnmhmzhmjnd2an2v48p9gdb1yl9qpjbqn9kfhmj16s4";
+      name = "ksirk-24.08.3.tar.xz";
     };
   };
   ksmtp = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ksmtp-23.08.5.tar.xz";
-      sha256 = "1i8vmk1cmill8arglq1af0ck2r0j3bzx4sfz8r94bh0ybfarh1nx";
-      name = "ksmtp-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ksmtp-24.08.3.tar.xz";
+      sha256 = "1da11sbdny7hlnaylyddhaxjxch5vjrmniz0m7b2rh80w335d5sn";
+      name = "ksmtp-24.08.3.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ksnakeduel-23.08.5.tar.xz";
-      sha256 = "1whqx45pg8kzhwvip20i408j6qk622cvisbpv91kfd0ab76p2k4b";
-      name = "ksnakeduel-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ksnakeduel-24.08.3.tar.xz";
+      sha256 = "1nyysxcnc2h0n842zzna8vjsvcfx46x15qy2whizali9n4ikaypl";
+      name = "ksnakeduel-24.08.3.tar.xz";
     };
   };
   kspaceduel = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kspaceduel-23.08.5.tar.xz";
-      sha256 = "0cf1yi05l0s05p8p38m6ygqjxb9zyiijf89raw8y2kjhp30cnjsn";
-      name = "kspaceduel-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kspaceduel-24.08.3.tar.xz";
+      sha256 = "0kwgvahq3q8512vjydy3ppsm6lsrvk1khbks1hbfzaf77fpiad2r";
+      name = "kspaceduel-24.08.3.tar.xz";
     };
   };
   ksquares = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ksquares-23.08.5.tar.xz";
-      sha256 = "055wkwr7nhwlzzqbz8m34yi4zgsnnw8pbxdn30d2rndra9kxmmx0";
-      name = "ksquares-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ksquares-24.08.3.tar.xz";
+      sha256 = "121fimsah3rdzyhx43dy793kkvvvfw072cm3zdrmskk067q23y9m";
+      name = "ksquares-24.08.3.tar.xz";
     };
   };
   ksudoku = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ksudoku-23.08.5.tar.xz";
-      sha256 = "0rhpjhmqk4xhcjxi2l0v7yzhsa8b8mmgsylmxl4hw4lsvp7vx5lj";
-      name = "ksudoku-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ksudoku-24.08.3.tar.xz";
+      sha256 = "0acnd8756w7q3ysj19k190bvdqdg9bv1bgcnms8d46wi2fbhqc82";
+      name = "ksudoku-24.08.3.tar.xz";
     };
   };
   ksystemlog = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ksystemlog-23.08.5.tar.xz";
-      sha256 = "0mn36n3g5g7sihw2r2y1a79ggmxpwikvxkh1rlhpavx721jh7rl0";
-      name = "ksystemlog-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ksystemlog-24.08.3.tar.xz";
+      sha256 = "1wjrpg4xk2bxxshc4al8l4hzx0zin1ymik7a85clqm0fcn04wn1y";
+      name = "ksystemlog-24.08.3.tar.xz";
     };
   };
   kteatime = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kteatime-23.08.5.tar.xz";
-      sha256 = "1rn23hlnn9grjrx5kh2c9dsx8pm3gd0rg6i49wwrml2hvmkmg1af";
-      name = "kteatime-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kteatime-24.08.3.tar.xz";
+      sha256 = "08cc0f2ihm315crbynaz8k76s0cylrl9j1ixx5abp60afc8wvhf5";
+      name = "kteatime-24.08.3.tar.xz";
     };
   };
   ktimer = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ktimer-23.08.5.tar.xz";
-      sha256 = "05nxbzh4ka0w8f40q15wm7lj0vpgq70q2qb3vfliv7xdz4b59yjm";
-      name = "ktimer-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ktimer-24.08.3.tar.xz";
+      sha256 = "1x90m6iabdmxdhcr3aibr9s31vymh7q9dhkqjzwz2mg6lqwi1ppj";
+      name = "ktimer-24.08.3.tar.xz";
     };
   };
   ktnef = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ktnef-23.08.5.tar.xz";
-      sha256 = "0a5ld53az9k8csb6psb622xx4nm96f6wz96z5rfdbnamqmyci7rp";
-      name = "ktnef-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ktnef-24.08.3.tar.xz";
+      sha256 = "0n68h3y3wzm2wcy8x2shrvflkvkix6s78a96xxbvz6p3gdjj6086";
+      name = "ktnef-24.08.3.tar.xz";
     };
   };
   ktorrent = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ktorrent-23.08.5.tar.xz";
-      sha256 = "10npi12qdibzpxjx102fh8fxiv5gk89xlp1s43aq01mckcnsvf0n";
-      name = "ktorrent-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ktorrent-24.08.3.tar.xz";
+      sha256 = "0h5dgk8sashlq44jgqk1f1pjw0yvlskvj1nhl2l1v9axpnyvj19p";
+      name = "ktorrent-24.08.3.tar.xz";
     };
   };
   ktouch = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ktouch-23.08.5.tar.xz";
-      sha256 = "0pcwypzfn5kh1byvj902vcsxsiyqqbp8w4xv51k6g90darrjl41d";
-      name = "ktouch-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ktouch-24.08.3.tar.xz";
+      sha256 = "1q3y28g399cvc5cajb47j14nhi8w5q1r5vd9r0gv8m6lx0nmpa7z";
+      name = "ktouch-24.08.3.tar.xz";
     };
   };
   ktrip = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ktrip-23.08.5.tar.xz";
-      sha256 = "17kn0jqhraxp5anj18lhv4v6xwjx3qybnsvz47biwbfiy8b715yl";
-      name = "ktrip-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ktrip-24.08.3.tar.xz";
+      sha256 = "1djl461qlimmdg2s2lyalfv3y3dgva3jbw930i42ra9hwdh6py5p";
+      name = "ktrip-24.08.3.tar.xz";
     };
   };
   ktuberling = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/ktuberling-23.08.5.tar.xz";
-      sha256 = "1263qkjvbg0dcrrr7w847vm9mq249glwgvxn9i5yck5qdk3cb4wm";
-      name = "ktuberling-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/ktuberling-24.08.3.tar.xz";
+      sha256 = "1xfklm5f8yrxsyk79qv64akgn9rbph754lqxalf2g64raq596alf";
+      name = "ktuberling-24.08.3.tar.xz";
     };
   };
   kturtle = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kturtle-23.08.5.tar.xz";
-      sha256 = "1mhd8b4rdysvvcjh37vr36ykg2avzdl3sgdsn5svzdga808vc8z4";
-      name = "kturtle-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kturtle-24.08.3.tar.xz";
+      sha256 = "1fbmcj34p7z460qjg4ig6vgjvhn6y2b58pws2kcji15dfzikdn02";
+      name = "kturtle-24.08.3.tar.xz";
     };
   };
   kubrick = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kubrick-23.08.5.tar.xz";
-      sha256 = "000cc8rf63y2km0zzykpdxv24d5jp83p71kf4f3jxqr1lan2gxbm";
-      name = "kubrick-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kubrick-24.08.3.tar.xz";
+      sha256 = "072lhgv5ijym1wd0js28vcjw5bkhy49y2qjd2vmrdl9cggxs6815";
+      name = "kubrick-24.08.3.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kwalletmanager-23.08.5.tar.xz";
-      sha256 = "1f45jqzn5j23adxb8p7z468klbn42kg2idcjqjm616kia348l7rr";
-      name = "kwalletmanager-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kwalletmanager-24.08.3.tar.xz";
+      sha256 = "1gx4n5xqn05i3yr86g2z13qfz5dqyissbw9pl5s1fri7jc6hrgdf";
+      name = "kwalletmanager-24.08.3.tar.xz";
     };
   };
   kwave = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kwave-23.08.5.tar.xz";
-      sha256 = "0264rz92198pa6rdjiim95z50wlp0myyr2f56m82cig5x69kl666";
-      name = "kwave-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kwave-24.08.3.tar.xz";
+      sha256 = "118837lks09hmdg2c01fhjmby0i22smvm2a91g352154qfrihgca";
+      name = "kwave-24.08.3.tar.xz";
     };
   };
   kweather = {
-    version = "23.08.5";
+    version = "24.08.3";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.08.3/src/kweather-24.08.3.tar.xz";
+      sha256 = "0kdxnnbh8xy13j0bpf2lxpc6c8bnffpfq40pklklrksk96fs181p";
+      name = "kweather-24.08.3.tar.xz";
+    };
+  };
+  kweathercore = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kweather-23.08.5.tar.xz";
-      sha256 = "04qab954y4mlz7ng1giyc20ndmihi0plli4wqjl6clzip7wi99l7";
-      name = "kweather-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kweathercore-24.08.3.tar.xz";
+      sha256 = "1z9xzl31rfs01ilr1dqgc8v2lrrrh3xkyxajamxsczybalw6g04w";
+      name = "kweathercore-24.08.3.tar.xz";
     };
   };
   kwordquiz = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/kwordquiz-23.08.5.tar.xz";
-      sha256 = "1w5hczhn0cv7r89s5kq1smwc1kkpsxrd7bqan4v26jd0d4r28jjy";
-      name = "kwordquiz-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/kwordquiz-24.08.3.tar.xz";
+      sha256 = "06ma40x4bjy3krxchc4ydaz48imxgr7drly8rxx7pxnn73105yz2";
+      name = "kwordquiz-24.08.3.tar.xz";
     };
   };
   libgravatar = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libgravatar-23.08.5.tar.xz";
-      sha256 = "15ynbjn2lrz08iriqf2il2b7hqwvypb758p24z1d6hj68hjgl9dc";
-      name = "libgravatar-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libgravatar-24.08.3.tar.xz";
+      sha256 = "1qw9kimg1ag5ds94sh8c702q4gl53bvvnr3pynx31vxifh9s2dhn";
+      name = "libgravatar-24.08.3.tar.xz";
     };
   };
   libkcddb = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libkcddb-23.08.5.tar.xz";
-      sha256 = "1igrrhzvs1rvn8p1cmiwl68h3bza4wc1pkllphksq5vjb9w9plj3";
-      name = "libkcddb-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libkcddb-24.08.3.tar.xz";
+      sha256 = "068vjkprspb3pmargfinlr9sj3127997n0b1a3g4r1nblja5s9y4";
+      name = "libkcddb-24.08.3.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libkcompactdisc-23.08.5.tar.xz";
-      sha256 = "1zwn9nic6fm2wkyhdc8ssyq0jjc6jrvc7aym422fzkmhr104llkg";
-      name = "libkcompactdisc-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libkcompactdisc-24.08.3.tar.xz";
+      sha256 = "0ia110ngsiiyzyp69mf1achkw4fiysdlacb6kiwhp2jny85lhm4d";
+      name = "libkcompactdisc-24.08.3.tar.xz";
     };
   };
   libkdcraw = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libkdcraw-23.08.5.tar.xz";
-      sha256 = "04cgjz0f580v8nszki2qk6ms7p0wp8zj0pxsnwr80ipz97j8045b";
-      name = "libkdcraw-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libkdcraw-24.08.3.tar.xz";
+      sha256 = "0m805mi1xvki2a7cfaq0dcaxksv0nw8h95ff6rf3khbdlf0w01pi";
+      name = "libkdcraw-24.08.3.tar.xz";
     };
   };
   libkdegames = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libkdegames-23.08.5.tar.xz";
-      sha256 = "1vggyamhr15k29zkyyjp0kgvq8n9a4yyxaal41w06q3x6bs87i8a";
-      name = "libkdegames-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libkdegames-24.08.3.tar.xz";
+      sha256 = "1vllpx6y06gv8fbvaav3cm0mpc2g2rsbkl798slviy9pcw62xjvb";
+      name = "libkdegames-24.08.3.tar.xz";
     };
   };
   libkdepim = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libkdepim-23.08.5.tar.xz";
-      sha256 = "17yvnpgrmwi23b3ia3c73nzma2n46jh7n9a1vjgivjx32rs2w7kf";
-      name = "libkdepim-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libkdepim-24.08.3.tar.xz";
+      sha256 = "01gxc1vrgn2m5ryp0bwinbms34pnwf1aypg2idfdyklk6xp390qg";
+      name = "libkdepim-24.08.3.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libkeduvocdocument-23.08.5.tar.xz";
-      sha256 = "05lyycpx6yz6xg0z88fmlf1zzlxwiy9nkk1ma88p8f06kz1qkbmx";
-      name = "libkeduvocdocument-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libkeduvocdocument-24.08.3.tar.xz";
+      sha256 = "1i7iqhvmld1cnwpl65cm8i2aw7mrybp2zhg6lm9965bvyvkx9gyr";
+      name = "libkeduvocdocument-24.08.3.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libkexiv2-23.08.5.tar.xz";
-      sha256 = "1wlv3byg8lkc57mr1mf1ymc1ghg49im6xr6bgvqzlrchg4q30h9i";
-      name = "libkexiv2-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libkexiv2-24.08.3.tar.xz";
+      sha256 = "01l9zdnc7k6msi5n2k1zprigcxs22bjhfaczvb94lngv390naf4z";
+      name = "libkexiv2-24.08.3.tar.xz";
     };
   };
   libkgapi = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libkgapi-23.08.5.tar.xz";
-      sha256 = "18yp81mbq0dvpmi1yiab6nnjg65n89fl3l2iw9rnm8m8lcr9y90h";
-      name = "libkgapi-23.08.5.tar.xz";
-    };
-  };
-  libkipi = {
-    version = "23.08.5";
-    src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libkipi-23.08.5.tar.xz";
-      sha256 = "11b2c3qwb47ijr7q04hcc50kwdclig9n72injadw7df6fnp18h3j";
-      name = "libkipi-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libkgapi-24.08.3.tar.xz";
+      sha256 = "0iscpbx507mwmgq6hqbl0qbc3b88inhllbc13wws9pp0bzx5n4xp";
+      name = "libkgapi-24.08.3.tar.xz";
     };
   };
   libkleo = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libkleo-23.08.5.tar.xz";
-      sha256 = "09a6ihlia4wpj5lwwih94w92xw277fk6bdj1ngbzix8cnzjd6c23";
-      name = "libkleo-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libkleo-24.08.3.tar.xz";
+      sha256 = "1skzzp2dn4l8fgpgnsj15w87z5pv0a0d59983rpc9y5p1dwv4w5y";
+      name = "libkleo-24.08.3.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libkmahjongg-23.08.5.tar.xz";
-      sha256 = "0rf37nbxr6m2l7dgj8alfh57zmp39d76swrvv98k9hn5dh5v923s";
-      name = "libkmahjongg-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libkmahjongg-24.08.3.tar.xz";
+      sha256 = "1dvgjy7v7q9d4q7b412lfbwpx4g4gnlxj3yrc7hxr96drgsiddzm";
+      name = "libkmahjongg-24.08.3.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libkomparediff2-23.08.5.tar.xz";
-      sha256 = "1l2awsm0ikf1kba72j67k0x5jfc48398pw406saq86l1mcfl23fr";
-      name = "libkomparediff2-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libkomparediff2-24.08.3.tar.xz";
+      sha256 = "0rvsx5ljc5g7vwkmparyfbqz6jh3dn7w4548wbl1wvnmfzn9i47d";
+      name = "libkomparediff2-24.08.3.tar.xz";
     };
   };
   libksane = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libksane-23.08.5.tar.xz";
-      sha256 = "0vig4iws3c1kl1749gfig9g7fjz31g35lysb9ijdbzck46czzpfy";
-      name = "libksane-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libksane-24.08.3.tar.xz";
+      sha256 = "1bz1dmb9snr6q4xq044wyh2dp88ki1n83x89by93g7dcb2j5x1b7";
+      name = "libksane-24.08.3.tar.xz";
     };
   };
   libksieve = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libksieve-23.08.5.tar.xz";
-      sha256 = "0p422lvgvm1ma0vm4wf24d1bhjj4jns7qaxp8nkhwhsvs0nlh1js";
-      name = "libksieve-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libksieve-24.08.3.tar.xz";
+      sha256 = "16dfsd3waqzmn3vi90bxaikh450abnvlljwvafz1v6ys5p5p98kv";
+      name = "libksieve-24.08.3.tar.xz";
     };
   };
   libktorrent = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/libktorrent-23.08.5.tar.xz";
-      sha256 = "1gcpsa49g35jymy9162pjanx8ih0q7viygqwdvvylslfb8zkr8hg";
-      name = "libktorrent-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/libktorrent-24.08.3.tar.xz";
+      sha256 = "1z6l0axvarzbis4zdfrfga1s1lfyqk7w6320mw9a51lawy3k492q";
+      name = "libktorrent-24.08.3.tar.xz";
     };
   };
   lokalize = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/lokalize-23.08.5.tar.xz";
-      sha256 = "0v1yhcljbzlm4jgk5bc7d6bp13s6si7issi7h4mz92awpp0a6fc5";
-      name = "lokalize-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/lokalize-24.08.3.tar.xz";
+      sha256 = "1lln9m37f65173l412kx3240wb4iy501rr1q1dybb52l9bzpbf74";
+      name = "lokalize-24.08.3.tar.xz";
     };
   };
   lskat = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/lskat-23.08.5.tar.xz";
-      sha256 = "1qg1y9lhk9x573gwzs6c84bcx7nsmn80il29w5gxf88hkngznlsd";
-      name = "lskat-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/lskat-24.08.3.tar.xz";
+      sha256 = "0m65gqkl2zb271cidqsmwvzzjisncnaf3wxlidg3kf4sbv2hd31f";
+      name = "lskat-24.08.3.tar.xz";
     };
   };
   mailcommon = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/mailcommon-23.08.5.tar.xz";
-      sha256 = "1h0gsrgxxvyhjy7vsh21wch1j1lwadjnyvssvvdzncw2ky63ppb5";
-      name = "mailcommon-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/mailcommon-24.08.3.tar.xz";
+      sha256 = "02k7m5q31jyfv8673vwplm9ihh9f9sq8cl86303ai2m7q9w7ffnq";
+      name = "mailcommon-24.08.3.tar.xz";
     };
   };
   mailimporter = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/mailimporter-23.08.5.tar.xz";
-      sha256 = "0njkw27ag6z21n6sp1395mv4khf9r6qi5333nfspqw690gfjp5wl";
-      name = "mailimporter-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/mailimporter-24.08.3.tar.xz";
+      sha256 = "1kaq8db3j7glfvjp9x2k6gxshi4ikr8nz3qmgmk5lcadcjvk06y8";
+      name = "mailimporter-24.08.3.tar.xz";
     };
   };
   marble = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/marble-23.08.5.tar.xz";
-      sha256 = "120b987irps4i80amri7d7ci28vi6zjd74nc0m5n9y954wqzyv45";
-      name = "marble-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/marble-24.08.3.tar.xz";
+      sha256 = "0w83y8d2v59wrf0g5vrchs754866xnj1y0n2ji2l46qyfjm1yg65";
+      name = "marble-24.08.3.tar.xz";
     };
   };
   markdownpart = {
-    version = "23.08.5";
+    version = "24.08.3";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.08.3/src/markdownpart-24.08.3.tar.xz";
+      sha256 = "0ixk2qiqsrhvsrk81c3jiwgh0c5w1r5xynqgwxppq86miy2r49zy";
+      name = "markdownpart-24.08.3.tar.xz";
+    };
+  };
+  massif-visualizer = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/markdownpart-23.08.5.tar.xz";
-      sha256 = "1wpbspb5xhxqybanc5ckwrb2h5fqa3ivj564i31jbxlkwdvmp41j";
-      name = "markdownpart-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/massif-visualizer-24.08.3.tar.xz";
+      sha256 = "1nvjnq9yqlzsxs3wpxhlpadrwf3xls33507l76yrri2piv39mgq5";
+      name = "massif-visualizer-24.08.3.tar.xz";
     };
   };
   mbox-importer = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/mbox-importer-23.08.5.tar.xz";
-      sha256 = "1ar06iz73qs81k6bd2n77qj4390ql37j37w50jvjpbysbxk2knjz";
-      name = "mbox-importer-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/mbox-importer-24.08.3.tar.xz";
+      sha256 = "1ikk7ff58bizrh7p1237wkgcnbackscsq6grfpbpd68ymjqzmzxi";
+      name = "mbox-importer-24.08.3.tar.xz";
     };
   };
   merkuro = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/merkuro-23.08.5.tar.xz";
-      sha256 = "15s2hwwh9b4jf11am6v7llsgvix11y6qnlwdspyzpq45378hwpcs";
-      name = "merkuro-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/merkuro-24.08.3.tar.xz";
+      sha256 = "08lp3wrr8fhl0izq0xyzn5xpzwndj6pwzim461a0z562ns2b8mr0";
+      name = "merkuro-24.08.3.tar.xz";
     };
   };
   messagelib = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/messagelib-23.08.5.tar.xz";
-      sha256 = "1y6xa3z6j04gxdwcfk3y4pskx7blvpxwrixxgjadba51x4lsydys";
-      name = "messagelib-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/messagelib-24.08.3.tar.xz";
+      sha256 = "1pfv5wkypvji5kcfbn1ahk48glgjc9b3p1l1856av7vw48gyhz76";
+      name = "messagelib-24.08.3.tar.xz";
+    };
+  };
+  mimetreeparser = {
+    version = "24.08.3";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.08.3/src/mimetreeparser-24.08.3.tar.xz";
+      sha256 = "11139yly68vcnr0rv8fpj56872lzf0rspxmhv86yvlw89j4d0x3s";
+      name = "mimetreeparser-24.08.3.tar.xz";
     };
   };
   minuet = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/minuet-23.08.5.tar.xz";
-      sha256 = "1bk5y99gb1qmvyf48vk6gfwyqi6nk535868k3jm375bvd956sd3m";
-      name = "minuet-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/minuet-24.08.3.tar.xz";
+      sha256 = "182zl0da83z7jzyzq38h56ncr4dr3sbrc2m7d3i7k43dprcjzkvg";
+      name = "minuet-24.08.3.tar.xz";
     };
   };
   neochat = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/neochat-23.08.5.tar.xz";
-      sha256 = "0cj6j08g5ng1vifpb49rks9kp4mfb3h466n6afw9dk0xxgccc06k";
-      name = "neochat-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/neochat-24.08.3.tar.xz";
+      sha256 = "028ggn7bk6qlnbbdkyl6ivh1ks5cvpjgifca8h65nh5zivv8i2gj";
+      name = "neochat-24.08.3.tar.xz";
     };
   };
   okular = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/okular-23.08.5.tar.xz";
-      sha256 = "0r73ki98lv3293s7zvz3rq2xgj9z2jbqy3p7gs8518knn5lizmfm";
-      name = "okular-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/okular-24.08.3.tar.xz";
+      sha256 = "16ywzr3vjyil6gh54sn8afd6w91sv0qnz0nxdp2l1mgd08rsp65k";
+      name = "okular-24.08.3.tar.xz";
     };
   };
   palapeli = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/palapeli-23.08.5.tar.xz";
-      sha256 = "1lc9dc25bbagqz6iklwvk81pknwvc2a7kjicmyj8zz5432d7psps";
-      name = "palapeli-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/palapeli-24.08.3.tar.xz";
+      sha256 = "1yf5bvnrhmk8v93vf5n97ry282glbf6rad3ljifxj5y1iaxnaffs";
+      name = "palapeli-24.08.3.tar.xz";
     };
   };
   parley = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/parley-23.08.5.tar.xz";
-      sha256 = "0rr0dn714khrrgda0lmsd81l0fyc84q3f3xc4fhblz6icj37b5an";
-      name = "parley-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/parley-24.08.3.tar.xz";
+      sha256 = "0bfn165rhz0jidw1mgkd5wjin9hdr0nyc7w79166r1vwlv4iar9k";
+      name = "parley-24.08.3.tar.xz";
     };
   };
   partitionmanager = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/partitionmanager-23.08.5.tar.xz";
-      sha256 = "0d08sgml90minr2y1k8niz6d74hh5lavaaa1j0bvyj8gfgkdwflq";
-      name = "partitionmanager-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/partitionmanager-24.08.3.tar.xz";
+      sha256 = "1kgrgmhbl0k41ykvr7hmfspfra891rjdww220b2a80qnmjkrngbs";
+      name = "partitionmanager-24.08.3.tar.xz";
     };
   };
   picmi = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/picmi-23.08.5.tar.xz";
-      sha256 = "0f1zvl7sidpaw1y93xrqg704s44l8wg405c5pas4yahl6nrs1i1x";
-      name = "picmi-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/picmi-24.08.3.tar.xz";
+      sha256 = "1h2sxrdga3vxm9qgbvdcznpics05i12v6yq4v2vvy4yr2wxlj3iv";
+      name = "picmi-24.08.3.tar.xz";
     };
   };
-  pim-data-exporter = {
-    version = "23.08.5";
+  pimcommon = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/pim-data-exporter-23.08.5.tar.xz";
-      sha256 = "0axzlzam82c70868dc93lwljbc5rllkrslyn4cnc33fvz1xf41kc";
-      name = "pim-data-exporter-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/pimcommon-24.08.3.tar.xz";
+      sha256 = "0b9v5xbh0i6sky2lwcvlslcmg31fd0dh5qmb9d7m6jsxgw3lghnc";
+      name = "pimcommon-24.08.3.tar.xz";
     };
   };
-  pim-sieve-editor = {
-    version = "23.08.5";
+  pim-data-exporter = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/pim-sieve-editor-23.08.5.tar.xz";
-      sha256 = "1r756987lwzl27mcdsb0k2wa8crm2lw1xvr197f73j3bnd4a3njx";
-      name = "pim-sieve-editor-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/pim-data-exporter-24.08.3.tar.xz";
+      sha256 = "0xqrzb52rwf4b5k4lncwj7hhrrdy2z02z5c14zwd8dpi1rj7ra1b";
+      name = "pim-data-exporter-24.08.3.tar.xz";
     };
   };
-  pimcommon = {
-    version = "23.08.5";
+  pim-sieve-editor = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/pimcommon-23.08.5.tar.xz";
-      sha256 = "0bjdbz89141rh1895c4ghx3s2v93wpdghpymi50203rark1iqnsz";
-      name = "pimcommon-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/pim-sieve-editor-24.08.3.tar.xz";
+      sha256 = "1dvfvl3hgp4v70n2i4b5mh0zkyjn1xwxrmh0lf20ywyzxhq6zl80";
+      name = "pim-sieve-editor-24.08.3.tar.xz";
     };
   };
   plasmatube = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/plasmatube-23.08.5.tar.xz";
-      sha256 = "178vgir5j2535q6gh2p11c7gjsm61f368lmysr8jdmsr43f4zjk6";
-      name = "plasmatube-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/plasmatube-24.08.3.tar.xz";
+      sha256 = "0g5w59d3ly5rwfjkp92nanfyd3jna3c5clk6max152qmqm6d66z0";
+      name = "plasmatube-24.08.3.tar.xz";
     };
   };
   poxml = {
-    version = "23.08.5";
-    src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/poxml-23.08.5.tar.xz";
-      sha256 = "1i371b4x4a1ciklxicpwghajzzg7qnvssqgzr6lqnfy9gi8p4p3s";
-      name = "poxml-23.08.5.tar.xz";
-    };
-  };
-  print-manager = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/print-manager-23.08.5.tar.xz";
-      sha256 = "0jssp0nczr928v1dz9fg5ycsr5s1f0x9yr60lpxa33mgmyrrkvgp";
-      name = "print-manager-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/poxml-24.08.3.tar.xz";
+      sha256 = "1xh6asbh69yr39v9mmhmacy841dxg37ij1q4krkl7akqgwprq2yq";
+      name = "poxml-24.08.3.tar.xz";
     };
   };
   qmlkonsole = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/qmlkonsole-23.08.5.tar.xz";
-      sha256 = "0fjw7781a5qzfbkamcvfz3dl1sf793phmjlcp8bdgj3ha4kk9ffl";
-      name = "qmlkonsole-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/qmlkonsole-24.08.3.tar.xz";
+      sha256 = "0al0vijfz2jzrzxgz391z8933zkxrshjrxmgis875ml5li0xvq5m";
+      name = "qmlkonsole-24.08.3.tar.xz";
     };
   };
   rocs = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/rocs-23.08.5.tar.xz";
-      sha256 = "1c9yrn42bs3r50nzdmib3v6z80kykd271paqbgj4isi2hamw3g7r";
-      name = "rocs-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/rocs-24.08.3.tar.xz";
+      sha256 = "1lf20cxp0pzi0k08d73jhma8ccpf6fxkr2ic82gg0p48jarvqr95";
+      name = "rocs-24.08.3.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/signon-kwallet-extension-23.08.5.tar.xz";
-      sha256 = "1z4vwmgh102jxbacf40sp9x1bjy2bvnamhi6lv387rpx7snwlmp5";
-      name = "signon-kwallet-extension-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/signon-kwallet-extension-24.08.3.tar.xz";
+      sha256 = "13pw1cdc2rbakjyrk3b3zk0w6l6pxnx7sw5bxzy562p81ml5z95i";
+      name = "signon-kwallet-extension-24.08.3.tar.xz";
     };
   };
   skanlite = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/skanlite-23.08.5.tar.xz";
-      sha256 = "1fhd10gr7pya08l98cylc4dkh0hisa0zgj32djkzb64pr16wlyk6";
-      name = "skanlite-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/skanlite-24.08.3.tar.xz";
+      sha256 = "1qy5ib15k7hkxgmi7w0ndgca8iyxr6w34mqnnkfkmrsga1x7awhf";
+      name = "skanlite-24.08.3.tar.xz";
     };
   };
   skanpage = {
-    version = "23.08.5";
+    version = "24.08.3";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/24.08.3/src/skanpage-24.08.3.tar.xz";
+      sha256 = "0ahg7xyjsw67m57w5s82wrszy092z1vb8bnvnj3rgydx1rmnlx17";
+      name = "skanpage-24.08.3.tar.xz";
+    };
+  };
+  skladnik = {
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/skanpage-23.08.5.tar.xz";
-      sha256 = "1fvj1ckh67sch4m0dfz8wficmsr12b8jk74q66skpi362h731qiq";
-      name = "skanpage-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/skladnik-24.08.3.tar.xz";
+      sha256 = "1vhf18c224dwz69b21ns5qm1h09lq8xzk7sy3ba174q07d48nzn9";
+      name = "skladnik-24.08.3.tar.xz";
     };
   };
   spectacle = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/spectacle-23.08.5.tar.xz";
-      sha256 = "0g3n3n42jp2vi1jv3d8j8rf9362axf9pfpsphbsag15jdppk1y2l";
-      name = "spectacle-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/spectacle-24.08.3.tar.xz";
+      sha256 = "1yvdlsdiz2wp2h7g200a6xdn7i5ziw8yg747mcy5ikbyl1ib8yj4";
+      name = "spectacle-24.08.3.tar.xz";
     };
   };
   step = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/step-23.08.5.tar.xz";
-      sha256 = "0lafzlnjaiqvkz4jcyc6nghiv182x5rlwrn5qrhhvmf5r4qlxnxm";
-      name = "step-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/step-24.08.3.tar.xz";
+      sha256 = "0j34f542h7br4jajz49k58w3bnpcc1qkbznd2pjnv1pb4zjjib0i";
+      name = "step-24.08.3.tar.xz";
     };
   };
   svgpart = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/svgpart-23.08.5.tar.xz";
-      sha256 = "1fbqfzn9nppvx51kvam08w9kcfz9y3l86bddvlmyj1j0v26kf6ll";
-      name = "svgpart-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/svgpart-24.08.3.tar.xz";
+      sha256 = "1pcic29w51r0qr3mg9yvlg4fnyh6blx43ip2pvxpgv701y8x0j8s";
+      name = "svgpart-24.08.3.tar.xz";
     };
   };
   sweeper = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/sweeper-23.08.5.tar.xz";
-      sha256 = "1mf1s8725pfbh4s6cl4nmi6dk0kl5l9ldjkwgb7dh15dli37gpss";
-      name = "sweeper-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/sweeper-24.08.3.tar.xz";
+      sha256 = "07q8vcx45ifkh2fzklhfy8r61dkxcpk18ndnx1akcswqp5zagsd5";
+      name = "sweeper-24.08.3.tar.xz";
     };
   };
   telly-skout = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/telly-skout-23.08.5.tar.xz";
-      sha256 = "1a196ychw81k1m5kql3nnzkzhz98cpn35d257sa8qah0hz3ad4bx";
-      name = "telly-skout-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/telly-skout-24.08.3.tar.xz";
+      sha256 = "0ak2bsr8phksq4cc3x095fjg7j9jc3wckdwa33zxswwbi7gp7ax0";
+      name = "telly-skout-24.08.3.tar.xz";
     };
   };
   tokodon = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/tokodon-23.08.5.tar.xz";
-      sha256 = "0r8jx2k5znv6pi3wnss0rng870ky3d1c8bd7lhd7fakihsjpm22b";
-      name = "tokodon-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/tokodon-24.08.3.tar.xz";
+      sha256 = "1f47v5011ybwr9cj86ak5w3qz2m7807956rz887r04cww38myl72";
+      name = "tokodon-24.08.3.tar.xz";
     };
   };
   umbrello = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/umbrello-23.08.5.tar.xz";
-      sha256 = "1067chdyxfb6h5ma628dia1fjrs8yz3204jn5iprfhasxqi44h2c";
-      name = "umbrello-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/umbrello-24.08.3.tar.xz";
+      sha256 = "0kww7x5ph0c24p1an9fc44bflxidqjip7zjdk08pzjgsrji8dmhn";
+      name = "umbrello-24.08.3.tar.xz";
     };
   };
   yakuake = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/yakuake-23.08.5.tar.xz";
-      sha256 = "097bl6rjs5pj7arypcmncwb8ji9jfd8gli0y65454b0aafa5hnac";
-      name = "yakuake-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/yakuake-24.08.3.tar.xz";
+      sha256 = "055rz7f5v85iphhqnla59fmz7qvhxjlighyilrn941dqvh5az1x4";
+      name = "yakuake-24.08.3.tar.xz";
     };
   };
   zanshin = {
-    version = "23.08.5";
+    version = "24.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/zanshin-23.08.5.tar.xz";
-      sha256 = "0vpmcmik362b6i232awd0f695w5q82bi4x2lq3x3plnh0wf5xyf0";
-      name = "zanshin-23.08.5.tar.xz";
+      url = "${mirror}/stable/release-service/24.08.3/src/zanshin-24.08.3.tar.xz";
+      sha256 = "1np6myy0s2anaq94qjd3jc668nc0y18fwjdsw7gzx65yq3i2zll3";
+      name = "zanshin-24.08.3.tar.xz";
     };
   };
 }
