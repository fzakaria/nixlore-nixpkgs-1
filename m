From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invidious: use new hash convention
Date: Mon, 19 Feb 2024 10:15:09 +0000
Message-ID: <289937.patch.4733c904cc83@nixpkgs.nixlore.dev>
In-Reply-To: <289937@nixpkgs.nixlore.dev>
References: <289937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289937/commits/4733c904cc831f5cd2fd95498b23a062520e9b5b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/invidious/default.nix   |  6 +++---
 pkgs/servers/invidious/lsquic.nix    | 14 +++++++-------
 pkgs/servers/invidious/shards.nix    | 26 +++++++++++++-------------
 pkgs/servers/invidious/update.sh     | 16 ++++++++--------
 pkgs/servers/invidious/versions.json |  8 ++++----
 pkgs/servers/invidious/videojs.nix   |  2 +-
 6 files changed, 36 insertions(+), 36 deletions(-)

diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
index 0b1cea5fd689..e6128e39562b 100644
--- a/pkgs/servers/invidious/default.nix
+++ b/pkgs/servers/invidious/default.nix
@@ -3,9 +3,9 @@ let
   # All versions, revisions, and checksums are stored in ./versions.json.
   # The update process is the following:
   #   * pick the latest commit
-  #   * update .invidious.rev, .invidious.version, and .invidious.sha256
+  #   * update .invidious.rev, .invidious.version, and .invidious.hash
   #   * prefetch the videojs dependencies with scripts/fetch-player-dependencies.cr
-  #     and update .videojs.sha256 (they are normally fetched during build
+  #     and update .videojs.hash (they are normally fetched during build
   #     but nix's sandboxing does not allow that)
   #   * if shard.lock changed
   #     * recreate shards.nix by running crystal2nix
@@ -23,7 +23,7 @@ crystal.buildCrystalPackage rec {
     owner = "iv-org";
     repo = pname;
     fetchSubmodules = true;
-    inherit (versions.invidious) rev sha256;
+    inherit (versions.invidious) rev hash;
   };
 
   postPatch =
diff --git a/pkgs/servers/invidious/lsquic.nix b/pkgs/servers/invidious/lsquic.nix
index 9c88ae004aab..7201fa4c48fd 100644
--- a/pkgs/servers/invidious/lsquic.nix
+++ b/pkgs/servers/invidious/lsquic.nix
@@ -2,10 +2,10 @@
 let
   versions = lib.importJSON ./versions.json;
 
-  fetchGitilesPatch = { name, url, sha256 }:
+  fetchGitilesPatch = { name, url, hash }:
     fetchurl {
       url = "${url}%5E%21?format=TEXT";
-      inherit name sha256;
+      inherit name hash;
       downloadToTemp = true;
       postFetch = ''
         base64 -d < $downloadedFile > $out
@@ -17,7 +17,7 @@ let
     version = versions.boringssl.rev;
     src = fetchgit {
       url = "https://boringssl.googlesource.com/boringssl";
-      inherit (versions.boringssl) rev sha256;
+      inherit (versions.boringssl) rev hash;
     };
 
     patches = [
@@ -30,12 +30,12 @@ let
       (fetchGitilesPatch {
         name = "fix-mismatch-between-header-and-implementation-of-bn_sqr_comba8.patch";
         url = "https://boringssl.googlesource.com/boringssl/+/139adff9b27eaf0bdaac664ec4c9a7db2fe3f920";
-        sha256 = "05sp602dvh50v46jkzmh4sf4wqnq5bwy553596g2rhxg75bailjj";
+        hash = "sha256-UtKoVjmvwyyeSWWU4vkq2GJOnCaw/ikN2aDA3QQwVxc=sha256-UtKoVjmvwyyeSWWU4vkq2GJOnCaw/ikN2aDA3QQwVxc=";
       })
       (fetchGitilesPatch {
         name = "use-an-unsized-helper-for-truncated-SHA-512-variants.patch";
         url = "https://boringssl.googlesource.com/boringssl/+/a24ab549e6ae246b391155d7bed3790ac0e07de2";
-        sha256 = "0483jkpg4g64v23ln2blb74xnmzdjcn3r7w4zk7nfg8j3q5f9lxm";
+        hash = "sha256-tdPkCh4SPWfP/ISfPCyT7VfbyVl0CUuH2MQ88u6UAxE=";
       })
 /*
       # the following patch is too complex, so we will modify the build flags
@@ -50,7 +50,7 @@ let
       (fetchGitilesPatch {
         name = "fix-array-parameter-warnings.patch";
         url = "https://boringssl.googlesource.com/boringssl/+/92c6fbfc4c44dc8462d260d836020d2b793e7804";
-        sha256 = "0h4sl95i8b0dj0na4ngf50wg54raxyjxl1zzwdc810abglp10vnv";
+        hash = "sha256-224QLn1LgYBY4/8H2qXvKpPyOCjuWaIskA0sFEuimkA=";
       })
     ];
 
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
     owner = "litespeedtech";
     repo = pname;
     rev = "v${version}";
-    inherit (versions.lsquic) sha256;
+    inherit (versions.lsquic) hash;
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/servers/invidious/shards.nix b/pkgs/servers/invidious/shards.nix
index e5f297d902c0..056e6eb2d382 100644
--- a/pkgs/servers/invidious/shards.nix
+++ b/pkgs/servers/invidious/shards.nix
@@ -3,78 +3,78 @@
     owner = "athena-framework";
     repo = "negotiation";
     rev = "v0.1.1";
-    sha256 = "1vkk59lqrxb0l8kyzs114i3c18zb2bdiah2xhazkk8q7x6fz4yzk";
+    hash = "sha256-83vynekHozm/gl1AFdsS66PARiQh6O8nomD1jGkqc+4=";
   };
   backtracer = {
     owner = "sija";
     repo = "backtracer.cr";
     rev = "v1.2.1";
-    sha256 = "02r1l7rn2wsljkx495s5s7j04zgn73m2kx0hkzs7620camvlwbqq";
+    hash = "sha256-GC9Od1UMCHP0nxD0Keo49n0C5NFFl0T6lFRzYfOhIQs=";
   };
   db = {
     owner = "crystal-lang";
     repo = "crystal-db";
     rev = "v0.10.1";
-    sha256 = "03c5h14z6h2mxnx949lihnyqjd19hcj38iasdwq9fp95h8cld376";
+    hash = "sha256-5oxGGYIlXZcwb1pFNCSDKTSJvYWRJpK67VVA80mAhQ0=";
   };
   exception_page = {
     owner = "crystal-loot";
     repo = "exception_page";
     rev = "v0.2.2";
-    sha256 = "1c8askb9b7621jjz5pjj6b8pdbhw3r1l3dym6swg1saspf5j3jwi";
+    hash = "sha256-kcshi7ta6fC4NtW3QUMeHK520TJS3vKlDMKcldbUCrE=";
   };
   kemal = {
     owner = "kemalcr";
     repo = "kemal";
     rev = "v1.1.2";
-    sha256 = "1149q4qw0zrws5asqqr4snrdi67xsmisdcq58zcrbgqgsxgly9d0";
+    hash = "sha256-oCVPX9cPv5XZRwWzpmPV/ZjYstUkY6xV0Tx/wDHBiYQ=";
   };
   kilt = {
     owner = "jeromegn";
     repo = "kilt";
     rev = "v0.6.1";
-    sha256 = "0dpc15y9m8c5l9zdfif6jlf7zmkrlm9w4m2igi5xa22fdjwamwfp";
+    hash = "sha256-1/GquGxOCNVLfFFUwlOledZ/HJXGRdd+ooWhmnwJ7DY=";
   };
   lsquic = {
     owner = "iv-org";
     repo = "lsquic.cr";
     rev = "v2.18.1-2";
-    sha256 = "0bljk0pwbjb813dfwrhgi00w2ai09k868xvak4hfzdkbmpc7id6y";
+    hash = "sha256-3rR42K1rtu8gmWp3ZNBMICrBAYgPZu7aCGjJxS+Yki4=";
   };
   pg = {
     owner = "will";
     repo = "crystal-pg";
     rev = "v0.24.0";
-    sha256 = "07i5bqkv5j6y6f8v5cpqdxc5wzzrvgv3ds24znv4mzv6nc84csn4";
+    hash = "sha256-xGpGELNm/0q2/UToNvbb+X9eWG/4srKRM97IsideJR4=";
   };
   protodec = {
     owner = "iv-org";
     repo = "protodec";
     rev = "v0.1.4";
-    sha256 = "15azh9izxqgwpgkpicmivfdz31wkibnwy09rwhxsg0lyc4wf8xj9";
+    hash = "sha256-SXbkOGGegqc75DkBz+2Kk4fxm9uxsnjnu/zh/mOCX5U=";
   };
   radix = {
     owner = "luislavena";
     repo = "radix";
     rev = "v0.4.1";
-    sha256 = "1l08cydkdidq9yyil1wl240hvk41iycv04jrg6nx5mkvzw4z1bzg";
+    hash = "sha256-76/wCf971tKteVkSsJmPgcwNARGUBxq9T7jFNptnCNA=";
   };
   spectator = {
     owner = "icy-arctic-fox";
     repo = "spectator";
     rev = "v0.10.4";
-    sha256 = "0rcxq2nbslvwrd8m9ajw6dzaw3hagxmkdy9s8p34cgnr4c9dijdq";
+    hash = "sha256-uMnYEiPZPkbGRTr5Nmt/Cg6ufjNcqlRRy3xTvazAnWU=";
   };
   sqlite3 = {
     owner = "crystal-lang";
     repo = "crystal-sqlite3";
     rev = "v0.18.0";
-    sha256 = "03nnvpchhq9f9ywsm3pk2rrj4a3figw7xs96zdziwgr5znkz6x93";
+    hash = "sha256-I3Xzp/0lPx5/+ybpfviLbigicxbzjqq5Ty5hCNnd1g4=";
   };
   ameba = {
     owner = "crystal-ameba";
     repo = "ameba";
     rev = "v0.14.3";
-    sha256 = "1cfr95xi6hsyxw1wlrh571hc775xhwmssk3k14i8b7dgbwfmm5x1";
+    hash = "sha256-oZdaHV+vnYUiCXNMrSuHvZzDYDgFZsoD715DE3tJ2bE=";
   };
 }
diff --git a/pkgs/servers/invidious/update.sh b/pkgs/servers/invidious/update.sh
index d7302e16bfbd..5a0dbffb748c 100755
--- a/pkgs/servers/invidious/update.sh
+++ b/pkgs/servers/invidious/update.sh
@@ -51,8 +51,8 @@ fi
 
 json_set '.invidious.version' "$new_version"
 json_set '.invidious.rev' "$new_rev"
-new_sha256=$(nix-prefetch -I 'nixpkgs=../../..' "$pkg")
-json_set '.invidious.sha256' "$new_sha256"
+new_hash=$(nix-prefetch -I 'nixpkgs=../../..' "$pkg")
+json_set '.invidious.hash' "$new_hash"
 commit_msg="$pkg: $old_version -> $new_version"
 
 # fetch video.js dependencies
@@ -60,8 +60,8 @@ info "Running scripts/fetch-player-dependencies.cr..."
 git -C "$git_dir" reset --hard "$new_rev"
 (cd "$git_dir" && crystal run scripts/fetch-player-dependencies.cr -- --minified)
 rm -f "$git_dir/assets/videojs/.gitignore"
-videojs_new_sha256=$(nix-hash --type sha256 --base32 "$git_dir/assets/videojs")
-json_set '.videojs.sha256' "$videojs_new_sha256"
+videojs_new_hash=$(nix-hash --type sha256 --base32 "$git_dir/assets/videojs")
+json_set '.videojs.hash' "$videojs_new_hash"
 
 if git -C "$git_dir" diff-tree --quiet "${old_rev}..${new_rev}" -- 'shard.lock'; then
     info "shard.lock did not change since $old_rev."
@@ -77,16 +77,16 @@ else
     if [ "$lsquic_old_version" != "$lsquic_new_version" ]; then
         info "Updating lsquic to $lsquic_new_version..."
         json_set '.lsquic.version' "$lsquic_new_version"
-        lsquic_new_sha256=$(nix-prefetch -I 'nixpkgs=../../..' "${pkg}.lsquic")
-        json_set '.lsquic.sha256' "$lsquic_new_sha256"
+        lsquic_new_hash=$(nix-prefetch -I 'nixpkgs=../../..' "${pkg}.lsquic")
+        json_set '.lsquic.hash' "$lsquic_new_hash"
 
         info "Updating boringssl..."
         # lsquic specifies the boringssl commit it requires in its README
         boringssl_new_rev=$(curl -LSsf "https://github.com/litespeedtech/lsquic/raw/v${lsquic_new_version}/README.md" \
             | grep -Pom1 '(?<=^git checkout ).*')
         json_set '.boringssl.rev' "$boringssl_new_rev"
-        boringssl_new_sha256=$(nix-prefetch -I 'nixpkgs=../../..' "${pkg}.lsquic.boringssl")
-        json_set '.boringssl.sha256' "$boringssl_new_sha256"
+        boringssl_new_hash=$(nix-prefetch -I 'nixpkgs=../../..' "${pkg}.lsquic.boringssl")
+        json_set '.boringssl.hash' "$boringssl_new_hash"
         commit_msg="$commit_msg
 
 lsquic: $lsquic_old_version -> $lsquic_new_version"
diff --git a/pkgs/servers/invidious/versions.json b/pkgs/servers/invidious/versions.json
index 73915248c706..653eb1d42010 100644
--- a/pkgs/servers/invidious/versions.json
+++ b/pkgs/servers/invidious/versions.json
@@ -1,18 +1,18 @@
 {
   "boringssl": {
     "rev": "251b5169fd44345f455438312ec4e18ae07fd58c",
-    "sha256": "sha256-EU6T9yQCdOLx98Io8o01rEsgxDFF/Xoy42LgPopD2/A="
+    "hash": "sha256-EU6T9yQCdOLx98Io8o01rEsgxDFF/Xoy42LgPopD2/A="
   },
   "invidious": {
     "rev": "c005ada48723808e507d0a4d5a3363a1c14a4f07",
-    "sha256": "sha256-KbnBdAAjScwKV4uUzyBXAQx2C7MqCdCM3gSvgNIzKAU=",
+    "hash": "sha256-KbnBdAAjScwKV4uUzyBXAQx2C7MqCdCM3gSvgNIzKAU=",
     "version": "unstable-2024-01-29"
   },
   "lsquic": {
-    "sha256": "sha256-hG8cUvhbCNeMOsKkaJlgGpzUrIx47E/WhmPIdI5F3qM=",
+    "hash": "sha256-hG8cUvhbCNeMOsKkaJlgGpzUrIx47E/WhmPIdI5F3qM=",
     "version": "2.18.1"
   },
   "videojs": {
-    "sha256": "0zj8fgxdg6jsllaxn795xipa6yxh4yf08hb8x0idyg74q37gfh4c"
+    "hash": "0zj8fgxdg6jsllaxn795xipa6yxh4yf08hb8x0idyg74q37gfh4c"
   }
 }
diff --git a/pkgs/servers/invidious/videojs.nix b/pkgs/servers/invidious/videojs.nix
index 4016f8e1258d..35ad0b1f0655 100644
--- a/pkgs/servers/invidious/videojs.nix
+++ b/pkgs/servers/invidious/videojs.nix
@@ -14,5 +14,5 @@ stdenvNoCC.mkDerivation {
 
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
-  outputHash = versions.videojs.sha256;
+  outputHash = versions.videojs.hash;
 }
