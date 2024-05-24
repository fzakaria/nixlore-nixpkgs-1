From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] fixup! fixup! merge-ut-dictionaries: init at 0-unstable-2024-08-28
Date: Fri, 24 May 2024 10:20:35 +0000
Message-ID: <314248.patch.3049c67f7369@nixpkgs.nixlore.dev>
In-Reply-To: <314248@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248/commits/3049c67f73694e1e464b74041b670e3577af0676
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../me/merge-ut-dictionaries/package.nix      | 50 ++++++++-----------
 1 file changed, 21 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/me/merge-ut-dictionaries/package.nix b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
index e6b5b6fb51e9..198cdb27e9ce 100644
--- a/pkgs/by-name/me/merge-ut-dictionaries/package.nix
+++ b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
@@ -35,30 +35,26 @@ stdenvNoCC.mkDerivation {
 
   nativeBuildInputs = [ python3 ];
 
-  preConfigure =
-    if (dictionaries == [ ]) then
-      throw "merge-ut-dictionaries needs at least one dictionary"
-    else
-      ''
-        cd src
-
-        substituteInPlace make.sh \
-          --replace-fail "git" "true #" \
-          --replace-fail "mv mozcdic-ut" "#"
-
-        substituteInPlace count_word_hits.py \
-          --replace-fail 'subprocess.run' "#" \
-          --replace-fail "jawiki-latest-all-titles-in-ns0.gz" "${jawiki-all-titles-in-ns0}/jawiki-all-titles-in-ns0.gz"
-
-        substituteInPlace remove_duplicate_ut_entries.py \
-          --replace-fail "url =" 'url = "${ibus-engines.mozc.src}/src/data/dictionary_oss/id.def"#' \
-          --replace-fail "urllib.request.urlopen" "open" \
-          --replace-fail "read().decode()" "read()"
-
-        for dir in ${lib.concatStringsSep " " dictionaries}; do
-          cp -v $dir/mozcdic-ut-*.txt.tar.bz2 .
-        done
-      '';
+  preConfigure = ''
+    cd src
+
+    substituteInPlace make.sh \
+      --replace-fail "git" "true #" \
+      --replace-fail "mv mozcdic-ut" "#"
+
+    substituteInPlace count_word_hits.py \
+      --replace-fail 'subprocess.run' "#" \
+      --replace-fail "jawiki-latest-all-titles-in-ns0.gz" "${jawiki-all-titles-in-ns0}/jawiki-all-titles-in-ns0.gz"
+
+    substituteInPlace remove_duplicate_ut_entries.py \
+      --replace-fail "url =" 'url = "${ibus-engines.mozc.src}/src/data/dictionary_oss/id.def"#' \
+      --replace-fail "urllib.request.urlopen" "open" \
+      --replace-fail "read().decode()" "read()"
+
+    for dir in ${lib.concatStringsSep " " dictionaries}; do
+      cp -v $dir/mozcdic-ut-*.txt.tar.bz2 .
+    done
+  '';
 
   buildPhase = ''
     runHook preBuild
@@ -84,11 +80,7 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "Mozc UT dictionaries are additional dictionaries for Mozc.";
     homepage = "https://github.com/utuhiro78/merge-ut-dictionaries";
-    license = with lib.licenses; [
-      cc-by-sa-40
-      bsd3
-      asl20
-    ];
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ pineapplehunter ];
     platforms = lib.platforms.all;
     # this does not need to be separately built
