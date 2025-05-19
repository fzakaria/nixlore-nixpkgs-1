From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] vimPlugins: update on 2025-05-19
Date: Mon, 19 May 2025 12:20:24 +0000
Message-ID: <408700.patch.736b46da985a@nixpkgs.nixlore.dev>
In-Reply-To: <408700@nixpkgs.nixlore.dev>
References: <408700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408700/commits/736b46da985ac5b5da9af29a709cb9e36e9f9c15
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 811 +++++++++++++-----
 .../editors/vim/plugins/vim-plugin-names      |  58 +-
 2 files changed, 624 insertions(+), 245 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 649130a0da6c..d08af71eb724 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -228,6 +228,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  LuaSnip = buildVimPlugin {
+    pname = "LuaSnip";
+    version = "2025-05-12";
+    src = fetchFromGitHub {
+      owner = "L3MON4D3";
+      repo = "LuaSnip";
+      rev = "c1851d5c519611dfc451b6582961b2602e0af89b";
+      sha256 = "0p9ai7ddrak5risvc4wq8465g4ij1z0cj7ms5n5l1x3vglbx8hmq";
+      fetchSubmodules = true;
+    };
+    meta.homepage = "https://github.com/L3MON4D3/LuaSnip/";
+    meta.hydraPlatforms = [ ];
+  };
+
   LuaSnip-snippets-nvim = buildVimPlugin {
     pname = "LuaSnip-snippets.nvim";
     version = "2022-03-17";
@@ -1546,12 +1560,12 @@ final: prev: {
 
   blink-cmp-npm-nvim = buildVimPlugin {
     pname = "blink-cmp-npm.nvim";
-    version = "2025-05-17";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "alexandre-abrioux";
       repo = "blink-cmp-npm.nvim";
-      rev = "8f4b121b48ce9a97ea513fb6e3a920beb2458a0b";
-      sha256 = "15rl1hh1s1cha8hbmvp2z9612v033x81j8mg0a7zialawksyyrdr";
+      rev = "f316507437aa893dbb7aa6709ac9cd68375b3670";
+      sha256 = "1i5y590n2g28dh6z6297ry6hg34gr62vyi2jjv68364kzx64qgbj";
     };
     meta.homepage = "https://github.com/alexandre-abrioux/blink-cmp-npm.nvim/";
     meta.hydraPlatforms = [ ];
@@ -2209,12 +2223,12 @@ final: prev: {
 
   cmp-cmdline = buildVimPlugin {
     pname = "cmp-cmdline";
-    version = "2024-03-22";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "hrsh7th";
       repo = "cmp-cmdline";
-      rev = "d250c63aa13ead745e3a40f61fdd3470efde3923";
-      sha256 = "1sh4ar3ky4qikh2brlwy9nmhy3208fs77ysbgvhccj0lx2krf6c8";
+      rev = "d126061b624e0af6c3a556428712dd4d4194ec6d";
+      sha256 = "0f47h8rm6s5awcmy640gx3xww580b011z6v6h65iqpgbbm3z0lf3";
     };
     meta.homepage = "https://github.com/hrsh7th/cmp-cmdline/";
     meta.hydraPlatforms = [ ];
@@ -2937,12 +2951,12 @@ final: prev: {
 
   codecompanion-nvim = buildVimPlugin {
     pname = "codecompanion.nvim";
-    version = "2025-05-16";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "olimorris";
       repo = "codecompanion.nvim";
-      rev = "d5a1ebbd3f4679123f685c1ccf740d3765af0325";
-      sha256 = "0y9wm68r1j0k6fx3l547b3mnci963khfb3jlkz09shdhcjskhcgr";
+      rev = "34d45b0790719e6c5b437d609cf583f87a4e2edb";
+      sha256 = "1cngwpq09rw6v8cdffm4x8ar1r1z0vdksbji4wdic06dinda6fwz";
     };
     meta.homepage = "https://github.com/olimorris/codecompanion.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3562,12 +3576,12 @@ final: prev: {
 
   cyberdream-nvim = buildVimPlugin {
     pname = "cyberdream.nvim";
-    version = "2025-05-03";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "scottmckendry";
       repo = "cyberdream.nvim";
-      rev = "8407e80415aebd6b052773d751dda7cd9cfc6835";
-      sha256 = "13a3lmf4gmnpfbc1z54x8lv5l5nxd5607zbn3nn2k5lvdd1vr0xm";
+      rev = "66da16e2aea751831b52221f912019345bc8f9b2";
+      sha256 = "0p6jq89k465difsqsal9w1hvlzrvs535fb839b4pcajkkbdnmwpk";
     };
     meta.homepage = "https://github.com/scottmckendry/cyberdream.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3705,12 +3719,12 @@ final: prev: {
 
   ddc-source-lsp = buildVimPlugin {
     pname = "ddc-source-lsp";
-    version = "2025-05-16";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "ddc-source-lsp";
-      rev = "ba81bccb11d4616af03dce9d3baf9f6de11f45c1";
-      sha256 = "0pwh2r5z3g7b06fafmd9zkyrbmj5ypy6wh56d74g6ljf8l44slzx";
+      rev = "3a8e9bbf8c5a4740c6cfcd8311dbce1e942f4db2";
+      sha256 = "1dbjccpbfn3giafhgaq09b167s6jnc0333ygkzfvypcpwisllw5s";
     };
     meta.homepage = "https://github.com/Shougo/ddc-source-lsp/";
     meta.hydraPlatforms = [ ];
@@ -3757,12 +3771,12 @@ final: prev: {
 
   debugprint-nvim = buildVimPlugin {
     pname = "debugprint.nvim";
-    version = "2025-04-29";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "andrewferrier";
       repo = "debugprint.nvim";
-      rev = "819e9da6ef5fcdbc17a694f0d61609370f791eb1";
-      sha256 = "15cqnxh5c9vr68gml1ww1g95n62igqsiallwl4sbhqbbz647qqig";
+      rev = "b144739bce3c70c12d4d133ccbf4100e97130bfd";
+      sha256 = "1m1389qzjcksbc4wvv97bdn68npgiqqp9a7s2g18crlc4z5xz9hx";
     };
     meta.homepage = "https://github.com/andrewferrier/debugprint.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4370,12 +4384,12 @@ final: prev: {
 
   dropbar-nvim = buildVimPlugin {
     pname = "dropbar.nvim";
-    version = "2025-05-17";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "Bekaboo";
       repo = "dropbar.nvim";
-      rev = "38ea1237b32f23e62aaefebf2b0edf771a28b1d5";
-      sha256 = "1sw44p72f2izayvy24r88wrhvp306ny6dqfl71gx5dawjp9bh3yq";
+      rev = "67d6cae8ed26605f69c7b1826a67196a56811219";
+      sha256 = "1sk932klni1rfqrfx4v0bgk4zaaapdkaxc47p64fl560zj8kb20j";
     };
     meta.homepage = "https://github.com/Bekaboo/dropbar.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4396,12 +4410,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "2025-05-17";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "06b0d5656d1b751986f8701f74ff5cdaf6fa6bf3";
-      sha256 = "07zwi6vh9y3qn6fqzp4jbm2lzfpzcl7fp82g178pfcahhii16v5h";
+      rev = "05161ebd80e792998102a77ea411f320ff632140";
+      sha256 = "1gjm6gwmxpr7c2i9xvrjp6xdgqk7hwnvv7dyvszydv7aks9mjj2z";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4786,6 +4800,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  fidget-nvim = buildVimPlugin {
+    pname = "fidget.nvim";
+    version = "2025-02-06";
+    src = fetchFromGitHub {
+      owner = "j-hui";
+      repo = "fidget.nvim";
+      rev = "d9ba6b7bfe29b3119a610892af67602641da778e";
+      sha256 = "070jadci8x6zgxnsqaldjah1gm1p78wscsb9wpn5wn8mjkyk2m80";
+    };
+    meta.homepage = "https://github.com/j-hui/fidget.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   file-line = buildVimPlugin {
     pname = "file-line";
     version = "2016-10-21";
@@ -4867,12 +4894,12 @@ final: prev: {
 
   fleet-theme-nvim = buildVimPlugin {
     pname = "fleet-theme-nvim";
-    version = "2024-01-08";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "felipeagc";
       repo = "fleet-theme-nvim";
-      rev = "df10a0e0021d3267eb7c7104107988e4fb977b32";
-      sha256 = "0205qig2va639saih817wkan4pmksakdxc3a8k5rr36gwsgyf4gd";
+      rev = "45c300c31485def326db00d9c857760d50e5c728";
+      sha256 = "0r629yrag2c7g3qqqsq2r4fzsn9h43xplvjaq94bxi722z6j6l5y";
     };
     meta.homepage = "https://github.com/felipeagc/fleet-theme-nvim/";
     meta.hydraPlatforms = [ ];
@@ -5373,6 +5400,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  gitsigns-nvim = buildVimPlugin {
+    pname = "gitsigns.nvim";
+    version = "2025-05-16";
+    src = fetchFromGitHub {
+      owner = "lewis6991";
+      repo = "gitsigns.nvim";
+      rev = "39e0d1cd44eafed5f30c372e377ab1cb1781ec9f";
+      sha256 = "1s6lnizqpkjplis6jlcpw46gx1nwcs3j822zypwpv1gh91hxrsq4";
+    };
+    meta.homepage = "https://github.com/lewis6991/gitsigns.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   gitv = buildVimPlugin {
     pname = "gitv";
     version = "2019-08-22";
@@ -5427,12 +5467,12 @@ final: prev: {
 
   go-nvim = buildVimPlugin {
     pname = "go.nvim";
-    version = "2025-05-16";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "ray-x";
       repo = "go.nvim";
-      rev = "844b66b397edcbac8f941129eb4a57472a582a52";
-      sha256 = "170j8123ap85pm28x1mkcv1208zqwzzqnlzd58a6fglkyr0rg2fy";
+      rev = "aa752f5d8f6cd9357620ae284cf3b3784986a102";
+      sha256 = "129ml4d0cga93bd9f985851pl4xxh2raxhirmms59h18q1mgifzv";
     };
     meta.homepage = "https://github.com/ray-x/go.nvim/";
     meta.hydraPlatforms = [ ];
@@ -5555,6 +5595,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  grug-far-nvim = buildVimPlugin {
+    pname = "grug-far.nvim";
+    version = "2025-05-16";
+    src = fetchFromGitHub {
+      owner = "MagicDuck";
+      repo = "grug-far.nvim";
+      rev = "7df08fff7da6ee08006fe8eaccc3407b89da368b";
+      sha256 = "11sgkn96yn1a7phn8n9a9bvlanmiafva654j5wwhy97wmdj752v6";
+    };
+    meta.homepage = "https://github.com/MagicDuck/grug-far.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   gruvbox = buildVimPlugin {
     pname = "gruvbox";
     version = "2025-04-20";
@@ -5583,12 +5636,12 @@ final: prev: {
 
   gruvbox-community = buildVimPlugin {
     pname = "gruvbox-community";
-    version = "2025-04-21";
+    version = "2025-05-10";
     src = fetchFromGitHub {
       owner = "gruvbox-community";
       repo = "gruvbox";
-      rev = "c2e10b3eff61ae96a27d741150e5fbcb2dd9c5b0";
-      sha256 = "1gg1acf6q6rgz0jksk1klxn84ka6qz6kgr3g1ibvfzv604q994g4";
+      rev = "180ad85971343df68be3422a5630fa84e45a9ab2";
+      sha256 = "06g30fnyiv6b86izm1lqngjp8cy939bq0rfg32yrinbq6p4lvpcr";
     };
     meta.homepage = "https://github.com/gruvbox-community/gruvbox/";
     meta.hydraPlatforms = [ ];
@@ -5740,12 +5793,12 @@ final: prev: {
 
   hardtime-nvim = buildVimPlugin {
     pname = "hardtime.nvim";
-    version = "2025-04-07";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "m4xshen";
       repo = "hardtime.nvim";
-      rev = "9aaec65de041bddfc4c0af66919030d2950bcea8";
-      sha256 = "1rmcl200a4m3ip3xjzhh7ghhh2961xj2mw7yf0w44jpvs98gqb18";
+      rev = "882e62292ac9fc0ab764253a16d9387ed995ad94";
+      sha256 = "0sdqd7h6pdjh58xa5nywq4gl7j1v8n3dja13ppkvyy4c6pc07hmd";
     };
     meta.homepage = "https://github.com/m4xshen/hardtime.nvim/";
     meta.hydraPlatforms = [ ];
@@ -5936,12 +5989,12 @@ final: prev: {
 
   hlchunk-nvim = buildVimPlugin {
     pname = "hlchunk.nvim";
-    version = "2025-04-05";
+    version = "2025-05-06";
     src = fetchFromGitHub {
       owner = "shellRaining";
       repo = "hlchunk.nvim";
-      rev = "19bf4090ab8619fffe07b73a4f92348324f35c98";
-      sha256 = "0yk33knczksfxx4mq4wncm4r7zvpcyz9hwx94xgwwkdv1lcwd1kp";
+      rev = "474ec5d0f220158afa83aaefab32402e710d3032";
+      sha256 = "1av6w1y8z9af6aa2mzygdkmz9djv9zx2nn5mij6z38bg8g0qqxfd";
     };
     meta.homepage = "https://github.com/shellRaining/hlchunk.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6079,12 +6132,12 @@ final: prev: {
 
   hurl-nvim = buildVimPlugin {
     pname = "hurl.nvim";
-    version = "2025-04-06";
+    version = "2025-05-06";
     src = fetchFromGitHub {
       owner = "jellydn";
       repo = "hurl.nvim";
-      rev = "2c3f2151c39d9752ccf802db6d1104bdb1a5565d";
-      sha256 = "1cvaw665gwwrqs03gbhikya2nw3phw52xzdicil3hmzknkmgq4b1";
+      rev = "b211cceb591b04b1bcaa3d7f81e3ef65207221ba";
+      sha256 = "0gb7cnfbhyw5nvqfqf1n2k5fp94ix04prqix4j7961yq3pp4yx6j";
     };
     meta.homepage = "https://github.com/jellydn/hurl.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6168,6 +6221,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  image-nvim = buildVimPlugin {
+    pname = "image.nvim";
+    version = "2025-04-23";
+    src = fetchFromGitHub {
+      owner = "3rd";
+      repo = "image.nvim";
+      rev = "4c51d6202628b3b51e368152c053c3fb5c5f76f2";
+      sha256 = "16s1wsy9k72qiqzvwij67j2jzwgi6ggl6lhx9p6lfw8dpps3ayxg";
+    };
+    meta.homepage = "https://github.com/3rd/image.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   img-clip-nvim = buildVimPlugin {
     pname = "img-clip.nvim";
     version = "2025-04-01";
@@ -6496,12 +6562,12 @@ final: prev: {
 
   jinja-vim = buildVimPlugin {
     pname = "jinja.vim";
-    version = "2025-04-19";
+    version = "2025-05-11";
     src = fetchFromGitHub {
       owner = "HiPhish";
       repo = "jinja.vim";
-      rev = "f29c4abc60dae17b2931621748d14d2759e00a6c";
-      sha256 = "1f341lg551v72jc0m0c2rbp7nyni0rnfhr66ckggfwnqlskz4xaw";
+      rev = "966cc763f35472ea1033743766688621d93a39af";
+      sha256 = "1j37m6bka2y7qisb9g2r404kkxw222134r9aanxp50xlayzn02j9";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/HiPhish/jinja.vim/";
@@ -6589,12 +6655,12 @@ final: prev: {
 
   kanagawa-nvim = buildVimPlugin {
     pname = "kanagawa.nvim";
-    version = "2025-03-30";
+    version = "2025-05-11";
     src = fetchFromGitHub {
       owner = "rebelot";
       repo = "kanagawa.nvim";
-      rev = "cc3b68b08e6a0cb6e6bf9944932940091e49bb83";
-      sha256 = "0mi15a4cxbrqzwb9xl47scar8ald5xm108r35jxcdrmahinw62rz";
+      rev = "4de88d695634a8776c687af8e7436cfa074aa0c0";
+      sha256 = "190dbnd8p74v22symashvlh9j6wd81yva8bi99zbwcmy1n7iy8ja";
     };
     meta.homepage = "https://github.com/rebelot/kanagawa.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6602,12 +6668,12 @@ final: prev: {
 
   kanagawa-paper-nvim = buildVimPlugin {
     pname = "kanagawa-paper.nvim";
-    version = "2025-05-14";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "thesimonho";
       repo = "kanagawa-paper.nvim";
-      rev = "a038398036be89002094a40dea656537be64db55";
-      sha256 = "00rrh3s0gh71jhbac244y52r0h0h9clk45cw96xfq6zsm877qpzh";
+      rev = "aaab12544a340338f62e1633739de392dcb8d782";
+      sha256 = "1vhmqvkl4n95mfj7h1pkkmkcmdvz18ldndhafc4vj4rn2x5713g5";
     };
     meta.homepage = "https://github.com/thesimonho/kanagawa-paper.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6706,11 +6772,11 @@ final: prev: {
 
   kulala-nvim = buildVimPlugin {
     pname = "kulala.nvim";
-    version = "2025-05-17";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "mistweaverco";
       repo = "kulala.nvim";
-      rev = "1c8ff4232ed5a255b004796d18f1c3fd414af328";
+      rev = "da056f3750fd63eb83baab70fd0d6e73a00e388d";
       sha256 = "1f7lac288075wld8c12502nm91nz5v7mb71yvpz5snnab65bipvq";
       fetchSubmodules = true;
     };
@@ -6837,12 +6903,12 @@ final: prev: {
 
   lean-nvim = buildVimPlugin {
     pname = "lean.nvim";
-    version = "2025-05-01";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "Julian";
       repo = "lean.nvim";
-      rev = "fe1f9ec1e38f87294e31443f50aef26e585eff7f";
-      sha256 = "1mz02939kfgbl518i0svkbrggzhkil6jsyiw17lmdlj3c9drizcx";
+      rev = "37bd364ec40d5980ca76c652e9340fdb019ddc87";
+      sha256 = "1axg1yli5mv4wwzckh33s6n8h1ya3gwffhlfca2vax9hlnq5nnr0";
     };
     meta.homepage = "https://github.com/Julian/lean.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7214,12 +7280,12 @@ final: prev: {
 
   llama-vim = buildVimPlugin {
     pname = "llama.vim";
-    version = "2025-03-14";
+    version = "2025-05-11";
     src = fetchFromGitHub {
       owner = "ggml-org";
       repo = "llama.vim";
-      rev = "dafa50acc4df4fe8b173c7cbfa3c5901fb7e0dec";
-      sha256 = "04ksf82sfd8dnbwkk4mqzgg1xwc294im9i9isym4ziw0yman64hj";
+      rev = "a3dfb42ce035e20052f25f4c8a180e83ab8c9b89";
+      sha256 = "1pbr1b06y75hmxzbamf3ca70shk7i29szj92rq3fyb9im0ylpn2k";
     };
     meta.homepage = "https://github.com/ggml-org/llama.vim/";
     meta.hydraPlatforms = [ ];
@@ -7290,6 +7356,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  lsp-progress-nvim = buildVimPlugin {
+    pname = "lsp-progress.nvim";
+    version = "2024-12-16";
+    src = fetchFromGitHub {
+      owner = "linrongbin16";
+      repo = "lsp-progress.nvim";
+      rev = "f3df1df8f5ea33d082db047b5d2d2b83cc01cd8a";
+      sha256 = "1czb73d9k6p4vlm22y05667hzhl8c2vgjxpyl79mi5pj9j4lvc2q";
+    };
+    meta.homepage = "https://github.com/linrongbin16/lsp-progress.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   lsp-rooter-nvim = buildVimPlugin {
     pname = "lsp-rooter.nvim";
     version = "2021-08-13";
@@ -7446,6 +7525,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  lualine-nvim = buildVimPlugin {
+    pname = "lualine.nvim";
+    version = "2025-04-22";
+    src = fetchFromGitHub {
+      owner = "nvim-lualine";
+      repo = "lualine.nvim";
+      rev = "15884cee63a8c205334ab13ab1c891cd4d27101a";
+      sha256 = "0c251ywx5gsqwafgn2pb7qrv43cimrxp4wwqhlxccizf3l6l9wy1";
+    };
+    meta.homepage = "https://github.com/nvim-lualine/lualine.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   luasnip-latex-snippets-nvim = buildVimPlugin {
     pname = "luasnip-latex-snippets.nvim";
     version = "2025-04-22";
@@ -7485,6 +7577,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  lush-nvim = buildVimPlugin {
+    pname = "lush.nvim";
+    version = "2024-08-16";
+    src = fetchFromGitHub {
+      owner = "rktjmp";
+      repo = "lush.nvim";
+      rev = "45a79ec4acb5af783a6a29673a999ce37f00497e";
+      sha256 = "0ac93sdhsi41hpwpshffpkvj5c3kklflsy0pln77743x69g05rcr";
+    };
+    meta.homepage = "https://github.com/rktjmp/lush.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   lushtags = buildVimPlugin {
     pname = "lushtags";
     version = "2017-04-19";
@@ -7511,6 +7616,58 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  lz-n = buildVimPlugin {
+    pname = "lz.n";
+    version = "2025-05-18";
+    src = fetchFromGitHub {
+      owner = "nvim-neorocks";
+      repo = "lz.n";
+      rev = "73db788f11ef798b848f82d147a7c8fb8cea25f3";
+      sha256 = "0g1ibjfq9ywlmlk0kxiddv9966n86j9mi40n6zfwzdn8ml65s3ii";
+    };
+    meta.homepage = "https://github.com/nvim-neorocks/lz.n/";
+    meta.hydraPlatforms = [ ];
+  };
+
+  lze = buildVimPlugin {
+    pname = "lze";
+    version = "2025-05-11";
+    src = fetchFromGitHub {
+      owner = "BirdeeHub";
+      repo = "lze";
+      rev = "c8f3fb64a2a52a271f3fee4418c66997a959b761";
+      sha256 = "1q5gbynz8h6xjicjmjp47mzinm3amqvmg2zinl6bsbbap6pg8r0l";
+    };
+    meta.homepage = "https://github.com/BirdeeHub/lze/";
+    meta.hydraPlatforms = [ ];
+  };
+
+  lzextras = buildVimPlugin {
+    pname = "lzextras";
+    version = "2025-05-11";
+    src = fetchFromGitHub {
+      owner = "BirdeeHub";
+      repo = "lzextras";
+      rev = "26c6555089f0cfbeb1c51eed6fcf83c04bbd90fa";
+      sha256 = "0ipqi17lf5sr4dxz3jcmgjjxl8xv5v60bagkznjhs3kg9w9ca7pv";
+    };
+    meta.homepage = "https://github.com/BirdeeHub/lzextras/";
+    meta.hydraPlatforms = [ ];
+  };
+
+  lzn-auto-require = buildVimPlugin {
+    pname = "lzn-auto-require";
+    version = "2024-11-07";
+    src = fetchFromGitHub {
+      owner = "horriblename";
+      repo = "lzn-auto-require";
+      rev = "ef746afb55467984ef3200d9709c8059ee0257d0";
+      sha256 = "1mgka1mmvpd2gfya898qdbbwrp5rpqds8manjs1s7g5x63xp6b98";
+    };
+    meta.homepage = "https://github.com/horriblename/lzn-auto-require/";
+    meta.hydraPlatforms = [ ];
+  };
+
   magma-nvim = buildVimPlugin {
     pname = "magma-nvim";
     version = "2023-07-08";
@@ -7578,12 +7735,12 @@ final: prev: {
 
   marks-nvim = buildVimPlugin {
     pname = "marks.nvim";
-    version = "2024-09-02";
+    version = "2025-05-13";
     src = fetchFromGitHub {
       owner = "chentoast";
       repo = "marks.nvim";
-      rev = "bb25ae3f65f504379e3d08c8a02560b76eaf91e8";
-      sha256 = "0hf2w5js47sa67f23pkcgkgz4m1x96fwh460zs95sqk1yn9a2zfm";
+      rev = "f353e8c08c50f39e99a9ed474172df7eddd89b72";
+      sha256 = "1dxbqla5mjp8r1bar49zk0bsbr0lwfy5nbs4cgm69y3197crp3c6";
     };
     meta.homepage = "https://github.com/chentoast/marks.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7591,12 +7748,12 @@ final: prev: {
 
   markview-nvim = buildVimPlugin {
     pname = "markview.nvim";
-    version = "2025-04-26";
+    version = "2025-05-17";
     src = fetchFromGitHub {
       owner = "OXY2DEV";
       repo = "markview.nvim";
-      rev = "6bbbbf5790cdea622b53fe94b49b9801037e2db9";
-      sha256 = "0wfd0xz8jjcd7i1dpxgs0fnzd3ajmdg75ywah6s6lnr2s2fvs2as";
+      rev = "23f8bda5a172287c3423a3ffe7640efefa52a48b";
+      sha256 = "1hl0z15qg39qgav4cpdrdy34i5qhsw750a5fnsi0wk5p1pfscqqi";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/OXY2DEV/markview.nvim/";
@@ -7605,12 +7762,12 @@ final: prev: {
 
   mason-lspconfig-nvim = buildVimPlugin {
     pname = "mason-lspconfig.nvim";
-    version = "2025-05-06";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "mason-org";
       repo = "mason-lspconfig.nvim";
-      rev = "d39a75bbce4b8aad5d627191ea915179c77c100f";
-      sha256 = "1dbcr8yma5zy8fa8r10xffsv98kcnmnphiyhr63f07l97z3nw40v";
+      rev = "2cb844268288ccc06b8d0f368ef3c2b195e8278c";
+      sha256 = "0fxdyjvm0875in08lsalk18xnardqv9681r18l2hfm68yjfi01jn";
     };
     meta.homepage = "https://github.com/mason-org/mason-lspconfig.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7631,12 +7788,12 @@ final: prev: {
 
   mason-nvim = buildVimPlugin {
     pname = "mason.nvim";
-    version = "2025-05-15";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "mason-org";
       repo = "mason.nvim";
-      rev = "888d6ee499d8089a3a4be4309d239d6be1c1e6c0";
-      sha256 = "0kbjs5ri56fsl0jybvmycrnr71997bpa8sxxa33knwpg9h230n8h";
+      rev = "1aceba8bc158b5aaf90649077cad06744bc23ac4";
+      sha256 = "0k0vlns6njj5nk9jsj8zal9pwphdp8m02lxbf1kilxwh89dkgakp";
     };
     meta.homepage = "https://github.com/mason-org/mason.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7657,12 +7814,12 @@ final: prev: {
 
   mason-tool-installer-nvim = buildVimPlugin {
     pname = "mason-tool-installer.nvim";
-    version = "2025-05-07";
+    version = "2025-05-13";
     src = fetchFromGitHub {
       owner = "WhoIsSethDaniel";
       repo = "mason-tool-installer.nvim";
-      rev = "aafae207d5a2a28c59c9d478d8581c2739135d09";
-      sha256 = "1s06hp5x8g8n62gfrg9x4zayqwzz438mc6y3l1h5k6dyhf2m96qg";
+      rev = "75d60a8f928decd8b38897f80849768b7c540a5b";
+      sha256 = "1l0qgr99gsjrgab997n6l76252420hl0yy51dgkw092lpqkx1xki";
     };
     meta.homepage = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7785,6 +7942,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  middleclass = buildVimPlugin {
+    pname = "middleclass";
+    version = "2022-01-20";
+    src = fetchFromGitHub {
+      owner = "kikito";
+      repo = "middleclass";
+      rev = "aa8f88b31715d7a58cc52d4bc6721d55e6c84f92";
+      sha256 = "0hzlr6zigxfjyi2wrq0znkx6bgc0ipm3sbbnfkfhx38lra2b7hs4";
+    };
+    meta.homepage = "https://github.com/kikito/middleclass/";
+    meta.hydraPlatforms = [ ];
+  };
+
   midnight-nvim = buildVimPlugin {
     pname = "midnight.nvim";
     version = "2024-11-01";
@@ -7878,12 +8048,12 @@ final: prev: {
 
   mini-bracketed = buildVimPlugin {
     pname = "mini.bracketed";
-    version = "2025-04-01";
+    version = "2025-05-08";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.bracketed";
-      rev = "cd77e1e498a561a0f11b41a650caa1ba3a6a3fcc";
-      sha256 = "1490iv3j7ks3c04x48xqysq62kya9ygxca84avhah4pg43h1pws9";
+      rev = "079b8375e40ebf3f8af319ad835263ff390c3965";
+      sha256 = "1d7kz48400bjdlkrlfparmi4w44mq08gp5bvz9vggc7hmm0baa4n";
     };
     meta.homepage = "https://github.com/echasnovski/mini.bracketed/";
     meta.hydraPlatforms = [ ];
@@ -8151,12 +8321,12 @@ final: prev: {
 
   mini-misc = buildVimPlugin {
     pname = "mini.misc";
-    version = "2025-04-26";
+    version = "2025-05-05";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.misc";
-      rev = "f7252c5b8ff27d0856b91a410efe8e528370d919";
-      sha256 = "02jrwcmbi74512240p8grlc9awivyihl6s71d60s46nslgqlnsqf";
+      rev = "d92235cfb7b1bce2dfc21d06ee1a1a3d7e04b969";
+      sha256 = "0cbq6kw58jiiy7f3fraxkskr1vpwmdnpv38pbywwfr8w1f6rf2fi";
     };
     meta.homepage = "https://github.com/echasnovski/mini.misc/";
     meta.hydraPlatforms = [ ];
@@ -8331,6 +8501,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  mini-test = buildVimPlugin {
+    pname = "mini.test";
+    version = "2025-04-01";
+    src = fetchFromGitHub {
+      owner = "echasnovski";
+      repo = "mini.test";
+      rev = "4c70379d07ea44f697d96c7a6f04c79f17b34bb3";
+      sha256 = "0si92d4jc7lmzj2mppz0vcmgqgsbgy64fl4bj8jwdl7z78bhpjwk";
+    };
+    meta.homepage = "https://github.com/echasnovski/mini.test/";
+    meta.hydraPlatforms = [ ];
+  };
+
   mini-trailspace = buildVimPlugin {
     pname = "mini.trailspace";
     version = "2025-04-01";
@@ -8372,12 +8555,12 @@ final: prev: {
 
   minuet-ai-nvim = buildVimPlugin {
     pname = "minuet-ai.nvim";
-    version = "2025-05-01";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "milanglacier";
       repo = "minuet-ai.nvim";
-      rev = "ab9cbe8acc1b8a04d57010015619c8e3039e298c";
-      sha256 = "0qr864sc1qr0g7kj05syvw48bsk1w4rmdl63vyzd57prq0hs29mv";
+      rev = "07b9fb14b02cae4762212eddfff6254a80f036c1";
+      sha256 = "0n95k3nhgyrjg11xw0vanl02kzyl4pf0njq0dwiffkbcn06bviz3";
     };
     meta.homepage = "https://github.com/milanglacier/minuet-ai.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8463,12 +8646,12 @@ final: prev: {
 
   molten-nvim = buildVimPlugin {
     pname = "molten-nvim";
-    version = "2025-04-25";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "benlubas";
       repo = "molten-nvim";
-      rev = "ffa2c3b211a3a975919ce3a0b450f4579cde40a6";
-      sha256 = "0s6i9c478mng2zb4b70n2dri1pnkv3z4wkrlr90yn9fn3wcykr46";
+      rev = "e18ac7395d19a39a8180d7a383a07084940e9090";
+      sha256 = "1jbb11h0g45ybb0hpibhs86vk6ldc4kd203yhlji61xhrir8cnd2";
     };
     meta.homepage = "https://github.com/benlubas/molten-nvim/";
     meta.hydraPlatforms = [ ];
@@ -8827,12 +9010,12 @@ final: prev: {
 
   neo-tree-nvim = buildVimPlugin {
     pname = "neo-tree.nvim";
-    version = "2025-04-27";
+    version = "2025-05-10";
     src = fetchFromGitHub {
       owner = "nvim-neo-tree";
       repo = "neo-tree.nvim";
-      rev = "71bfdeddc90225e281ce34c378dc1b5914f5018d";
-      sha256 = "0cm4y2idpmf7i6daa4wl5b6n5ldzqr3pqmh29rc645c1xk2y0b80";
+      rev = "56f383aa157f1ff20a59154907cc5f9fe26e4db9";
+      sha256 = "1dj7zyk68dksibp68sn95y1fcj5kvfhxkgr1gwxlqfndp3nswn4b";
     };
     meta.homepage = "https://github.com/nvim-neo-tree/neo-tree.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8853,12 +9036,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "2025-05-09";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "e15a3f4e9a748b50c1a02711bd43b057bdee1a13";
-      sha256 = "1252s9qp8wwn863vrzkzby6bygzbv953ir97cyvl1jyjz2q15b8r";
+      rev = "3a9a85de3f316bc4bf3d487c900911c7669ddfcc";
+      sha256 = "04h805dqq6y1nyr0rh2v5qrwgxarxgm99hxfv4ihc2i4k6z05i1y";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8918,12 +9101,12 @@ final: prev: {
 
   neogen = buildVimPlugin {
     pname = "neogen";
-    version = "2025-02-20";
+    version = "2025-05-03";
     src = fetchFromGitHub {
       owner = "danymat";
       repo = "neogen";
-      rev = "05d754004da8c89115b291f2a23ca530a8cac8fd";
-      sha256 = "0r7sd6hav0aqvg7ajz7nni0mmzasdda4ks56rw38wi0m7df19dkr";
+      rev = "d7f9461727751fb07f82011051338a9aba07581d";
+      sha256 = "04fyip1px2x8i5ibvh8qh7cw52dymj57qlfdr92qkqyfj9hpqxdr";
     };
     meta.homepage = "https://github.com/danymat/neogen/";
     meta.hydraPlatforms = [ ];
@@ -9033,6 +9216,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  neorg = buildVimPlugin {
+    pname = "neorg";
+    version = "2025-04-30";
+    src = fetchFromGitHub {
+      owner = "nvim-neorg";
+      repo = "neorg";
+      rev = "8fdd9b2986acfb4ce310bebfc338111793862f00";
+      sha256 = "0xv3aasbhambywp6idhz44nlsh3hlarw3j7wwx7wn1whm6xbwvf6";
+    };
+    meta.homepage = "https://github.com/nvim-neorg/neorg/";
+    meta.hydraPlatforms = [ ];
+  };
+
   neorg-telescope = buildVimPlugin {
     pname = "neorg-telescope";
     version = "2025-04-17";
@@ -9098,6 +9294,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  neotest = buildVimPlugin {
+    pname = "neotest";
+    version = "2025-05-12";
+    src = fetchFromGitHub {
+      owner = "nvim-neotest";
+      repo = "neotest";
+      rev = "862afb2a2219d9ca565f67416fb7003cc0f22c4f";
+      sha256 = "1mpfqpkb15ynq10zplia8c4zz49wi301ix70b5q7z02af9jc9p17";
+    };
+    meta.homepage = "https://github.com/nvim-neotest/neotest/";
+    meta.hydraPlatforms = [ ];
+  };
+
   neotest-bash = buildVimPlugin {
     pname = "neotest-bash";
     version = "2024-05-06";
@@ -9233,12 +9442,12 @@ final: prev: {
 
   neotest-haskell = buildVimPlugin {
     pname = "neotest-haskell";
-    version = "2025-04-27";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "MrcJkb";
       repo = "neotest-haskell";
-      rev = "83a8917ab31ab6ff2886d7b42645099c4a4e7396";
-      sha256 = "1n42v20mnwhdbxc249lixplsn23q8j4lgnm16yqxhx45m47qassa";
+      rev = "aba0a1db8c2e6bcd0a4be54c852626c6c78391ec";
+      sha256 = "13j2j45swvaapr7dddk1xs273xg8m7i4z73bsw57w6079ck8dyyd";
     };
     meta.homepage = "https://github.com/MrcJkb/neotest-haskell/";
     meta.hydraPlatforms = [ ];
@@ -9610,12 +9819,12 @@ final: prev: {
 
   nfnl = buildVimPlugin {
     pname = "nfnl";
-    version = "2025-04-26";
+    version = "2025-05-16";
     src = fetchFromGitHub {
       owner = "Olical";
       repo = "nfnl";
-      rev = "6bcfdc4ab9f23c381590d78fa55ee79abebbe9c5";
-      sha256 = "1c1gai38cmdiv6yvl55prw0x34h0zq7mys8icx9xy2rpa80sy3ds";
+      rev = "d5658a4fc809d0b8fbd19ac70bbf6941548efef5";
+      sha256 = "138b63ndm27v0rnx8rf9hypc33v9aif7rqh4cgciyh4l7228654m";
     };
     meta.homepage = "https://github.com/Olical/nfnl/";
     meta.hydraPlatforms = [ ];
@@ -9714,12 +9923,12 @@ final: prev: {
 
   nlsp-settings-nvim = buildVimPlugin {
     pname = "nlsp-settings.nvim";
-    version = "2025-04-29";
+    version = "2025-05-17";
     src = fetchFromGitHub {
       owner = "tamago324";
       repo = "nlsp-settings.nvim";
-      rev = "d81598e18bfc14faa4ef9671854d3862dd005447";
-      sha256 = "1l740vwz0q3vqlvqxm3ibjk6cc3dzsn86lyj87ggr09nyz0qx5fq";
+      rev = "ddb223ca13fba81300be8d4432ed12ff2ab55758";
+      sha256 = "0pfzf1hq4cr12x1w519f0mh8ij5jckv9d68dkv94dc606w25dwah";
     };
     meta.homepage = "https://github.com/tamago324/nlsp-settings.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9868,6 +10077,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  nui-nvim = buildVimPlugin {
+    pname = "nui.nvim";
+    version = "2025-05-03";
+    src = fetchFromGitHub {
+      owner = "MunifTanjim";
+      repo = "nui.nvim";
+      rev = "f535005e6ad1016383f24e39559833759453564e";
+      sha256 = "1px6zqkj1plsydav6zpw8in92bqz4byv4mh4cd570wksynfkv5s8";
+    };
+    meta.homepage = "https://github.com/MunifTanjim/nui.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   null-ls-nvim = buildVimPlugin {
     pname = "null-ls.nvim";
     version = "2023-08-12";
@@ -9896,12 +10118,12 @@ final: prev: {
 
   nvchad = buildVimPlugin {
     pname = "nvchad";
-    version = "2025-04-24";
+    version = "2025-05-07";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "nvchad";
-      rev = "d5ea76925fd5750e5e1ea265d371197a6a393399";
-      sha256 = "0d01bd6920xlq75n7w9xphvfczbpj9z89dnf79b2f937i6f6r0ah";
+      rev = "d4e5b8a10f01c06e18d2a8bb66761a3596562a67";
+      sha256 = "1nhqp61msi1p472d885w4lrj6al3363iydyvdi02h3n0fb95ghx7";
     };
     meta.homepage = "https://github.com/nvchad/nvchad/";
     meta.hydraPlatforms = [ ];
@@ -9909,12 +10131,12 @@ final: prev: {
 
   nvchad-ui = buildVimPlugin {
     pname = "nvchad-ui";
-    version = "2025-04-24";
+    version = "2025-05-11";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "ui";
-      rev = "4466c87073c811c22b14215ba8a0cfc7d1b8b688";
-      sha256 = "0pga1dcc2md4jd8p7hy5cd2b260vkljykzaj0bxsgi8i4hf99l3w";
+      rev = "9a60cd12635c7235200d810bf94019c0c931a656";
+      sha256 = "0i6kcvn77b1nlkhfmwixx98pii79ali99saris67jk2190dly70y";
     };
     meta.homepage = "https://github.com/nvchad/ui/";
     meta.hydraPlatforms = [ ];
@@ -10037,6 +10259,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  nvim-cmp = buildVimPlugin {
+    pname = "nvim-cmp";
+    version = "2025-04-13";
+    src = fetchFromGitHub {
+      owner = "hrsh7th";
+      repo = "nvim-cmp";
+      rev = "b5311ab3ed9c846b585c0c15b7559be131ec4be9";
+      sha256 = "07674djcyac9wlj08y9p5gsmdpsm8zxjfgk3fwyvvx8j7qyzx74p";
+    };
+    meta.homepage = "https://github.com/hrsh7th/nvim-cmp/";
+    meta.hydraPlatforms = [ ];
+  };
+
   nvim-code-action-menu = buildVimPlugin {
     pname = "nvim-code-action-menu";
     version = "2023-12-11";
@@ -10182,12 +10417,12 @@ final: prev: {
 
   nvim-dap-lldb = buildVimPlugin {
     pname = "nvim-dap-lldb";
-    version = "2024-06-09";
+    version = "2025-05-09";
     src = fetchFromGitHub {
       owner = "julianolf";
       repo = "nvim-dap-lldb";
-      rev = "81273514fdb5107b79090364b57a3ff5570bea21";
-      sha256 = "18ds6kkrip0m2zanmzfqcr31qnw1whara1mvsnmx30z6iwgdp92w";
+      rev = "9c795072554b3dbf738d0c9cb29d28d7f820b2b4";
+      sha256 = "0j3qbsgwmby1ymxj787p1agamdmh52kcxl24nrgvjcmsdbzp1pqv";
     };
     meta.homepage = "https://github.com/julianolf/nvim-dap-lldb/";
     meta.hydraPlatforms = [ ];
@@ -10247,12 +10482,12 @@ final: prev: {
 
   nvim-dap-view = buildVimPlugin {
     pname = "nvim-dap-view";
-    version = "2025-05-01";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "igorlfs";
       repo = "nvim-dap-view";
-      rev = "2d68f421fbcf495a5127486bdd5322adf11efe68";
-      sha256 = "0bbrzzvzqjz2cgiiypmhgkwxazsrfnnbicwiklhx9b7xdk8kqxkd";
+      rev = "f2527f4d493293935cde3072a996fbc09f9f2fda";
+      sha256 = "06ry4z3r4y73h74q48zl9pa93nwxh59ib2n18shdymn7lir4hpm9";
     };
     meta.homepage = "https://github.com/igorlfs/nvim-dap-view/";
     meta.hydraPlatforms = [ ];
@@ -10364,12 +10599,12 @@ final: prev: {
 
   nvim-genghis = buildVimPlugin {
     pname = "nvim-genghis";
-    version = "2025-05-03";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-genghis";
-      rev = "53dc967f24e08f4a4defc35bebfd8a3fdf9e340f";
-      sha256 = "0d5fccd5biikg0m6qpijyfwamdbs5ls4zsii8xlyaqb1h4vb8rka";
+      rev = "56604696c4b08fb0b2bebd629a386e156c43b7cb";
+      sha256 = "1yajc23h63mywlna1lk116yfpm5gq2mr81b0il1swk07yg5zg9g6";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-genghis/";
     meta.hydraPlatforms = [ ];
@@ -10468,11 +10703,11 @@ final: prev: {
 
   nvim-java = buildVimPlugin {
     pname = "nvim-java";
-    version = "2025-02-17";
+    version = "2025-05-17";
     src = fetchFromGitHub {
       owner = "nvim-java";
       repo = "nvim-java";
-      rev = "e552f06d86752edd77aedf50b9b49e59f6de1b65";
+      rev = "f92cadf7bdd01f5cfe383c8e725a283ffcc3685d";
       sha256 = "0wdr9iwi9vvm6kbcgx10rnw5qr9c01m31xihzm88x7lk9m930z7c";
     };
     meta.homepage = "https://github.com/nvim-java/nvim-java/";
@@ -10598,12 +10833,12 @@ final: prev: {
 
   nvim-lilypond-suite = buildVimPlugin {
     pname = "nvim-lilypond-suite";
-    version = "2025-04-10";
+    version = "2025-05-04";
     src = fetchFromGitHub {
       owner = "martineausimon";
       repo = "nvim-lilypond-suite";
-      rev = "e60a20d7c586e989f98e798ed9b9d80f0cf3c194";
-      sha256 = "1zw350dlvwxk7mn1smyrfgkm0rlmifx0dyjisjqkcg7l055m9yl3";
+      rev = "9fca94011b3ea22826660a6ceae3ccc1f54d89ce";
+      sha256 = "1rab4akawxfl84qadif9v8q94bvpjl6qaczjsb1s3hvpxa33wnmh";
     };
     meta.homepage = "https://github.com/martineausimon/nvim-lilypond-suite/";
     meta.hydraPlatforms = [ ];
@@ -10767,11 +11002,11 @@ final: prev: {
 
   nvim-navic = buildVimPlugin {
     pname = "nvim-navic";
-    version = "2025-04-30";
+    version = "2025-05-09";
     src = fetchFromGitHub {
       owner = "smiteshp";
       repo = "nvim-navic";
-      rev = "d0a8c17c4dc721b00bc2ac305c6ffbb036beeb74";
+      rev = "f887d794a0f4594882814d7780980a949200a238";
       sha256 = "0mxsnwvrjirpy2ichsilx6207z55xi42syg5d3fdgs2r1p1npggc";
     };
     meta.homepage = "https://github.com/smiteshp/nvim-navic/";
@@ -10791,6 +11026,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  nvim-nio = buildVimPlugin {
+    pname = "nvim-nio";
+    version = "2025-01-20";
+    src = fetchFromGitHub {
+      owner = "nvim-neotest";
+      repo = "nvim-nio";
+      rev = "21f5324bfac14e22ba26553caf69ec76ae8a7662";
+      sha256 = "1bz5msxwk232zkkhfxcmr7a665la8pgkdx70q99ihl4x04jg6dkq";
+    };
+    meta.homepage = "https://github.com/nvim-neotest/nvim-nio/";
+    meta.hydraPlatforms = [ ];
+  };
+
   nvim-nonicons = buildVimPlugin {
     pname = "nvim-nonicons";
     version = "2023-02-04";
@@ -10962,12 +11210,12 @@ final: prev: {
 
   nvim-rip-substitute = buildVimPlugin {
     pname = "nvim-rip-substitute";
-    version = "2025-04-13";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-rip-substitute";
-      rev = "fcc4f03f2260208f49ab9b7c374dff477d4698d5";
-      sha256 = "0q4sn32s46m5dp5dyizqmx86lbq77dkz4q3mar1sgiswkjvvawj8";
+      rev = "0737e6cffe9d3970b5e90ab7fe3bb95670871b5b";
+      sha256 = "1bd4zka7xyyiaxkxq5lrbd2c5rr3p4a2na1gzx1hhnrj6h47wh9m";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-rip-substitute/";
     meta.hydraPlatforms = [ ];
@@ -11079,12 +11327,12 @@ final: prev: {
 
   nvim-spider = buildVimPlugin {
     pname = "nvim-spider";
-    version = "2025-05-03";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-spider";
-      rev = "9228ef94ca4e754ec90bcdeb8a5f552fa15ba8dc";
-      sha256 = "1m2pganyz3a2iiybzrf150p2q8sjsj390v12m635y4mniz5klzi1";
+      rev = "6cf28eb5b57e94025a091b03538d8eca0ed5474e";
+      sha256 = "0jpz83kqhlrrjr7wadakw1iqmfmwmxx39lk3nsy87n88al15da69";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-spider/";
     meta.hydraPlatforms = [ ];
@@ -11144,12 +11392,12 @@ final: prev: {
 
   nvim-tinygit = buildVimPlugin {
     pname = "nvim-tinygit";
-    version = "2025-04-26";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-tinygit";
-      rev = "57264f4b415782c7d68e710fe07e971dac6958aa";
-      sha256 = "14xfa9vs2yji902smfn5wf57c760mvy1b7gp13449y1dpplf9jjw";
+      rev = "14cfa7e72f88735c19f6ba2294d7d8a967f7c3f2";
+      sha256 = "1iavwqcfnnzi58iwc2nf84c0mnmylkdzzn17i0cwjz9956q2cl68";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-tinygit/";
     meta.hydraPlatforms = [ ];
@@ -11157,12 +11405,12 @@ final: prev: {
 
   nvim-tree-lua = buildVimPlugin {
     pname = "nvim-tree.lua";
-    version = "2025-05-09";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "nvim-tree";
       repo = "nvim-tree.lua";
-      rev = "e7d1b7dadc62fe2eccc17d814354b0a5688621ce";
-      sha256 = "1ir61hlybgg0ynws9nn3gld8cvyfwwjwj1drhw9w46h71afcf45j";
+      rev = "25d16aab7d29ca940a9feb92e6bb734697417009";
+      sha256 = "0x5swjws5whdbas2w8ghb1j2nf59ahdkw6xg98fjla5nwnj7f4wv";
     };
     meta.homepage = "https://github.com/nvim-tree/nvim-tree.lua/";
     meta.hydraPlatforms = [ ];
@@ -11261,12 +11509,12 @@ final: prev: {
 
   nvim-treesitter-textobjects = buildVimPlugin {
     pname = "nvim-treesitter-textobjects";
-    version = "2025-05-13";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter-textobjects";
-      rev = "b0debd5c424969b4baeabdc8f54db3036c691732";
-      sha256 = "0ddvj8zahs226drqs13fy2pnw0n80759ja3m23rdphb56w0fl9dx";
+      rev = "a91cd95f50bf991106403cb02c5851b92e45820e";
+      sha256 = "10q9pmz6dzrxhy1q08ywywrqgcikk4vhvkz5mq08g3hgb4bimbab";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects/";
     meta.hydraPlatforms = [ ];
@@ -11326,12 +11574,12 @@ final: prev: {
 
   nvim-ufo = buildVimPlugin {
     pname = "nvim-ufo";
-    version = "2025-04-28";
+    version = "2025-05-07";
     src = fetchFromGitHub {
       owner = "kevinhwang91";
       repo = "nvim-ufo";
-      rev = "cac999ec9f6302d2fd4ad8a846bf8f731af6e7cf";
-      sha256 = "14lvlv1wmbpw0dpyfz3gq7k760ip1903w5ibajqiaflw06afv4pn";
+      rev = "3c7a3570e9c9dc198a2ad4491b0b0e51c4d4ba08";
+      sha256 = "1akbq1nsm71snjx6n37070ycmhh46n5lqlvz6625zgsfg272fnz2";
     };
     meta.homepage = "https://github.com/kevinhwang91/nvim-ufo/";
     meta.hydraPlatforms = [ ];
@@ -11352,12 +11600,12 @@ final: prev: {
 
   nvim-various-textobjs = buildVimPlugin {
     pname = "nvim-various-textobjs";
-    version = "2025-05-03";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-various-textobjs";
-      rev = "d8d501e7395275405606bb3b0d8ca27323dd7808";
-      sha256 = "0ha3cqqz7hacw5fpyhha8kzjwcyshn861xbvzfqddws755w84his";
+      rev = "17a0231245c91a2acd65fa26991ecfa66f848b9e";
+      sha256 = "0q8n3vnf442fzih4fanksy92mgzs96m78j6gc7x6i2cqav2xlqi1";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-various-textobjs/";
     meta.hydraPlatforms = [ ];
@@ -11376,6 +11624,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  nvim-web-devicons = buildVimPlugin {
+    pname = "nvim-web-devicons";
+    version = "2025-05-16";
+    src = fetchFromGitHub {
+      owner = "nvim-tree";
+      repo = "nvim-web-devicons";
+      rev = "1fb58cca9aebbc4fd32b086cb413548ce132c127";
+      sha256 = "0c69c4rwrrq9j5gwa17br5hpg28hvgl00apz06qgh5w2lwaxw4gr";
+    };
+    meta.homepage = "https://github.com/nvim-tree/nvim-web-devicons/";
+    meta.hydraPlatforms = [ ];
+  };
+
   nvim-whichkey-setup-lua = buildVimPlugin {
     pname = "nvim-whichkey-setup.lua";
     version = "2021-04-16";
@@ -11508,12 +11769,12 @@ final: prev: {
 
   obsidian-nvim = buildVimPlugin {
     pname = "obsidian.nvim";
-    version = "2025-04-28";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "obsidian-nvim";
       repo = "obsidian.nvim";
-      rev = "e0b72752d697142a7140bbf76a7905e7071d224c";
-      sha256 = "0f42pac0iza9jrbk6annwxgmqpja3ijkihs9lacdg70a24dlmzrz";
+      rev = "9ada1217e6d03dee9b51ea73d120b8986ef1e612";
+      sha256 = "193v761xwbnjxyc9xbhmdrzgp6j8ks3p6gp1h0nzx2zfvc2n145v";
     };
     meta.homepage = "https://github.com/obsidian-nvim/obsidian.nvim/";
     meta.hydraPlatforms = [ ];
@@ -11547,12 +11808,12 @@ final: prev: {
 
   octo-nvim = buildVimPlugin {
     pname = "octo.nvim";
-    version = "2025-05-16";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "pwntester";
       repo = "octo.nvim";
-      rev = "1564c793ce38934368df6dcb7cc767b29a66354a";
-      sha256 = "17lralzgf9h4r5zzcvnnfppl6y5jvkiicrqabbhyga9l802hnr0l";
+      rev = "63d3d702026f420506603516ac8e3a2ca098ee5f";
+      sha256 = "1b262n4xgkajrla50q6yrxqb47qb18168p7lfgb0cy80sn68yzbd";
     };
     meta.homepage = "https://github.com/pwntester/octo.nvim/";
     meta.hydraPlatforms = [ ];
@@ -11571,6 +11832,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  oil-nvim = buildVimPlugin {
+    pname = "oil.nvim";
+    version = "2025-04-20";
+    src = fetchFromGitHub {
+      owner = "stevearc";
+      repo = "oil.nvim";
+      rev = "685cdb4ffa74473d75a1b97451f8654ceeab0f4a";
+      sha256 = "1wqbsfh274wkyyx8nf5gbcnsk92y4bwsrwq2vl85x3cx73kkzlhv";
+      fetchSubmodules = true;
+    };
+    meta.homepage = "https://github.com/stevearc/oil.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   ollama-nvim = buildVimPlugin {
     pname = "ollama.nvim";
     version = "2024-06-09";
@@ -11677,12 +11952,12 @@ final: prev: {
 
   onedarkpro-nvim = buildVimPlugin {
     pname = "onedarkpro.nvim";
-    version = "2025-04-30";
+    version = "2025-05-16";
     src = fetchFromGitHub {
       owner = "olimorris";
       repo = "onedarkpro.nvim";
-      rev = "01fd661713d2d1c337576ece5ced1cd2b7293b77";
-      sha256 = "097fxq44611pxgkbv31fhkdx8n3rcg2wnyfnxbf7bl16nin24x31";
+      rev = "00c9146411e2160c56b681daea4f977aacf07171";
+      sha256 = "15w0gz1pih6jspnh2dkmlclk961w4cgxg97vvfgwbk6jbc3xja2l";
     };
     meta.homepage = "https://github.com/olimorris/onedarkpro.nvim/";
     meta.hydraPlatforms = [ ];
@@ -11779,6 +12054,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  orgmode = buildVimPlugin {
+    pname = "orgmode";
+    version = "2025-05-12";
+    src = fetchFromGitHub {
+      owner = "nvim-orgmode";
+      repo = "orgmode";
+      rev = "8ff03c75f3d808e3ea1765b7aba0fb4783a5a83f";
+      sha256 = "0h4gw4l3vmalfmn208a0fk79lfdngns3czfhjncnzj0igdgggd4q";
+    };
+    meta.homepage = "https://github.com/nvim-orgmode/orgmode/";
+    meta.hydraPlatforms = [ ];
+  };
+
   other-nvim = buildVimPlugin {
     pname = "other.nvim";
     version = "2025-05-09";
@@ -11925,17 +12213,30 @@ final: prev: {
 
   papercolor-theme-slim = buildVimPlugin {
     pname = "papercolor-theme-slim";
-    version = "2025-05-01";
+    version = "2025-05-06";
     src = fetchFromGitHub {
       owner = "pappasam";
       repo = "papercolor-theme-slim";
-      rev = "5cd7cbb10a512e8942b0c942b3de9d39b5830485";
-      sha256 = "118lqx9isw1r0z6j3qmg7yr2pdi20j0rvg69igycg6mzzznjbdbj";
+      rev = "c2256ac920eeac5da1d0aeb200bf9bf72098e20e";
+      sha256 = "1zwsivz8r5gcbf5020zcnav6ppg8lj8qa6d2v26b8micfqagkg8n";
     };
     meta.homepage = "https://github.com/pappasam/papercolor-theme-slim/";
     meta.hydraPlatforms = [ ];
   };
 
+  papis-nvim = buildVimPlugin {
+    pname = "papis.nvim";
+    version = "2025-05-11";
+    src = fetchFromGitHub {
+      owner = "jghauser";
+      repo = "papis.nvim";
+      rev = "bc9ce5f718e1909e1f3e69f3f44c1cd0fb09635b";
+      sha256 = "0ixq115clqqhgb875j9rap73wj7rybq9lcc5g2i2s54amm776vq8";
+    };
+    meta.homepage = "https://github.com/jghauser/papis.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   parpar-nvim = buildVimPlugin {
     pname = "parpar.nvim";
     version = "2023-09-12";
@@ -11951,12 +12252,12 @@ final: prev: {
 
   parrot-nvim = buildVimPlugin {
     pname = "parrot.nvim";
-    version = "2025-05-09";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "frankroeder";
       repo = "parrot.nvim";
-      rev = "0fbef045d86165845d532326e4233739dc0686fb";
-      sha256 = "0ycibj77l603s872jymsxggvf2qap4bx16k555xzshfkdayf28qy";
+      rev = "b52f1d4c47f8262843793033a273cfd14fe0096b";
+      sha256 = "11xpyfm50h8yrrqcqh56fi6l5zdfw41m1zzsazvif8z2xr0s3mba";
     };
     meta.homepage = "https://github.com/frankroeder/parrot.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12144,6 +12445,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  plenary-nvim = buildVimPlugin {
+    pname = "plenary.nvim";
+    version = "2025-02-11";
+    src = fetchFromGitHub {
+      owner = "nvim-lua";
+      repo = "plenary.nvim";
+      rev = "857c5ac632080dba10aae49dba902ce3abf91b35";
+      sha256 = "0jxx9nfga7z87v78cifglqs8w4mrpf99wcp483kb0hbv6537jmgh";
+    };
+    meta.homepage = "https://github.com/nvim-lua/plenary.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   poimandres-nvim = buildVimPlugin {
     pname = "poimandres.nvim";
     version = "2024-10-19";
@@ -12681,12 +12995,12 @@ final: prev: {
 
   remote-sshfs-nvim = buildVimPlugin {
     pname = "remote-sshfs.nvim";
-    version = "2025-03-30";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "nosduco";
       repo = "remote-sshfs.nvim";
-      rev = "1ae5784bf0729c8b03cb7fe6561508a673c9adc8";
-      sha256 = "181zlgmqi9cxbfw73iwbkl1d8jijm0dzla98mnaqrnnwygba7nk0";
+      rev = "65ad01861a714adfe626b70317b2b5acc485b3dc";
+      sha256 = "1hdi70sm01ghwkh86vwgmn8rqzzhdnqd5mnkr5i91kxvij7k5mbx";
     };
     meta.homepage = "https://github.com/nosduco/remote-sshfs.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12758,6 +13072,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  rest-nvim = buildVimPlugin {
+    pname = "rest.nvim";
+    version = "2025-03-08";
+    src = fetchFromGitHub {
+      owner = "rest-nvim";
+      repo = "rest.nvim";
+      rev = "2ded89dbda1fd3c1430685ffadf2df8beb28336d";
+      sha256 = "1494r144idrq09da8ra4q0yk7giqh4hxs05397ja7hpxyz0yabdr";
+    };
+    meta.homepage = "https://github.com/rest-nvim/rest.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   restore-view-vim = buildVimPlugin {
     pname = "restore-view-vim";
     version = "2014-11-21";
@@ -12810,6 +13137,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  rocks-config-nvim = buildVimPlugin {
+    pname = "rocks-config.nvim";
+    version = "2025-05-08";
+    src = fetchFromGitHub {
+      owner = "nvim-neorocks";
+      repo = "rocks-config.nvim";
+      rev = "c0bbc017210e06f33476957af41d5824f36e59d9";
+      sha256 = "00p02ghxfkzma7asvxq3m1mj9kvyg71w856v8pg78zv6db8fxcib";
+    };
+    meta.homepage = "https://github.com/nvim-neorocks/rocks-config.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   ron-vim = buildVimPlugin {
     pname = "ron.vim";
     version = "2022-08-19";
@@ -12875,6 +13215,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  rtp-nvim = buildVimPlugin {
+    pname = "rtp.nvim";
+    version = "2024-08-23";
+    src = fetchFromGitHub {
+      owner = "nvim-neorocks";
+      repo = "rtp.nvim";
+      rev = "494ddfc888bb466555d90ace731856de1320fe45";
+      sha256 = "1b6hx50nr2s2mnhsx9zy54pjdq7f78mi394v2b2c9v687s45nqln";
+    };
+    meta.homepage = "https://github.com/nvim-neorocks/rtp.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   rust-tools-nvim = buildVimPlugin {
     pname = "rust-tools.nvim";
     version = "2024-01-03";
@@ -14233,6 +14586,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  telescope-manix = buildVimPlugin {
+    pname = "telescope-manix";
+    version = "2025-05-18";
+    src = fetchFromGitHub {
+      owner = "mrcjkb";
+      repo = "telescope-manix";
+      rev = "f66a137a171eb979d267d04bfd2da6f25323aff4";
+      sha256 = "0ynvw9y8404j6mw4966b64wghmnni5rfavyr65nxy2k7pi5npbwg";
+    };
+    meta.homepage = "https://github.com/mrcjkb/telescope-manix/";
+    meta.hydraPlatforms = [ ];
+  };
+
   telescope-media-files-nvim = buildVimPlugin {
     pname = "telescope-media-files.nvim";
     version = "2023-02-19";
@@ -14246,6 +14612,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  telescope-nvim = buildVimPlugin {
+    pname = "telescope.nvim";
+    version = "2025-05-12";
+    src = fetchFromGitHub {
+      owner = "nvim-telescope";
+      repo = "telescope.nvim";
+      rev = "b4da76be54691e854d3e0e02c36b0245f945c2c7";
+      sha256 = "161qlx099ymi62qsd89srda605ynks1sswx3djamrwqp3dxb9596";
+    };
+    meta.homepage = "https://github.com/nvim-telescope/telescope.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   telescope-project-nvim = buildVimPlugin {
     pname = "telescope-project.nvim";
     version = "2025-04-23";
@@ -14874,12 +15253,12 @@ final: prev: {
 
   triptych-nvim = buildVimPlugin {
     pname = "triptych.nvim";
-    version = "2025-05-16";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "simonmclean";
       repo = "triptych.nvim";
-      rev = "646f2b53413c8ab5c2b932cffcd968b02f0f3aa4";
-      sha256 = "12rhxflcljpd2xlb763yicjpf1gs9l66xl800cx07rb22rd28sml";
+      rev = "3ee33448571ce7f32dc1017635af7ce94ecbc1b4";
+      sha256 = "0rnxmgk5s95ppxskn9csdvyip3bnr6bzvs94visbm8lqjijs3sng";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/simonmclean/triptych.nvim/";
@@ -15161,12 +15540,12 @@ final: prev: {
 
   unison = buildVimPlugin {
     pname = "unison";
-    version = "2025-05-15";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "unisonweb";
       repo = "unison";
-      rev = "db315ad5de74159d563570984515cb84962ef662";
-      sha256 = "14a0p8fwqjirh61bzq80fhs2i1wp3ch3amwyax5fgyc8rhx4gf9f";
+      rev = "f4a9b0b85ac4bc93a3ba1b9404166c3a4da90564";
+      sha256 = "06d98scw145nia94vxg4lgnsiwxdi361h5w5zwqnl3hr2px6a6xs";
     };
     meta.homepage = "https://github.com/unisonweb/unison/";
     meta.hydraPlatforms = [ ];
@@ -17059,12 +17438,12 @@ final: prev: {
 
   vim-floaterm = buildVimPlugin {
     pname = "vim-floaterm";
-    version = "2025-04-28";
+    version = "2025-05-14";
     src = fetchFromGitHub {
       owner = "voldikss";
       repo = "vim-floaterm";
-      rev = "204a01a3868cbe4549640dca857fb3880ee92b17";
-      sha256 = "0fvzxbxhi44xflwswdj66q6j6ska83mrbagvscn7j94cfqh584zx";
+      rev = "3bc4a5002906f500dea0a69407754109d4bd4950";
+      sha256 = "06z92wxks3p31wlxpqrpqxvkv5bm779jx03w6vfm8bbr9p1km7k1";
     };
     meta.homepage = "https://github.com/voldikss/vim-floaterm/";
     meta.hydraPlatforms = [ ];
@@ -17332,12 +17711,12 @@ final: prev: {
 
   vim-go = buildVimPlugin {
     pname = "vim-go";
-    version = "2025-04-20";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "fatih";
       repo = "vim-go";
-      rev = "59e208d5212b86c8afd69d8590f181594f859ddb";
-      sha256 = "09n71iy4wfqvrdfzvvc4za0alc5fsbds7xd4ln6zip17z89hkym7";
+      rev = "2a6b7c56194501a9190238dd31eb9952f0dbe517";
+      sha256 = "1k7f85kfy6zsj7gqwl10z87n6ad9hs4aqwi5d9hj0r3nl1pxhmw5";
     };
     meta.homepage = "https://github.com/fatih/vim-go/";
     meta.hydraPlatforms = [ ];
@@ -17436,12 +17815,12 @@ final: prev: {
 
   vim-habamax = buildVimPlugin {
     pname = "vim-habamax";
-    version = "2025-02-17";
+    version = "2025-05-14";
     src = fetchFromGitHub {
       owner = "habamax";
       repo = "vim-habamax";
-      rev = "4a3bc6470695e5815e580a3f9f47482b6f3c2164";
-      sha256 = "170j2gpvmkg30cpqgv283h0jcpnipnap0grpfajh18rp8ds5rmhh";
+      rev = "58f4ecb36874b122c2717e1ff72d25832ed7b0bb";
+      sha256 = "1xw0x3c4sh32dy32jnb5dvbb733jm8s7v9ibirw9gn8izxdrzkys";
     };
     meta.homepage = "https://github.com/habamax/vim-habamax/";
     meta.hydraPlatforms = [ ];
@@ -17918,12 +18297,12 @@ final: prev: {
 
   vim-jjdescription = buildVimPlugin {
     pname = "vim-jjdescription";
-    version = "2024-10-26";
+    version = "2025-05-08";
     src = fetchFromGitHub {
       owner = "avm99963";
       repo = "vim-jjdescription";
-      rev = "b94c5062d52b4bb2416a113fa13d8ef7153094b8";
-      sha256 = "03765jjhgjc604vrn2hbv6lnzvm73b7fb2kgafvaa1n1y7slszcs";
+      rev = "c99bff42e7afff356514ae5b3f225665bf10b57c";
+      sha256 = "1y8jb763frnq5c950ss6j0263j07n4nm7cx8qbnqjxd6a4k83210";
     };
     meta.homepage = "https://github.com/avm99963/vim-jjdescription/";
     meta.hydraPlatforms = [ ];
@@ -18452,12 +18831,12 @@ final: prev: {
 
   vim-matchup = buildVimPlugin {
     pname = "vim-matchup";
-    version = "2025-03-30";
+    version = "2025-05-16";
     src = fetchFromGitHub {
       owner = "andymass";
       repo = "vim-matchup";
-      rev = "ea2ff43e09e68b63fc6d9268fc5d82d82d433cb3";
-      sha256 = "107sav1971bzlzjxj087rsgq1gdrf9vl3yj7yrx5xpbl8afm7pjb";
+      rev = "56c714495ec7f40cf2c7e92fb124067c7951e650";
+      sha256 = "011kb5fi3mahpv9n5iwgbmc6h9drsry57wr31x95g0yqr3s97viy";
     };
     meta.homepage = "https://github.com/andymass/vim-matchup/";
     meta.hydraPlatforms = [ ];
@@ -19362,12 +19741,12 @@ final: prev: {
 
   vim-qf = buildVimPlugin {
     pname = "vim-qf";
-    version = "2025-02-11";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "romainl";
       repo = "vim-qf";
-      rev = "1dcedfc42c017fd99477bcf36fb1f41e95809800";
-      sha256 = "1d7ij0ys0ki09jmp8jhlzmp7bir22h6kn97xn0w41q7pban9gwyj";
+      rev = "7cafff6a9e0a1b54364b26a87f1efe749f8fb96b";
+      sha256 = "0ig0agz3vhdrp4b21x2x930d7m99c2n6g7q95ixwx5pf8wvh3mpc";
     };
     meta.homepage = "https://github.com/romainl/vim-qf/";
     meta.hydraPlatforms = [ ];
@@ -19856,12 +20235,12 @@ final: prev: {
 
   vim-smt2 = buildVimPlugin {
     pname = "vim-smt2";
-    version = "2024-12-08";
+    version = "2025-05-07";
     src = fetchFromGitHub {
       owner = "bohlender";
       repo = "vim-smt2";
-      rev = "e8a9b6f4dbdc3f62773466489ef8c18ee3569844";
-      sha256 = "1his33dachwvrs11ff4n59r8hh0y9ll4vjrymv0nrajiw3hz0443";
+      rev = "d9e42b02f8ddc8cb82c17feeb3c50a4e3a209e24";
+      sha256 = "1jb9hd3ihhkb1zvdfvad05f8y1j77xxgwqfvgyv5rpdl95wli905";
     };
     meta.homepage = "https://github.com/bohlender/vim-smt2/";
     meta.hydraPlatforms = [ ];
@@ -19882,12 +20261,12 @@ final: prev: {
 
   vim-snipmate = buildVimPlugin {
     pname = "vim-snipmate";
-    version = "2024-07-28";
+    version = "2025-05-14";
     src = fetchFromGitHub {
       owner = "garbas";
       repo = "vim-snipmate";
-      rev = "7d20a1e9faa9cdbffab67b4ab0fede3d4e4ceb97";
-      sha256 = "1bf767vdv0xb8vz70sh9rwq49zs5gp9lnhbkm5l2zqyz3f3vg5a0";
+      rev = "1331cfe8cbf9b9d79f4b60c1afc211b77c181ad4";
+      sha256 = "0dmypsgn6lxq2irxcigxh79l923ph4qk4m2hg27mjd8m079x4j2r";
     };
     meta.homepage = "https://github.com/garbas/vim-snipmate/";
     meta.hydraPlatforms = [ ];
@@ -20390,12 +20769,12 @@ final: prev: {
 
   vim-tmux-navigator = buildVimPlugin {
     pname = "vim-tmux-navigator";
-    version = "2025-04-25";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "christoomey";
       repo = "vim-tmux-navigator";
-      rev = "33afa80db65113561dc53fa732b7f5e53d5ecfd0";
-      sha256 = "08mwnxaks7gypzcv5ac6gsxbkbc71dyc88xqrn6liqhd5y93jxw7";
+      rev = "64803fdd19a36211eba5e39f86c4cbceae8e1d06";
+      sha256 = "1dab6c8j63rh14rpbc1z6dg5zyvxx3i4nk1phrzq4cknsbfmy9ch";
     };
     meta.homepage = "https://github.com/christoomey/vim-tmux-navigator/";
     meta.hydraPlatforms = [ ];
@@ -20416,12 +20795,12 @@ final: prev: {
 
   vim-toml = buildVimPlugin {
     pname = "vim-toml";
-    version = "2025-04-10";
+    version = "2025-05-02";
     src = fetchFromGitHub {
       owner = "cespare";
       repo = "vim-toml";
-      rev = "5455494d15aafb04497c6db58374cd9c742d3ac1";
-      sha256 = "06ap4ma2hm37vg5rpl7r032wlcrhinaj4kmz0cggnjla94mvhf4q";
+      rev = "1b63257680eeb65677eb1ca5077809a982756d58";
+      sha256 = "0ljyy11f7ll72piz8i4ydlpcwh624aycfrq9fmi26xam5g6928i5";
     };
     meta.homepage = "https://github.com/cespare/vim-toml/";
     meta.hydraPlatforms = [ ];
@@ -20689,12 +21068,12 @@ final: prev: {
 
   vim-wakatime = buildVimPlugin {
     pname = "vim-wakatime";
-    version = "2025-01-25";
+    version = "2025-05-16";
     src = fetchFromGitHub {
       owner = "wakatime";
       repo = "vim-wakatime";
-      rev = "e46d7c4f98ee0f40782008dd60cb2a79c377fb1d";
-      sha256 = "1sr1gva01vw7adgpyhbaxsl5vl1nbdn04722m8mx18fsfa7jca7x";
+      rev = "cb037fb53e718c4f0027a491782ad99efdcd789a";
+      sha256 = "1bcka2ljn2n640k06jb7qch1b206kjkszifv60sgqy0a853dwjcp";
     };
     meta.homepage = "https://github.com/wakatime/vim-wakatime/";
     meta.hydraPlatforms = [ ];
@@ -21054,12 +21433,12 @@ final: prev: {
 
   vimtex = buildVimPlugin {
     pname = "vimtex";
-    version = "2025-04-30";
+    version = "2025-05-17";
     src = fetchFromGitHub {
       owner = "lervag";
       repo = "vimtex";
-      rev = "85cb04f5a9d2289b9d2b62d5d84342fe9675ec08";
-      sha256 = "1rxjrfxxmk9afdx0qj6mmpfwylk6yw76ha8mq1xf0j7nl6qc733v";
+      rev = "08760834ce04903deb6f8760e61c11cf6f6b2f89";
+      sha256 = "1shgfcq7lzcq8y069b7sn9x1syjc7afadfnjiq4kq5sn0i0xvlxs";
     };
     meta.homepage = "https://github.com/lervag/vimtex/";
     meta.hydraPlatforms = [ ];
@@ -21158,12 +21537,12 @@ final: prev: {
 
   visual-whitespace-nvim = buildVimPlugin {
     pname = "visual-whitespace.nvim";
-    version = "2025-04-25";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "mcauley-penney";
       repo = "visual-whitespace.nvim";
-      rev = "a1410983f8c0264c75c2b9234171de754528b17f";
-      sha256 = "0j6jgqmc0ldfhg66gmn6ylvnwhvgpl6krznp75lrz8qx21rfw84g";
+      rev = "adffb699f3a873b5d532720a540be27e13a10d4e";
+      sha256 = "0amzi5hyb9bmgs2a849sns17pzjc0l874xzkkm93zkf5hbwj3fyl";
     };
     meta.homepage = "https://github.com/mcauley-penney/visual-whitespace.nvim/";
     meta.hydraPlatforms = [ ];
@@ -21575,12 +21954,12 @@ final: prev: {
 
   yazi-nvim = buildVimPlugin {
     pname = "yazi.nvim";
-    version = "2025-05-01";
+    version = "2025-05-19";
     src = fetchFromGitHub {
       owner = "mikavilpas";
       repo = "yazi.nvim";
-      rev = "64b8a4632dbde89e00303defac770e9f17117479";
-      sha256 = "1dxvkvxvrrnrmk6m93aw843pr7njfafq7xndyj6rkmgfw7dmp11l";
+      rev = "79633a2da69fbbb184b7841178bf1f02730d2942";
+      sha256 = "0khadfmza6r832wl41s6xl2b2j6p0i0vcl9aa0qdyny4v8bkjyz1";
     };
     meta.homepage = "https://github.com/mikavilpas/yazi.nvim/";
     meta.hydraPlatforms = [ ];
@@ -21731,12 +22110,12 @@ final: prev: {
 
   zk-nvim = buildVimPlugin {
     pname = "zk-nvim";
-    version = "2025-05-01";
+    version = "2025-05-18";
     src = fetchFromGitHub {
       owner = "zk-org";
       repo = "zk-nvim";
-      rev = "d9e7442075d2241b90fc788a149c509ebc45f3cb";
-      sha256 = "1zkfgwgm5bcmny7fd9h1sbmql5ka3ffx9n3y1adq4hr6w76myim2";
+      rev = "64d2b1f8f6f928eb2204b47e5e204dd31419eb85";
+      sha256 = "1x6n69xxkk5880zlhpyck49zhccjy2kzcawb2fbc169yq93xmp1j";
     };
     meta.homepage = "https://github.com/zk-org/zk-nvim/";
     meta.hydraPlatforms = [ ];
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 45d2f01dd87f..1a4e2c9c587f 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -16,6 +16,7 @@ https://github.com/martinda/Jenkinsfile-vim-syntax/,,
 https://github.com/vigoux/LanguageTool.nvim/,,
 https://github.com/LazyVim/LazyVim/,,
 https://github.com/Yggdroot/LeaderF/,,
+https://github.com/L3MON4D3/LuaSnip/,,
 https://github.com/molleweide/LuaSnip-snippets.nvim/,HEAD,
 https://github.com/Valloric/MatchTagAlways/,,
 https://github.com/numToStr/Navigator.nvim/,,
@@ -366,6 +367,7 @@ https://github.com/madskjeldgaard/faust-nvim/,HEAD,
 https://github.com/lilydjwg/fcitx.vim/,fcitx5,
 https://github.com/bakpakin/fennel.vim/,,
 https://github.com/wincent/ferret/,,
+https://github.com/j-hui/fidget.nvim/,,
 https://github.com/bogado/file-line/,,
 https://github.com/lewis6991/fileline.nvim/,,
 https://github.com/glacambre/firenvim/,HEAD,
@@ -411,6 +413,7 @@ https://github.com/projekt0n/github-nvim-theme/,HEAD,
 https://github.com/wintermute-cell/gitignore.nvim/,HEAD,
 https://github.com/vim-scripts/gitignore.vim/,,
 https://github.com/ruifm/gitlinker.nvim/,,
+https://github.com/lewis6991/gitsigns.nvim/,,
 https://github.com/gregsexton/gitv/,,
 https://github.com/DNLHC/glance.nvim/,HEAD,
 https://github.com/gleam-lang/gleam.vim/,,
@@ -425,6 +428,7 @@ https://github.com/brymer-meneses/grammar-guard.nvim/,HEAD,
 https://github.com/liuchengxu/graphviz.vim/,,
 https://github.com/cbochs/grapple.nvim/,HEAD,
 https://github.com/blazkowolf/gruber-darker.nvim/,,
+https://github.com/MagicDuck/grug-far.nvim/,,
 https://github.com/morhetz/gruvbox/,,
 https://github.com/luisiacc/gruvbox-baby/,HEAD,
 https://github.com/gruvbox-community/gruvbox/,,gruvbox-community
@@ -472,6 +476,7 @@ https://github.com/cocopon/iceberg.vim/,,
 https://github.com/idris-hackers/idris-vim/,,
 https://github.com/idris-community/idris2-nvim/,,
 https://github.com/edwinb/idris2-vim/,,
+https://github.com/3rd/image.nvim/,,
 https://github.com/HakonHarnes/img-clip.nvim/,HEAD,
 https://github.com/lewis6991/impatient.nvim/,,
 https://github.com/backdround/improved-search.nvim/,HEAD,
@@ -559,6 +564,7 @@ https://github.com/folke/lsp-colors.nvim/,,
 https://github.com/lukas-reineke/lsp-format.nvim/,HEAD,
 https://github.com/lvimuser/lsp-inlayhints.nvim/,HEAD,
 https://github.com/Issafalcon/lsp-overloads.nvim/,main,
+https://github.com/linrongbin16/lsp-progress.nvim/,,
 https://github.com/ahmedkhalf/lsp-rooter.nvim/,,
 https://github.com/nvim-lua/lsp-status.nvim/,,
 https://github.com/VonHeikemen/lsp-zero.nvim/,v3.x,
@@ -571,11 +577,17 @@ https://github.com/nvimdev/lspsaga.nvim/,,
 https://github.com/barreiroleo/ltex_extra.nvim/,HEAD,
 https://github.com/nvim-java/lua-async/,HEAD,
 https://github.com/arkav/lualine-lsp-progress/,,
+https://github.com/nvim-lualine/lualine.nvim/,,
 https://github.com/evesdropper/luasnip-latex-snippets.nvim/,HEAD,
 https://github.com/alvarosevilla95/luatab.nvim/,,
 https://github.com/lopi-py/luau-lsp.nvim/,HEAD,
+https://github.com/rktjmp/lush.nvim/,,
 https://github.com/mkasa/lushtags/,,
 https://github.com/Bilal2453/luvit-meta/,HEAD,
+https://github.com/nvim-neorocks/lz.n/,,
+https://github.com/BirdeeHub/lze/,,
+https://github.com/BirdeeHub/lzextras/,,
+https://github.com/horriblename/lzn-auto-require/,,
 https://github.com/dccsillag/magma-nvim/,HEAD,
 https://github.com/winston0410/mark-radar.nvim/,HEAD,
 https://github.com/iamcco/markdown-preview.nvim/,,
@@ -597,6 +609,7 @@ https://github.com/chikamichi/mediawiki.vim/,HEAD,
 https://github.com/savq/melange-nvim/,,
 https://github.com/lsig/messenger.nvim/,HEAD,
 https://github.com/xero/miasma.nvim/,,
+https://github.com/kikito/middleclass/,,
 https://github.com/dasupradyumna/midnight.nvim/,,
 https://github.com/hadronized/mind.nvim/,HEAD,
 https://github.com/echasnovski/mini-git/,HEAD,
@@ -639,6 +652,7 @@ https://github.com/echasnovski/mini.starter/,HEAD,
 https://github.com/echasnovski/mini.statusline/,HEAD,
 https://github.com/echasnovski/mini.surround/,HEAD,
 https://github.com/echasnovski/mini.tabline/,HEAD,
+https://github.com/echasnovski/mini.test/,,
 https://github.com/echasnovski/mini.trailspace/,HEAD,
 https://github.com/echasnovski/mini.visits/,HEAD,
 https://github.com/wfxr/minimap.vim/,,
@@ -693,11 +707,13 @@ https://github.com/Shougo/neomru.vim/,,
 https://github.com/neomutt/neomutt.vim/,HEAD,
 https://github.com/rafamadriz/neon/,,
 https://github.com/ii14/neorepl.nvim/,HEAD,
+https://github.com/nvim-neorg/neorg/,,
 https://github.com/nvim-neorg/neorg-telescope/,HEAD,
 https://github.com/karb94/neoscroll.nvim/,,
 https://github.com/Shougo/neosnippet-snippets/,,
 https://github.com/Shougo/neosnippet.vim/,,
 https://github.com/kassio/neoterm/,,
+https://github.com/nvim-neotest/neotest/,,
 https://github.com/rcasia/neotest-bash/,HEAD,
 https://github.com/sidlatau/neotest-dart/,HEAD,
 https://github.com/MarkEmmons/neotest-deno/,HEAD,
@@ -757,6 +773,7 @@ https://github.com/shaunsingh/nord.nvim/,,
 https://github.com/andersevenrud/nordic.nvim/,,
 https://github.com/vigoux/notifier.nvim/,HEAD,
 https://github.com/jlesquembre/nterm.nvim/,,
+https://github.com/MunifTanjim/nui.nvim/,,
 https://github.com/jose-elias-alvarez/null-ls.nvim/,,
 https://github.com/nacro90/numb.nvim/,,
 https://github.com/nvchad/nvchad/,HEAD,
@@ -770,6 +787,7 @@ https://github.com/code-biscuits/nvim-biscuits/,HEAD,
 https://github.com/kevinhwang91/nvim-bqf/,,
 https://github.com/ojroques/nvim-bufdel/,,
 https://github.com/roxma/nvim-cm-racer/,,
+https://github.com/hrsh7th/nvim-cmp/,,
 https://github.com/weilbith/nvim-code-action-menu/,,
 https://github.com/willothy/nvim-cokeline/,HEAD,
 https://github.com/catgoose/nvim-colorizer.lua/,,
@@ -828,6 +846,7 @@ https://github.com/gpanders/nvim-moonwalk/,,
 https://github.com/SmiteshP/nvim-navbuddy/,,
 https://github.com/smiteshp/nvim-navic/,HEAD,
 https://github.com/AckslD/nvim-neoclip.lua/,,
+https://github.com/nvim-neotest/nvim-nio/,,
 https://github.com/ya2s/nvim-nonicons/,,
 https://github.com/rcarriga/nvim-notify/,,
 https://github.com/LhKipp/nvim-nu/,HEAD,
@@ -873,6 +892,7 @@ https://github.com/kevinhwang91/nvim-ufo/,HEAD,
 https://github.com/samjwill/nvim-unception/,HEAD,
 https://github.com/chrisgrieser/nvim-various-textobjs/,HEAD,
 https://github.com/yioneko/nvim-vtsls/,HEAD,
+https://github.com/nvim-tree/nvim-web-devicons/,,
 https://github.com/AckslD/nvim-whichkey-setup.lua/,,
 https://github.com/s1n7ax/nvim-window-picker/,HEAD,
 https://github.com/roxma/nvim-yarp/,,
@@ -888,6 +908,7 @@ https://github.com/nvimdev/oceanic-material/,,
 https://github.com/mhartington/oceanic-next/,,
 https://github.com/pwntester/octo.nvim/,,
 https://github.com/refractalize/oil-git-status.nvim/,HEAD,
+https://github.com/stevearc/oil.nvim/,,
 https://github.com/nomnivore/ollama.nvim/,HEAD,
 https://github.com/yonlu/omni.vim/,,
 https://github.com/Hoffs/omnisharp-extended-lsp.nvim/,HEAD,
@@ -904,6 +925,7 @@ https://github.com/tyru/open-browser.vim/,,
 https://github.com/Almo7aya/openingh.nvim/,,
 https://github.com/salkin-mada/openscad.nvim/,HEAD,
 https://github.com/chipsenkbeil/org-roam.nvim/,HEAD,
+https://github.com/nvim-orgmode/orgmode/,,
 https://github.com/rgroli/other.nvim/,HEAD,
 https://github.com/jmbuhr/otter.nvim/,,
 https://github.com/hedyhli/outline.nvim/,HEAD,
@@ -916,6 +938,7 @@ https://github.com/JoosepAlviste/palenightfall.nvim/,,
 https://github.com/roobert/palette.nvim/,HEAD,
 https://github.com/NLKNguyen/papercolor-theme/,,
 https://github.com/pappasam/papercolor-theme-slim/,HEAD,
+https://github.com/jghauser/papis.nvim/,,
 https://github.com/dundalek/parpar.nvim/,,
 https://github.com/frankroeder/parrot.nvim/,HEAD,
 https://github.com/lewis6991/pckr.nvim/,HEAD,
@@ -932,6 +955,7 @@ https://github.com/motus/pig.vim/,,
 https://github.com/weirongxu/plantuml-previewer.vim/,HEAD,
 https://github.com/aklt/plantuml-syntax/,,
 https://github.com/nvim-treesitter/playground/,,
+https://github.com/nvim-lua/plenary.nvim/,,
 https://github.com/olivercederborg/poimandres.nvim/,HEAD,
 https://github.com/epwalsh/pomo.nvim/,HEAD,
 https://github.com/dleonard0/pony-vim-syntax/,,
@@ -979,15 +1003,18 @@ https://github.com/MeanderingProgrammer/render-markdown.nvim/,,
 https://github.com/gabrielpoca/replacer.nvim/,HEAD,
 https://github.com/9seconds/repolink.nvim/,HEAD,
 https://github.com/stevearc/resession.nvim/,HEAD,
+https://github.com/rest-nvim/rest.nvim/,,
 https://github.com/vim-scripts/restore_view.vim/,HEAD,restore-view-vim
 https://github.com/gu-fan/riv.vim/,,
 https://github.com/kevinhwang91/rnvimr/,,
 https://github.com/mfukar/robotframework-vim/,,
+https://github.com/nvim-neorocks/rocks-config.nvim/,,
 https://github.com/ron-rs/ron.vim/,,
 https://github.com/rose-pine/neovim/,main,rose-pine
 https://github.com/seblyng/roslyn.nvim/,HEAD,
 https://github.com/keith/rspec.vim/,,
 https://github.com/ccarpita/rtorrent-syntax-file/,,
+https://github.com/nvim-neorocks/rtp.nvim/,,
 https://github.com/simrat39/rust-tools.nvim/,,
 https://github.com/rust-lang/rust.vim/,,
 https://github.com/tris203/rzls.nvim/,HEAD,
@@ -1092,6 +1119,7 @@ https://github.com/nvim-telescope/telescope-github.nvim/,,
 https://github.com/alduraibi/telescope-glyph.nvim/,HEAD,
 https://github.com/nvim-telescope/telescope-live-grep-args.nvim/,HEAD,
 https://github.com/gbrlsnchs/telescope-lsp-handlers.nvim/,,
+https://github.com/mrcjkb/telescope-manix/,,
 https://github.com/nvim-telescope/telescope-media-files.nvim/,HEAD,
 https://github.com/nvim-telescope/telescope-project.nvim/,,
 https://github.com/Marskey/telescope-sg/,HEAD,
@@ -1104,6 +1132,7 @@ https://github.com/tom-anders/telescope-vim-bookmarks.nvim/,,
 https://github.com/nvim-telescope/telescope-z.nvim/,,
 https://github.com/natecraddock/telescope-zf-native.nvim/,HEAD,
 https://github.com/jvgrootveld/telescope-zoxide/,,
+https://github.com/nvim-telescope/telescope.nvim/,,
 https://github.com/luc-tielen/telescope_hoogle/,HEAD,
 https://github.com/joerdav/templ.vim/,HEAD,
 https://github.com/axelvc/template-string.nvim/,HEAD,
@@ -1444,35 +1473,6 @@ https://github.com/fruit-in/vim-nong-theme/,,
 https://github.com/jeffkreeftmeijer/vim-numbertoggle/,,
 https://github.com/tpope/vim-obsession/,,
 https://github.com/ocaml/vim-ocaml/,,
-https://github.com/j-hui/fidget.nvim/,,
-https://github.com/lewis6991/gitsigns.nvim/,,
-https://github.com/MagicDuck/grug-far.nvim/,,
-https://github.com/3rd/image.nvim/,,
-https://github.com/linrongbin16/lsp-progress.nvim/,,
-https://github.com/nvim-lualine/lualine.nvim/,,
-https://github.com/L3MON4D3/LuaSnip/,,
-https://github.com/rktjmp/lush.nvim/,,
-https://github.com/nvim-neorocks/lz.n/,,
-https://github.com/BirdeeHub/lze/,,
-https://github.com/BirdeeHub/lzextras/,,
-https://github.com/horriblename/lzn-auto-require/,,
-https://github.com/kikito/middleclass/,,
-https://github.com/echasnovski/mini.test/,,
-https://github.com/nvim-neorg/neorg/,,
-https://github.com/nvim-neotest/neotest/,,
-https://github.com/MunifTanjim/nui.nvim/,,
-https://github.com/hrsh7th/nvim-cmp/,,
-https://github.com/nvim-neotest/nvim-nio/,,
-https://github.com/nvim-tree/nvim-web-devicons/,,
-https://github.com/stevearc/oil.nvim/,,
-https://github.com/nvim-orgmode/orgmode/,,
-https://github.com/jghauser/papis.nvim/,,
-https://github.com/nvim-lua/plenary.nvim/,,
-https://github.com/rest-nvim/rest.nvim/,,
-https://github.com/nvim-neorocks/rocks-config.nvim/,,
-https://github.com/nvim-neorocks/rtp.nvim/,,
-https://github.com/mrcjkb/telescope-manix/,,
-https://github.com/nvim-telescope/telescope.nvim/,,
 https://github.com/rakr/vim-one/,,
 https://github.com/petRUShka/vim-opencl/,,
 https://github.com/sirtaj/vim-openscad/,HEAD,
