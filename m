From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mopidy: Fix with gst-plugins-rs 0.13.5
Date: Fri, 04 Apr 2025 10:01:55 +0000
Message-ID: <395981.patch.74d162731151@nixpkgs.nixlore.dev>
In-Reply-To: <395981@nixpkgs.nixlore.dev>
References: <395981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395981/commits/74d162731151d1795a3b71c70cb4c2c2f4de58f6
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first patch was already backported in 0.13.3 so it can be removed.
Had to regenerate `Cargo.lock` part of the second patch.

Also add `mopidy` to `gst-plugins-rs.passthru.tests` to check that the override still builds on updates.
---
 pkgs/applications/audio/mopidy/mopidy.nix     |   2 +-
 .../mopidy/spotify-access-token-auth.patch    | 610 +++++++++---------
 .../libraries/gstreamer/rs/default.nix        |  23 +-
 3 files changed, 310 insertions(+), 325 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/mopidy.nix b/pkgs/applications/audio/mopidy/mopidy.nix
index 8918d44d3c04..6cb96daea52b 100644
--- a/pkgs/applications/audio/mopidy/mopidy.nix
+++ b/pkgs/applications/audio/mopidy/mopidy.nix
@@ -36,7 +36,7 @@ pythonPackages.buildPythonApplication rec {
         cargoDeps = oldAttrs.cargoDeps.overrideAttrs (oldAttrs': {
           vendorStaging = oldAttrs'.vendorStaging.overrideAttrs {
             inherit (newAttrs) patches;
-            outputHash = "sha256-CegT8h+CJ6axipAD6E9drtrPJ9izRy/UCW14rbva5XA=";
+            outputHash = "sha256-urRYH5N1laBq1/SUEmwFKAtsHAC+KWYfYp+fmb7Ey7s=";
           };
         });
 
diff --git a/pkgs/applications/audio/mopidy/spotify-access-token-auth.patch b/pkgs/applications/audio/mopidy/spotify-access-token-auth.patch
index 495ffa519304..3f5ccc49ef8b 100644
--- a/pkgs/applications/audio/mopidy/spotify-access-token-auth.patch
+++ b/pkgs/applications/audio/mopidy/spotify-access-token-auth.patch
@@ -1,54 +1,20 @@
-From a9a05b3b62ba22d841d1e19e23d7fc0bee95ba05 Mon Sep 17 00:00:00 2001
-From: kingosticks <nick@nsteel.co.uk>
-Date: Tue, 22 Oct 2024 23:45:17 +0100
-Subject: [PATCH 1/2] net/quinn: Fix test panic due to unset default crypto
- provider
-
-If another dep in the workspace pulls in a different rustls crypto
-provider then we need to explicitly specify our default provider.
-
-Part-of: <https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/merge_requests/1801>
-(cherry picked from commit a81b7f380fc11fb58994dc9c7a50dafa58314ccf)
----
- net/quinn/tests/quinnquic.rs | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/net/quinn/tests/quinnquic.rs b/net/quinn/tests/quinnquic.rs
-index 911ce520..0e071f37 100644
---- a/net/quinn/tests/quinnquic.rs
-+++ b/net/quinn/tests/quinnquic.rs
-@@ -18,6 +18,9 @@ fn init() {
-     INIT.call_once(|| {
-         gst::init().unwrap();
-         gstquinn::plugin_register_static().expect("QUIC source sink send receive tests");
-+        rustls::crypto::ring::default_provider()
-+            .install_default()
-+            .expect("Failed to install ring crypto provider");
-     });
- }
- 
--- 
-2.47.0
-
-
-From ff8190b271d5ae15fb5e91e5440a0766cb968ac7 Mon Sep 17 00:00:00 2001
+From b66aac80f433dc3301be26e379f2ecea6fbbf990 Mon Sep 17 00:00:00 2001
 From: Guillaume Desmottes <guillaume.desmottes@onestream.live>
 Date: Wed, 15 Dec 2021 17:15:20 +0100
-Subject: [PATCH 2/2] spotify: replace username/password auth with access
- token.
+Subject: [PATCH] spotify: replace username/password auth with access token.
 
 Part-of: <https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/merge_requests/1801>
 ---
- Cargo.lock                               | 1064 +++++++++++++++++-----
+ Cargo.lock                               | 1082 +++++++++++++++++-----
  audio/spotify/Cargo.toml                 |    6 +-
  audio/spotify/README.md                  |   25 +-
  audio/spotify/src/common.rs              |  141 ++-
  audio/spotify/src/spotifyaudiosrc/imp.rs |   19 +-
  docs/plugins/gst_plugins_cache.json      |   12 +
- 6 files changed, 954 insertions(+), 313 deletions(-)
+ 6 files changed, 973 insertions(+), 312 deletions(-)
 
 diff --git a/Cargo.lock b/Cargo.lock
-index 99cec70b..9a81bdb1 100644
+index 244256cd..226254e3 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
 @@ -19,45 +19,13 @@ checksum = "512761e0bb2578dd7380c6baaa0f4ce03e84f95e960231d1dec8bf4d7d6e2627"
@@ -101,60 +67,37 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -70,7 +38,7 @@ dependencies = [
-  "getrandom",
-  "once_cell",
-  "version_check",
-- "zerocopy 0.7.35",
-+ "zerocopy",
- ]
- 
- [[package]]
-@@ -160,9 +128,9 @@ dependencies = [
- 
- [[package]]
- name = "anyhow"
--version = "1.0.92"
-+version = "1.0.95"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "74f37166d7d48a0284b99dd824694c26119c700b53bf0d1540cdb147dbdaaf13"
-+checksum = "34ac096ce696dc2fcabef30516bb13c0a68a11d30131d3df6f04711467681b04"
- 
- [[package]]
- name = "arbitrary"
-@@ -367,6 +335,31 @@ dependencies = [
+@@ -370,6 +338,29 @@ dependencies = [
   "zeroize",
  ]
  
 +[[package]]
 +name = "aws-lc-rs"
-+version = "1.12.0"
++version = "1.13.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "f409eb70b561706bf8abba8ca9c112729c481595893fd06a2dd9af8ed8441148"
++checksum = "19b756939cb2f8dc900aa6dcd505e6e2428e9cae7ff7b028c49e3946efa70878"
 +dependencies = [
 + "aws-lc-sys",
-+ "paste",
 + "zeroize",
 +]
 +
 +[[package]]
 +name = "aws-lc-sys"
-+version = "0.24.1"
++version = "0.28.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "923ded50f602b3007e5e63e3f094c479d9c8a9b42d7f4034e4afe456aa48bfd2"
++checksum = "b9f7720b74ed28ca77f90769a71fd8c637a0137f6fae4ae947e1050229cff57f"
 +dependencies = [
 + "bindgen",
 + "cc",
 + "cmake",
 + "dunce",
 + "fs_extra",
-+ "paste",
 +]
 +
  [[package]]
  name = "aws-runtime"
  version = "1.2.0"
-@@ -458,7 +451,7 @@ dependencies = [
+@@ -461,7 +452,7 @@ dependencies = [
   "bytes",
   "fastrand",
   "hex",
@@ -162,17 +105,17 @@ index 99cec70b..9a81bdb1 100644
 + "hmac",
   "http 0.2.12",
   "http-body 0.4.6",
-  "lru",
-@@ -600,7 +593,7 @@ dependencies = [
+  "lru 0.12.5",
+@@ -603,7 +594,7 @@ dependencies = [
   "crypto-bigint 0.5.5",
   "form_urlencoded",
   "hex",
 - "hmac 0.12.1",
 + "hmac",
   "http 0.2.12",
-  "http 1.1.0",
+  "http 1.2.0",
   "once_cell",
-@@ -866,6 +859,29 @@ dependencies = [
+@@ -869,6 +860,29 @@ dependencies = [
   "serde",
  ]
  
@@ -182,7 +125,7 @@ index 99cec70b..9a81bdb1 100644
 +source = "registry+https://github.com/rust-lang/crates.io-index"
 +checksum = "271383c67ccabffb7381723dea0672a673f292304fcb45c01cc648c7a8d58088"
 +dependencies = [
-+ "bitflags 2.6.0",
++ "bitflags 2.9.0",
 + "cexpr",
 + "clang-sys",
 + "itertools 0.12.1",
@@ -195,14 +138,14 @@ index 99cec70b..9a81bdb1 100644
 + "regex",
 + "rustc-hash 1.1.0",
 + "shlex",
-+ "syn 2.0.86",
++ "syn 2.0.99",
 + "which",
 +]
 +
  [[package]]
  name = "bitflags"
  version = "1.3.2"
-@@ -884,15 +900,6 @@ version = "2.3.0"
+@@ -887,15 +901,6 @@ version = "2.3.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "7c12d1856e42f0d817a835fe55853957c85c8c8a470114029143d3f12671446e"
  
@@ -218,8 +161,8 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "block-buffer"
  version = "0.10.4"
-@@ -1040,6 +1047,15 @@ dependencies = [
-  "thiserror",
+@@ -1041,6 +1046,15 @@ dependencies = [
+  "thiserror 2.0.12",
  ]
  
 +[[package]]
@@ -228,13 +171,13 @@ index 99cec70b..9a81bdb1 100644
 +source = "registry+https://github.com/rust-lang/crates.io-index"
 +checksum = "6fac387a98bb7c37292057cffc56d62ecb629900026402633ae9160df93a8766"
 +dependencies = [
-+ "nom",
++ "nom 7.1.3",
 +]
 +
  [[package]]
  name = "cfg-expr"
  version = "0.15.8"
-@@ -1089,11 +1105,23 @@ dependencies = [
+@@ -1090,11 +1104,23 @@ dependencies = [
  
  [[package]]
  name = "cipher"
@@ -261,15 +204,15 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -1142,6 +1170,15 @@ version = "0.4.3"
+@@ -1143,6 +1169,15 @@ version = "0.4.3"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "4bfbf56724aa9eca8afa4fcfadeb479e722935bb2a0900c2d37e0cc477af0688"
  
 +[[package]]
 +name = "cmake"
-+version = "0.1.52"
++version = "0.1.54"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "c682c223677e0e5b6b7f63a64b9351844c3f1b1678a68b7ee617e30fb082620e"
++checksum = "e7caa3f9de89ddbe2c607f4101924c5abec803763ae9534e4f4d7d8f84aa81f0"
 +dependencies = [
 + "cc",
 +]
@@ -277,7 +220,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "color-name"
  version = "1.1.0"
-@@ -1231,6 +1268,16 @@ dependencies = [
+@@ -1233,6 +1268,16 @@ dependencies = [
   "libc",
  ]
  
@@ -294,7 +237,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "core-foundation-sys"
  version = "0.8.7"
-@@ -1330,16 +1377,6 @@ dependencies = [
+@@ -1332,16 +1377,6 @@ dependencies = [
   "typenum",
  ]
  
@@ -311,7 +254,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "csound"
  version = "0.1.8"
-@@ -1364,9 +1401,9 @@ dependencies = [
+@@ -1366,9 +1401,9 @@ dependencies = [
  
  [[package]]
  name = "ctr"
@@ -323,7 +266,16 @@ index 99cec70b..9a81bdb1 100644
  dependencies = [
   "cipher",
  ]
-@@ -1497,6 +1534,17 @@ dependencies = [
+@@ -1434,7 +1469,7 @@ dependencies = [
+  "iso8601",
+  "lazy_static",
+  "num-traits",
+- "quick-xml",
++ "quick-xml 0.37.2",
+  "regex",
+  "serde",
+  "serde_path_to_error",
+@@ -1499,6 +1534,17 @@ dependencies = [
   "zeroize",
  ]
  
@@ -341,7 +293,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "deranged"
  version = "0.3.11"
-@@ -1508,27 +1556,50 @@ dependencies = [
+@@ -1510,27 +1556,50 @@ dependencies = [
  ]
  
  [[package]]
@@ -369,7 +321,7 @@ index 99cec70b..9a81bdb1 100644
 + "darling",
 + "proc-macro2",
 + "quote",
-+ "syn 2.0.86",
++ "syn 2.0.99",
 +]
 +
 +[[package]]
@@ -379,7 +331,7 @@ index 99cec70b..9a81bdb1 100644
 +checksum = "ab63b0e2bf4d5928aff72e83a7dace85d7bba5fe12dcc3c5a572d78caffd3f3c"
 +dependencies = [
 + "derive_builder_core",
-+ "syn 2.0.86",
++ "syn 2.0.99",
  ]
  
 +[[package]]
@@ -400,7 +352,7 @@ index 99cec70b..9a81bdb1 100644
   "crypto-common",
   "subtle",
  ]
-@@ -1545,6 +1616,12 @@ dependencies = [
+@@ -1567,6 +1636,12 @@ dependencies = [
   "rgb",
  ]
  
@@ -412,8 +364,8 @@ index 99cec70b..9a81bdb1 100644
 +
  [[package]]
  name = "ebml-iterable"
- version = "0.6.2"
-@@ -1592,10 +1669,10 @@ version = "0.14.8"
+ version = "0.6.3"
+@@ -1614,10 +1689,10 @@ version = "0.14.8"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "413301934810f597c1d19ca71c8710e99a3f1ba28a0d2ebc01551a2daeea3c5c"
  dependencies = [
@@ -426,7 +378,7 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -1604,7 +1681,7 @@ version = "1.5.3"
+@@ -1626,7 +1701,7 @@ version = "1.5.3"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "91cff35c70bba8a626e3185d8cd48cc11b5437e1a5bcd15b9b5fa3c64b6dfee7"
  dependencies = [
@@ -435,7 +387,7 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -1621,12 +1698,12 @@ checksum = "e7bb888ab5300a19b8e5bceef25ac745ad065f3c9f7efc6de1b91958110891d3"
+@@ -1643,12 +1718,12 @@ checksum = "e7bb888ab5300a19b8e5bceef25ac745ad065f3c9f7efc6de1b91958110891d3"
  dependencies = [
   "base16ct",
   "crypto-bigint 0.4.9",
@@ -448,10 +400,10 @@ index 99cec70b..9a81bdb1 100644
   "group",
 - "pkcs8",
 + "pkcs8 0.9.0",
-  "rand_core",
+  "rand_core 0.6.4",
   "sec1",
   "subtle",
-@@ -1834,6 +1911,12 @@ dependencies = [
+@@ -1856,6 +1931,12 @@ dependencies = [
   "autocfg",
  ]
  
@@ -464,7 +416,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "fst"
  version = "0.4.7"
-@@ -1911,6 +1994,12 @@ version = "0.3.31"
+@@ -1933,6 +2014,12 @@ version = "0.3.31"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "f90f7dce0722e95104fcb095585910c0977252f286e354b5e3bd38902cd99988"
  
@@ -477,7 +429,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "futures-util"
  version = "0.3.31"
-@@ -2175,6 +2264,24 @@ dependencies = [
+@@ -2209,6 +2296,24 @@ dependencies = [
   "system-deps 7.0.3",
  ]
  
@@ -494,15 +446,33 @@ index 99cec70b..9a81bdb1 100644
 + "nonzero_ext",
 + "parking_lot",
 + "portable-atomic",
-+ "rand",
++ "rand 0.8.5",
 + "smallvec",
 + "spinning_top",
 +]
 +
  [[package]]
  name = "graphene-rs"
- version = "0.20.5"
-@@ -3725,21 +3832,20 @@ checksum = "7f24254aa9a54b5c858eaee2f5bccdb46aaf0e486a595ed5fd8f86ba55232a70"
+ version = "0.20.9"
+@@ -2488,7 +2593,7 @@ dependencies = [
+  "gstreamer-video",
+  "m3u8-rs",
+  "once_cell",
+- "quick-xml",
++ "quick-xml 0.37.2",
+  "serde",
+ ]
+ 
+@@ -2680,7 +2785,7 @@ dependencies = [
+  "gstreamer-video",
+  "libloading",
+  "once_cell",
+- "quick-xml",
++ "quick-xml 0.37.2",
+  "smallvec",
+  "thiserror 2.0.12",
+ ]
+@@ -3763,21 +3868,20 @@ checksum = "7f24254aa9a54b5c858eaee2f5bccdb46aaf0e486a595ed5fd8f86ba55232a70"
  
  [[package]]
  name = "hmac"
@@ -531,7 +501,7 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -3885,18 +3991,24 @@ dependencies = [
+@@ -3923,18 +4027,24 @@ dependencies = [
  ]
  
  [[package]]
@@ -547,11 +517,11 @@ index 99cec70b..9a81bdb1 100644
 - "futures",
 - "headers 0.3.9",
 - "http 0.2.12",
-- "hyper 0.14.31",
+- "hyper 0.14.32",
 + "futures-util",
 + "headers 0.4.0",
-+ "http 1.1.0",
-+ "hyper 1.5.0",
++ "http 1.2.0",
++ "hyper 1.6.0",
 + "hyper-rustls 0.26.0",
 + "hyper-util",
 + "pin-project-lite",
@@ -563,8 +533,8 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -3910,11 +4022,30 @@ dependencies = [
-  "hyper 0.14.31",
+@@ -3948,11 +4058,30 @@ dependencies = [
+  "hyper 0.14.32",
   "log",
   "rustls 0.21.12",
 - "rustls-native-certs",
@@ -580,8 +550,8 @@ index 99cec70b..9a81bdb1 100644
 +checksum = "a0bea761b46ae2b24eb4aef630d8d1c398157b6fc29e6350ecf090a0b70c952c"
 +dependencies = [
 + "futures-util",
-+ "http 1.1.0",
-+ "hyper 1.5.0",
++ "http 1.2.0",
++ "hyper 1.6.0",
 + "hyper-util",
 + "log",
 + "rustls 0.22.4",
@@ -594,18 +564,18 @@ index 99cec70b..9a81bdb1 100644
 +
  [[package]]
  name = "hyper-rustls"
- version = "0.27.3"
-@@ -3925,7 +4056,9 @@ dependencies = [
-  "http 1.1.0",
-  "hyper 1.5.0",
+ version = "0.27.5"
+@@ -3963,7 +4092,9 @@ dependencies = [
+  "http 1.2.0",
+  "hyper 1.6.0",
   "hyper-util",
 + "log",
-  "rustls 0.23.16",
+  "rustls 0.23.23",
 + "rustls-native-certs 0.8.1",
   "rustls-pki-types",
   "tokio",
-  "tokio-rustls 0.26.0",
-@@ -4014,7 +4147,7 @@ dependencies = [
+  "tokio-rustls 0.26.2",
+@@ -4052,7 +4183,7 @@ dependencies = [
   "iana-time-zone-haiku",
   "js-sys",
   "wasm-bindgen",
@@ -614,15 +584,15 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -4104,6 +4237,15 @@ dependencies = [
+@@ -4261,6 +4392,15 @@ dependencies = [
   "serde",
  ]
  
 +[[package]]
 +name = "inout"
-+version = "0.1.3"
++version = "0.1.4"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "a0c10553d664a4d0bcff9f4215d0aac67a639cc68ef660840afe309b807bc9f5"
++checksum = "879f10e63c20629ecabbb64a8010319738c66a5cd0c29b02d63d272b03751d01"
 +dependencies = [
 + "generic-array",
 +]
@@ -630,7 +600,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "interpolate_name"
  version = "0.2.4"
-@@ -4214,6 +4356,15 @@ name = "lazy_static"
+@@ -4372,6 +4512,15 @@ name = "lazy_static"
  version = "1.5.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "bbd2bcb4c963f2ddae06a2efc7e9f3591312473c50c6685e1f298068316e66fe"
@@ -646,7 +616,7 @@ index 99cec70b..9a81bdb1 100644
  
  [[package]]
  name = "lewton"
-@@ -4222,7 +4373,6 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -4380,7 +4529,6 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "777b48df9aaab155475a83a7df3070395ea1ac6902f5cd062b8f2b028075c030"
  dependencies = [
   "byteorder",
@@ -654,7 +624,7 @@ index 99cec70b..9a81bdb1 100644
   "tinyvec",
  ]
  
-@@ -4261,86 +4411,119 @@ checksum = "8355be11b20d696c8f18f6cc018c4e372165b1fa8126cef092399c9951984ffa"
+@@ -4418,108 +4566,141 @@ checksum = "8355be11b20d696c8f18f6cc018c4e372165b1fa8126cef092399c9951984ffa"
  
  [[package]]
  name = "librespot-audio"
@@ -671,13 +641,13 @@ index 99cec70b..9a81bdb1 100644
 + "ctr",
   "futures-util",
 + "http-body-util",
-+ "hyper 1.5.0",
++ "hyper 1.6.0",
 + "hyper-util",
   "librespot-core",
   "log",
 + "parking_lot",
   "tempfile",
-+ "thiserror",
++ "thiserror 1.0.69",
   "tokio",
  ]
  
@@ -702,14 +672,14 @@ index 99cec70b..9a81bdb1 100644
 - "http 0.2.12",
 + "governor",
 + "hmac",
-+ "http 1.1.0",
++ "http 1.2.0",
 + "http-body-util",
   "httparse",
-- "hyper 0.14.31",
+- "hyper 0.14.32",
 - "hyper-proxy",
-+ "hyper 1.5.0",
++ "hyper 1.6.0",
 + "hyper-proxy2",
-+ "hyper-rustls 0.27.3",
++ "hyper-rustls 0.27.5",
 + "hyper-util",
 + "librespot-oauth",
   "librespot-protocol",
@@ -726,7 +696,7 @@ index 99cec70b..9a81bdb1 100644
   "priority-queue",
   "protobuf",
 + "quick-xml 0.36.2",
-  "rand",
+  "rand 0.8.5",
 + "rsa",
   "serde",
   "serde_json",
@@ -734,7 +704,7 @@ index 99cec70b..9a81bdb1 100644
 + "sha1",
   "shannon",
 + "sysinfo",
-  "thiserror",
+  "thiserror 1.0.69",
 + "time",
   "tokio",
   "tokio-stream",
@@ -763,7 +733,7 @@ index 99cec70b..9a81bdb1 100644
   "protobuf",
 + "serde",
 + "serde_json",
-+ "thiserror",
++ "thiserror 1.0.69",
 + "uuid",
  ]
  
@@ -781,9 +751,12 @@ index 99cec70b..9a81bdb1 100644
 - "futures-util",
 - "lewton",
 - "librespot-audio",
-+ "log",
+- "librespot-core",
+- "librespot-metadata",
+  "log",
+- "ogg",
 + "oauth2",
-+ "thiserror",
++ "thiserror 1.0.69",
 + "url",
 +]
 +
@@ -795,18 +768,19 @@ index 99cec70b..9a81bdb1 100644
 +dependencies = [
 + "futures-util",
 + "librespot-audio",
-  "librespot-core",
-  "librespot-metadata",
-  "log",
-@@ -4349,20 +4532,20 @@ dependencies = [
-  "rand",
++ "librespot-core",
++ "librespot-metadata",
++ "log",
++ "ogg",
+  "parking_lot",
+  "rand 0.8.5",
   "rand_distr",
   "shell-words",
 + "symphonia",
-  "thiserror",
+  "thiserror 1.0.69",
   "tokio",
 - "zerocopy 0.6.6",
-+ "zerocopy",
++ "zerocopy 0.7.35",
  ]
  
  [[package]]
@@ -824,7 +798,7 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -4496,7 +4679,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -4674,7 +4855,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "d89e7ee0cfbedfc4da3340218492196241d89eefb6dab27de5df917a6d2e78cf"
  dependencies = [
   "cfg-if",
@@ -833,7 +807,7 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -4624,7 +4807,7 @@ dependencies = [
+@@ -4801,7 +4982,7 @@ dependencies = [
   "openssl-probe",
   "openssl-sys",
   "schannel",
@@ -842,7 +816,7 @@ index 99cec70b..9a81bdb1 100644
   "security-framework-sys",
   "tempfile",
  ]
-@@ -4657,6 +4840,12 @@ dependencies = [
+@@ -4834,6 +5015,12 @@ dependencies = [
   "rustfft",
  ]
  
@@ -855,8 +829,8 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "nom"
  version = "7.1.3"
-@@ -4667,12 +4856,27 @@ dependencies = [
-  "minimal-lexical",
+@@ -4853,12 +5040,27 @@ dependencies = [
+  "memchr",
  ]
  
 +[[package]]
@@ -883,8 +857,8 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "nu-ansi-term"
  version = "0.46.0"
-@@ -4694,6 +4898,23 @@ dependencies = [
-  "rand",
+@@ -4880,6 +5082,23 @@ dependencies = [
+  "rand 0.8.5",
  ]
  
 +[[package]]
@@ -899,7 +873,7 @@ index 99cec70b..9a81bdb1 100644
 + "num-integer",
 + "num-iter",
 + "num-traits",
-+ "rand",
++ "rand 0.8.5",
 + "smallvec",
 + "zeroize",
 +]
@@ -907,7 +881,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "num-complex"
  version = "0.4.6"
-@@ -4729,6 +4950,17 @@ dependencies = [
+@@ -4915,6 +5134,17 @@ dependencies = [
   "num-traits",
  ]
  
@@ -925,7 +899,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "num-rational"
  version = "0.4.2"
-@@ -4761,6 +4993,35 @@ dependencies = [
+@@ -4947,6 +5177,35 @@ dependencies = [
   "libc",
  ]
  
@@ -946,36 +920,36 @@ index 99cec70b..9a81bdb1 100644
 +dependencies = [
 + "base64 0.13.1",
 + "chrono",
-+ "getrandom",
++ "getrandom 0.2.15",
 + "http 0.2.12",
-+ "rand",
++ "rand 0.8.5",
 + "reqwest 0.11.27",
 + "serde",
 + "serde_json",
 + "serde_path_to_error",
 + "sha2",
-+ "thiserror",
++ "thiserror 1.0.69",
 + "url",
 +]
 +
  [[package]]
  name = "object"
- version = "0.36.5"
-@@ -4772,9 +5033,9 @@ dependencies = [
+ version = "0.36.7"
+@@ -4958,9 +5217,9 @@ dependencies = [
  
  [[package]]
  name = "ogg"
 -version = "0.8.0"
-+version = "0.9.1"
++version = "0.9.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "6951b4e8bf21c8193da321bcce9c9dd2e13c858fe078bf9054a288b419ae5d6e"
-+checksum = "5477016638150530ba21dec7caac835b29ef69b20865751d2973fce6be386cf1"
++checksum = "fdab8dcd8d4052eaacaf8fb07a3ccd9a6e26efadb42878a413c68fc4af1dee2b"
  dependencies = [
   "byteorder",
  ]
-@@ -4785,12 +5046,6 @@ version = "1.20.2"
+@@ -4971,12 +5230,6 @@ version = "1.20.3"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "1261fe7e33c73b354eab43b1273a57c8f967d0391e80353e51f764ac02cf6775"
+ checksum = "945462a4b81e43c4e3ba96bd7b49d834c6f61198356aa858733bc4acf3cbe62e"
  
 -[[package]]
 -name = "opaque-debug"
@@ -985,8 +959,8 @@ index 99cec70b..9a81bdb1 100644
 -
  [[package]]
  name = "openssl"
- version = "0.10.68"
-@@ -5002,12 +5257,12 @@ dependencies = [
+ version = "0.10.71"
+@@ -5188,12 +5441,12 @@ dependencies = [
  
  [[package]]
  name = "pbkdf2"
@@ -1003,7 +977,7 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -5020,6 +5275,15 @@ dependencies = [
+@@ -5206,6 +5459,15 @@ dependencies = [
   "serde",
  ]
  
@@ -1019,7 +993,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "percent-encoding"
  version = "2.3.1"
-@@ -5068,14 +5332,35 @@ version = "0.1.0"
+@@ -5254,14 +5516,35 @@ version = "0.1.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "8b870d8c151b6f2fb93e84a13146138f05d02ed11c7e7c54f8826aaaf7c9f184"
  
@@ -1057,67 +1031,58 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -5118,6 +5403,12 @@ dependencies = [
+@@ -5304,6 +5587,12 @@ dependencies = [
   "windows-sys 0.59.0",
  ]
  
 +[[package]]
 +name = "portable-atomic"
-+version = "1.10.0"
++version = "1.11.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "280dc24453071f1b63954171985a0b0d30058d287960968b9b2aca264c8d4ee6"
++checksum = "350e9b48cbc6b0e028b0473b114454c6316e57336ee184ceab6e53f72c178b3e"
 +
  [[package]]
  name = "powerfmt"
  version = "0.2.0"
-@@ -5130,7 +5421,7 @@ version = "0.2.20"
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "77957b295656769bb8ad2b6a6b09d897d94f05c41b069aede1fcdaa675eaea04"
- dependencies = [
-- "zerocopy 0.7.35",
-+ "zerocopy",
- ]
- 
- [[package]]
-@@ -5164,12 +5455,13 @@ dependencies = [
+@@ -5350,12 +5639,13 @@ dependencies = [
  
  [[package]]
  name = "priority-queue"
 -version = "1.4.0"
-+version = "2.1.1"
++version = "2.3.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "a0bda9164fe05bc9225752d54aae413343c36f684380005398a6a8fde95fe785"
-+checksum = "714c75db297bc88a63783ffc6ab9f830698a6705aa0201416931759ef4c8183d"
++checksum = "ef08705fa1589a1a59aa924ad77d14722cb0cd97b67dd5004ed5f4a4873fce8d"
  dependencies = [
   "autocfg",
 - "indexmap 1.9.3",
 + "equivalent",
-+ "indexmap 2.6.0",
++ "indexmap 2.7.1",
  ]
  
  [[package]]
-@@ -5288,27 +5580,53 @@ dependencies = [
+@@ -5474,27 +5764,53 @@ dependencies = [
  
  [[package]]
  name = "protobuf"
 -version = "2.28.0"
-+version = "3.7.1"
++version = "3.7.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "106dd99e98437432fed6519dedecfade6a06a73bb7b2a1e019fdd2bee5778d94"
-+checksum = "a3a7c64d9bf75b1b8d981124c14c179074e8caa7dfe7b6a12e6222ddcd0c8f72"
++checksum = "d65a1d4ddae7d8b5de68153b48f6aa3bba8cb002b243dbdbc55a5afbc98f99f4"
 +dependencies = [
 + "once_cell",
 + "protobuf-support",
-+ "thiserror",
++ "thiserror 1.0.69",
 +]
  
  [[package]]
  name = "protobuf-codegen"
 -version = "2.28.0"
-+version = "3.7.1"
++version = "3.7.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "033460afb75cf755fcfc16dfaed20b86468082a2ea24e05ac35ab4a099a017d6"
-+checksum = "e26b833f144769a30e04b1db0146b2aaa53fd2fd83acf10a6b5f996606c18144"
++checksum = "5d3976825c0014bbd2f3b34f0001876604fe87e0c86cd8fa54251530f1544ace"
  dependencies = [
 + "anyhow",
 + "once_cell",
@@ -1125,66 +1090,83 @@ index 99cec70b..9a81bdb1 100644
 + "protobuf-parse",
 + "regex",
 + "tempfile",
-+ "thiserror",
++ "thiserror 1.0.69",
  ]
  
  [[package]]
 -name = "protobuf-codegen-pure"
 -version = "2.28.0"
 +name = "protobuf-parse"
-+version = "3.7.1"
++version = "3.7.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "95a29399fc94bcd3eeaa951c715f7bea69409b2445356b00519740bcd6ddd865"
-+checksum = "322330e133eab455718444b4e033ebfac7c6528972c784fcde28d2cc783c6257"
++checksum = "b4aeaa1f2460f1d348eeaeed86aea999ce98c1bded6f089ff8514c9d9dbdc973"
  dependencies = [
 + "anyhow",
-+ "indexmap 2.6.0",
++ "indexmap 2.7.1",
 + "log",
   "protobuf",
 - "protobuf-codegen",
 + "protobuf-support",
 + "tempfile",
-+ "thiserror",
++ "thiserror 1.0.69",
 + "which",
 +]
 +
 +[[package]]
 +name = "protobuf-support"
-+version = "3.7.1"
++version = "3.7.2"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "b088fd20b938a875ea00843b6faf48579462630015c3788d397ad6a786663252"
++checksum = "3e36c2f31e0a47f9280fb347ef5e461ffcd2c52dd520d8e216b52f93b0b0d7d6"
 +dependencies = [
-+ "thiserror",
++ "thiserror 1.0.69",
+ ]
+ 
+ [[package]]
+@@ -5513,6 +5829,16 @@ dependencies = [
+  "psl-types",
  ]
  
++[[package]]
++name = "quick-xml"
++version = "0.36.2"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "f7649a7b4df05aed9ea7ec6f628c67c9953a43869b8bc50929569b2999d443fe"
++dependencies = [
++ "memchr",
++ "serde",
++]
++
  [[package]]
-@@ -5357,7 +5675,7 @@ dependencies = [
+ name = "quick-xml"
+ version = "0.37.2"
+@@ -5533,7 +5859,7 @@ dependencies = [
   "pin-project-lite",
   "quinn-proto",
   "quinn-udp",
 - "rustc-hash",
-+ "rustc-hash 2.0.0",
-  "rustls 0.23.16",
++ "rustc-hash 2.1.1",
+  "rustls 0.23.23",
   "socket2",
-  "thiserror",
-@@ -5374,7 +5692,7 @@ dependencies = [
-  "bytes",
-  "rand",
+  "thiserror 2.0.12",
+@@ -5551,7 +5877,7 @@ dependencies = [
+  "getrandom 0.2.15",
+  "rand 0.8.5",
   "ring",
 - "rustc-hash",
-+ "rustc-hash 2.0.0",
-  "rustls 0.23.16",
++ "rustc-hash 2.1.1",
+  "rustls 0.23.23",
+  "rustls-pki-types",
   "slab",
-  "thiserror",
-@@ -5603,6 +5921,7 @@ dependencies = [
+@@ -5812,6 +6138,7 @@ dependencies = [
   "http 0.2.12",
   "http-body 0.4.6",
-  "hyper 0.14.31",
+  "hyper 0.14.32",
 + "hyper-rustls 0.24.2",
   "hyper-tls 0.5.0",
   "ipnet",
   "js-sys",
-@@ -5612,6 +5931,7 @@ dependencies = [
+@@ -5821,6 +6148,7 @@ dependencies = [
   "once_cell",
   "percent-encoding",
   "pin-project-lite",
@@ -1192,7 +1174,7 @@ index 99cec70b..9a81bdb1 100644
   "rustls-pemfile 1.0.4",
   "serde",
   "serde_json",
-@@ -5620,11 +5940,13 @@ dependencies = [
+@@ -5829,11 +6157,13 @@ dependencies = [
   "system-configuration 0.5.1",
   "tokio",
   "tokio-native-tls",
@@ -1206,7 +1188,7 @@ index 99cec70b..9a81bdb1 100644
   "winreg",
  ]
  
-@@ -5682,7 +6004,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -5892,7 +6222,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "7743f17af12fa0b03b803ba12cd6a8d9483a587e89c69445e3909655c0b9fabb"
  dependencies = [
   "crypto-bigint 0.4.9",
@@ -1215,15 +1197,15 @@ index 99cec70b..9a81bdb1 100644
   "zeroize",
  ]
  
-@@ -5710,6 +6032,26 @@ dependencies = [
+@@ -5919,6 +6249,26 @@ dependencies = [
   "windows-sys 0.52.0",
  ]
  
 +[[package]]
 +name = "rsa"
-+version = "0.9.7"
++version = "0.9.8"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "47c75d7c5c6b673e58bf54d8544a9f432e3a925b0e80f7cd3602ab5c50c55519"
++checksum = "78928ac1ed176a5ca1d17e578a1825f3d81ca54cf41053a592584b020cfd691b"
 +dependencies = [
 + "const-oid",
 + "digest",
@@ -1232,7 +1214,7 @@ index 99cec70b..9a81bdb1 100644
 + "num-traits",
 + "pkcs1",
 + "pkcs8 0.10.2",
-+ "rand_core",
++ "rand_core 0.6.4",
 + "signature 2.2.0",
 + "spki 0.7.3",
 + "subtle",
@@ -1242,7 +1224,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "rtcp-types"
  version = "0.1.0"
-@@ -5759,6 +6101,12 @@ version = "0.1.24"
+@@ -5968,6 +6318,12 @@ version = "0.1.24"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "719b953e2095829ee67db738b3bfa9fa368c94900df327b3f07fe6e794d2fe1f"
  
@@ -1254,8 +1236,8 @@ index 99cec70b..9a81bdb1 100644
 +
  [[package]]
  name = "rustc-hash"
- version = "2.0.0"
-@@ -5823,12 +6171,28 @@ dependencies = [
+ version = "2.1.1"
+@@ -6032,12 +6388,28 @@ dependencies = [
   "sct",
  ]
  
@@ -1275,16 +1257,16 @@ index 99cec70b..9a81bdb1 100644
 +
  [[package]]
  name = "rustls"
- version = "0.23.16"
+ version = "0.23.23"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "eee87ff5d9b36712a58574e12e9f0ea80f915a5b0ac518d322b24a465617925e"
+ checksum = "47796c98c480fce5406ef69d1c76378375492c3b0a0de587be0c1d9feb12f395"
  dependencies = [
 + "aws-lc-rs",
 + "log",
   "once_cell",
   "ring",
   "rustls-pki-types",
-@@ -5846,7 +6210,32 @@ dependencies = [
+@@ -6055,7 +6427,32 @@ dependencies = [
   "openssl-probe",
   "rustls-pemfile 1.0.4",
   "schannel",
@@ -1314,11 +1296,11 @@ index 99cec70b..9a81bdb1 100644
 + "openssl-probe",
 + "rustls-pki-types",
 + "schannel",
-+ "security-framework 3.1.0",
++ "security-framework 3.2.0",
  ]
  
  [[package]]
-@@ -5889,11 +6278,18 @@ version = "0.102.8"
+@@ -6101,6 +6498,7 @@ version = "0.102.8"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "64ca1bc8749bd4cf37b5ce386cc146580777b4e8572c7b97baf22c83f444bee9"
  dependencies = [
@@ -1326,18 +1308,7 @@ index 99cec70b..9a81bdb1 100644
   "ring",
   "rustls-pki-types",
   "untrusted",
- ]
- 
-+[[package]]
-+name = "rustversion"
-+version = "1.0.19"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "f7c45b9784283f1b2e7fb61b42047c2fd678ef0960d4f6f1eba131594cc369d4"
-+
- [[package]]
- name = "ryu"
- version = "1.0.18"
-@@ -5972,9 +6368,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -6190,9 +6588,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "3be24c1842290c45df0a7bf069e0c268a747ad05a192f2fd7dcfdbc1cba40928"
  dependencies = [
   "base16ct",
@@ -1349,10 +1320,10 @@ index 99cec70b..9a81bdb1 100644
   "subtle",
   "zeroize",
  ]
-@@ -5986,7 +6382,20 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -6204,7 +6602,20 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "897b2245f0b511c87893af39b033e5ca9cce68824c4d7e7630b5a1d339658d02"
  dependencies = [
-  "bitflags 2.6.0",
+  "bitflags 2.9.0",
 - "core-foundation",
 + "core-foundation 0.9.4",
 + "core-foundation-sys",
@@ -1362,29 +1333,17 @@ index 99cec70b..9a81bdb1 100644
 +
 +[[package]]
 +name = "security-framework"
-+version = "3.1.0"
++version = "3.2.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "81d3f8c9bfcc3cbb6b0179eb57042d75b1582bdc65c3cb95f3fa999509c03cbc"
++checksum = "271720403f46ca04f7ba6f55d438f8bd878d6b8ca0a1046e8228c4145bcbb316"
 +dependencies = [
-+ "bitflags 2.6.0",
++ "bitflags 2.9.0",
 + "core-foundation 0.10.0",
   "core-foundation-sys",
   "libc",
   "security-framework-sys",
-@@ -5994,9 +6403,9 @@ dependencies = [
- 
- [[package]]
- name = "security-framework-sys"
--version = "2.12.0"
-+version = "2.13.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "ea4a292869320c0272d7bc55a5a6aafaff59b4f63404a003887b679a2e05b4b6"
-+checksum = "1863fd3768cd83c56a7f60faa4dc0d403f1b6df0a38c3c25f44b7894e45370d5"
- dependencies = [
-  "core-foundation-sys",
-  "libc",
-@@ -6135,19 +6544,6 @@ dependencies = [
-  "syn 2.0.86",
+@@ -6353,19 +6764,6 @@ dependencies = [
+  "syn 2.0.99",
  ]
  
 -[[package]]
@@ -1403,7 +1362,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "sha1"
  version = "0.10.6"
-@@ -6156,7 +6552,7 @@ checksum = "e3bf829a2d51ab4a5ddf1352d8470c140cadc8301b2ae1789db023f01cedd6ba"
+@@ -6374,7 +6772,7 @@ checksum = "e3bf829a2d51ab4a5ddf1352d8470c140cadc8301b2ae1789db023f01cedd6ba"
  dependencies = [
   "cfg-if",
   "cpufeatures",
@@ -1412,7 +1371,7 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -6167,7 +6563,7 @@ checksum = "793db75ad2bcafc3ffa7c68b215fee268f537982cd901d132f89c6343f3a3dc8"
+@@ -6385,7 +6783,7 @@ checksum = "793db75ad2bcafc3ffa7c68b215fee268f537982cd901d132f89c6343f3a3dc8"
  dependencies = [
   "cfg-if",
   "cpufeatures",
@@ -1421,13 +1380,13 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -6225,7 +6621,17 @@ version = "1.6.4"
+@@ -6443,7 +6841,17 @@ version = "1.6.4"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "74233d3b3b2f6d4b006dc19dee745e73e2a6bfb6f93607cd3b02bd5b00797d7c"
  dependencies = [
 - "digest 0.10.7",
 + "digest",
-+ "rand_core",
++ "rand_core 0.6.4",
 +]
 +
 +[[package]]
@@ -1437,10 +1396,10 @@ index 99cec70b..9a81bdb1 100644
 +checksum = "77549399552de45a898a580c1b41d445bf730df867cc44e6c0233bbc4b8329de"
 +dependencies = [
 + "digest",
-  "rand_core",
+  "rand_core 0.6.4",
  ]
  
-@@ -6296,6 +6702,15 @@ dependencies = [
+@@ -6514,6 +6922,15 @@ dependencies = [
   "lock_api",
  ]
  
@@ -1456,7 +1415,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "spki"
  version = "0.6.0"
-@@ -6303,7 +6718,17 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -6521,7 +6938,17 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "67cf02bbac7a337dc36e4f5a693db6c21e7863f45070f7064577eb4367a3212b"
  dependencies = [
   "base64ct",
@@ -1475,7 +1434,7 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -6345,6 +6770,90 @@ version = "2.6.1"
+@@ -6569,6 +6996,90 @@ version = "2.6.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "13c2bddecc57b384dee18652358fb23172facb8a2c51ccc10d74c157bdea3292"
  
@@ -1566,8 +1525,8 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "syn"
  version = "1.0.109"
-@@ -6382,6 +6891,19 @@ dependencies = [
-  "futures-core",
+@@ -6617,6 +7128,19 @@ dependencies = [
+  "syn 2.0.99",
  ]
  
 +[[package]]
@@ -1586,7 +1545,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "system-configuration"
  version = "0.5.1"
-@@ -6389,7 +6911,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -6624,7 +7148,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "ba3a3adc5c275d719af8cb4272ea1c4a6d668a777f37e115f6d11ddbc1c8e0e7"
  dependencies = [
   "bitflags 1.3.2",
@@ -1595,16 +1554,16 @@ index 99cec70b..9a81bdb1 100644
   "system-configuration-sys 0.5.0",
  ]
  
-@@ -6400,7 +6922,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -6635,7 +7159,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "3c879d448e9d986b661742763247d3693ed13609438cf3d006f51f5368a5ba6b"
  dependencies = [
-  "bitflags 2.6.0",
+  "bitflags 2.9.0",
 - "core-foundation",
 + "core-foundation 0.9.4",
   "system-configuration-sys 0.6.0",
  ]
  
-@@ -6563,7 +7085,9 @@ checksum = "5dfd88e563464686c916c7e46e623e520ddc6d79fa6641390f2e3fa86e83e885"
+@@ -6819,7 +7343,9 @@ checksum = "35e7868883861bd0e56d9ac6efcaaca0d6d5d82a2a7ec8209ff492c07cf37b21"
  dependencies = [
   "deranged",
   "itoa",
@@ -1614,7 +1573,7 @@ index 99cec70b..9a81bdb1 100644
   "powerfmt",
   "serde",
   "time-core",
-@@ -6650,6 +7174,17 @@ dependencies = [
+@@ -6916,6 +7442,17 @@ dependencies = [
   "tokio",
  ]
  
@@ -1631,8 +1590,8 @@ index 99cec70b..9a81bdb1 100644
 +
  [[package]]
  name = "tokio-rustls"
- version = "0.26.0"
-@@ -6698,6 +7233,22 @@ dependencies = [
+ version = "0.26.2"
+@@ -6963,6 +7500,22 @@ dependencies = [
   "tungstenite 0.21.0",
  ]
  
@@ -1644,51 +1603,69 @@ index 99cec70b..9a81bdb1 100644
 +dependencies = [
 + "futures-util",
 + "log",
-+ "rustls 0.23.16",
++ "rustls 0.23.23",
 + "rustls-native-certs 0.8.1",
 + "rustls-pki-types",
 + "tokio",
-+ "tokio-rustls 0.26.0",
++ "tokio-rustls 0.26.2",
 + "tungstenite 0.24.0",
 +]
 +
  [[package]]
  name = "tokio-util"
- version = "0.7.12"
-@@ -6882,6 +7433,8 @@ dependencies = [
-  "log",
-  "native-tls",
-  "rand",
-+ "rustls 0.23.16",
+ version = "0.7.13"
+@@ -7154,6 +7707,26 @@ dependencies = [
+  "utf-8",
+ ]
+ 
++[[package]]
++name = "tungstenite"
++version = "0.24.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "18e5b8366ee7a95b16d32197d0b2604b43a0be89dc5fac9f8e96ccafbaedda8a"
++dependencies = [
++ "byteorder",
++ "bytes",
++ "data-encoding",
++ "http 1.2.0",
++ "httparse",
++ "log",
++ "rand 0.8.5",
++ "rustls 0.23.23",
 + "rustls-pki-types",
-  "sha1",
-  "thiserror",
-  "url",
-@@ -6948,6 +7501,7 @@ dependencies = [
++ "sha1",
++ "thiserror 1.0.69",
++ "utf-8",
++]
++
+ [[package]]
+ name = "tungstenite"
+ version = "0.26.2"
+@@ -7218,6 +7791,7 @@ dependencies = [
   "form_urlencoded",
-  "idna 0.5.0",
+  "idna",
   "percent-encoding",
 + "serde",
  ]
  
  [[package]]
-@@ -6984,6 +7538,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "f8c5f0a0af699448548ad1a2fbf920fb4bee257eae39953ba95cb84891a0446a"
+@@ -7266,6 +7840,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "e0f540e3240398cce6128b64ba83fdbdd86129c16a3aa1a3a252efd66eb3d587"
  dependencies = [
-  "getrandom",
-+ "rand",
+  "getrandom 0.3.1",
++ "rand 0.9.0",
  ]
  
  [[package]]
-@@ -7017,13 +7572,40 @@ checksum = "accd4ea62f7bb7a82fe23066fb0957d48ef677f6eeb8215f372f52e48bb32426"
+@@ -7299,13 +7874,40 @@ checksum = "accd4ea62f7bb7a82fe23066fb0957d48ef677f6eeb8215f372f52e48bb32426"
  
  [[package]]
  name = "vergen"
 -version = "3.2.0"
-+version = "9.0.2"
++version = "9.0.4"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "e7141e445af09c8919f1d5f8a20dae0b20c3b57a45dee0d5823c6ed5d237f15a"
-+checksum = "31f25fc8f8f05df455c7941e87f093ad22522a9ff33d7a027774815acf6f0639"
++checksum = "e0d2f179f8075b805a43a2a21728a46f0cc2921b3c58695b28fa8817e103cd9a"
  dependencies = [
 - "bitflags 1.3.2",
 - "chrono",
@@ -1702,9 +1679,9 @@ index 99cec70b..9a81bdb1 100644
 +
 +[[package]]
 +name = "vergen-gitcl"
-+version = "1.0.2"
++version = "1.0.5"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "0227006d09f98ab00ea69e9a5e055e676a813cfbed4232986176c86a6080b997"
++checksum = "b2f89d70a58a4506a6079cedf575c64cf51649ccbb4e02a63dac539b264b7711"
 +dependencies = [
 + "anyhow",
 + "derive_builder",
@@ -1716,9 +1693,9 @@ index 99cec70b..9a81bdb1 100644
 +
 +[[package]]
 +name = "vergen-lib"
-+version = "0.1.5"
++version = "0.1.6"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "c0c767e6751c09fc85cde58722cf2f1007e80e4c8d5a4321fc90d83dc54ca147"
++checksum = "9b07e6010c0f3e59fcb164e0163834597da68d1f864e2b8ca49f74de01e9c166"
 +dependencies = [
 + "anyhow",
 + "derive_builder",
@@ -1726,7 +1703,7 @@ index 99cec70b..9a81bdb1 100644
  ]
  
  [[package]]
-@@ -7190,12 +7772,40 @@ dependencies = [
+@@ -7495,12 +8097,40 @@ dependencies = [
   "ebml-iterable",
  ]
  
@@ -1767,7 +1744,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "winapi"
  version = "0.3.9"
-@@ -7227,6 +7837,16 @@ version = "0.4.0"
+@@ -7532,6 +8162,16 @@ version = "0.4.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "712e227841d057c1ee1cd2fb22fa7e5a5461ae8e48fa2ca79ec42cfc1931183f"
  
@@ -1784,7 +1761,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "windows-core"
  version = "0.52.0"
-@@ -7236,17 +7856,60 @@ dependencies = [
+@@ -7541,6 +8181,40 @@ dependencies = [
   "windows-targets 0.52.6",
  ]
  
@@ -1808,7 +1785,7 @@ index 99cec70b..9a81bdb1 100644
 +dependencies = [
 + "proc-macro2",
 + "quote",
-+ "syn 2.0.86",
++ "syn 2.0.99",
 +]
 +
 +[[package]]
@@ -1819,12 +1796,13 @@ index 99cec70b..9a81bdb1 100644
 +dependencies = [
 + "proc-macro2",
 + "quote",
-+ "syn 2.0.86",
++ "syn 2.0.99",
 +]
 +
  [[package]]
- name = "windows-registry"
- version = "0.2.0"
+ name = "windows-link"
+ version = "0.1.0"
+@@ -7553,11 +8227,20 @@ version = "0.2.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "e400001bb720a623c1c69032f8e3e4cf09984deec740f007dd2b03ec864804b0"
  dependencies = [
@@ -1846,7 +1824,7 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "windows-result"
  version = "0.2.0"
-@@ -7262,7 +7925,7 @@ version = "0.1.0"
+@@ -7573,7 +8256,7 @@ version = "0.1.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "4cd9b125c486025df0eabcb585e62173c6c9eddcec5d117d3b6e8c30e2ee4d10"
  dependencies = [
@@ -1855,8 +1833,8 @@ index 99cec70b..9a81bdb1 100644
   "windows-targets 0.52.6",
  ]
  
-@@ -7480,16 +8143,6 @@ dependencies = [
-  "time",
+@@ -7836,16 +8519,6 @@ dependencies = [
+  "synstructure",
  ]
  
 -[[package]]
@@ -1872,13 +1850,10 @@ index 99cec70b..9a81bdb1 100644
  [[package]]
  name = "zerocopy"
  version = "0.7.35"
-@@ -7497,18 +8150,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "1b9b4fd18abc82b8136838da5d50bae7bdea537c574d8dc1a34ed098d6c166f0"
- dependencies = [
-  "byteorder",
-- "zerocopy-derive 0.7.35",
--]
--
+@@ -7865,17 +8538,6 @@ dependencies = [
+  "zerocopy-derive 0.8.21",
+ ]
+ 
 -[[package]]
 -name = "zerocopy-derive"
 -version = "0.6.6"
@@ -1887,13 +1862,14 @@ index 99cec70b..9a81bdb1 100644
 -dependencies = [
 - "proc-macro2",
 - "quote",
-- "syn 2.0.86",
-+ "zerocopy-derive",
- ]
- 
+- "syn 2.0.99",
+-]
+-
  [[package]]
+ name = "zerocopy-derive"
+ version = "0.7.35"
 diff --git a/audio/spotify/Cargo.toml b/audio/spotify/Cargo.toml
-index 593115bf..1c635312 100644
+index 387785cd..b063b8ca 100644
 --- a/audio/spotify/Cargo.toml
 +++ b/audio/spotify/Cargo.toml
 @@ -11,9 +11,9 @@ rust-version.workspace = true
@@ -2204,10 +2180,10 @@ index 6f429682..932f5a9f 100644
          player.load(track, true, 0);
  
 diff --git a/docs/plugins/gst_plugins_cache.json b/docs/plugins/gst_plugins_cache.json
-index ac1f6425..bcc97f78 100644
+index 4e2a1361..73aba5b9 100644
 --- a/docs/plugins/gst_plugins_cache.json
 +++ b/docs/plugins/gst_plugins_cache.json
-@@ -11245,6 +11245,18 @@
+@@ -11472,6 +11472,18 @@
                      }
                  },
                  "properties": {
@@ -2227,5 +2203,5 @@ index ac1f6425..bcc97f78 100644
                          "blurb": "Spotify audio bitrate in kbit/s",
                          "conditionally-available": false,
 -- 
-2.47.0
+2.48.1
 
diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
index 06a6a2fef42c..c12726115dbd 100644
--- a/pkgs/development/libraries/gstreamer/rs/default.nix
+++ b/pkgs/development/libraries/gstreamer/rs/default.nix
@@ -34,6 +34,7 @@
   # Checks meson.is_cross_build(), so even canExecute isn't enough.
   enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform && plugins == null,
   hotdoc,
+  mopidy,
 }:
 
 let
@@ -282,13 +283,21 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  passthru.updateScript = nix-update-script {
-    # use numbered releases rather than gstreamer-* releases
-    # this matches upstream's recommendation: https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/issues/470#note_2202772
-    extraArgs = [
-      "--version-regex"
-      "([0-9.]+)"
-    ];
+  passthru = {
+    tests = {
+      # Applies patches.
+      # TODO: remove with 0.14
+      inherit mopidy;
+    };
+
+    updateScript = nix-update-script {
+      # use numbered releases rather than gstreamer-* releases
+      # this matches upstream's recommendation: https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/issues/470#note_2202772
+      extraArgs = [
+        "--version-regex"
+        "([0-9.]+)"
+      ];
+    };
   };
 
   meta = with lib; {
