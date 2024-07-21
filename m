From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] ngrok: move to pkgs/by-name
Date: Sun, 21 Jul 2024 12:29:41 +0000
Message-ID: <328897.patch.0b2c21bb3898@nixpkgs.nixlore.dev>
In-Reply-To: <328897@nixpkgs.nixlore.dev>
References: <328897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328897/commits/0b2c21bb3898c91c0edc56144b9884383b571c3f
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/package.nix         | 47 +++++++++++++++++++++++
 pkgs/by-name/ng/ngrok/update.sh           | 34 ++++++++++++++++
 pkgs/by-name/ng/ngrok/versions.json       | 38 ++++++++++++++++++
 pkgs/tools/networking/ngrok/default.nix   | 47 -----------------------
 pkgs/tools/networking/ngrok/update.sh     | 34 ----------------
 pkgs/tools/networking/ngrok/versions.json | 38 ------------------
 pkgs/top-level/all-packages.nix           |  2 -
 7 files changed, 119 insertions(+), 121 deletions(-)
 create mode 100644 pkgs/by-name/ng/ngrok/package.nix
 create mode 100755 pkgs/by-name/ng/ngrok/update.sh
 create mode 100644 pkgs/by-name/ng/ngrok/versions.json
 delete mode 100644 pkgs/tools/networking/ngrok/default.nix
 delete mode 100755 pkgs/tools/networking/ngrok/update.sh
 delete mode 100644 pkgs/tools/networking/ngrok/versions.json

diff --git a/pkgs/by-name/ng/ngrok/package.nix b/pkgs/by-name/ng/ngrok/package.nix
new file mode 100644
index 000000000000..ac5b19ab4c3f
--- /dev/null
+++ b/pkgs/by-name/ng/ngrok/package.nix
@@ -0,0 +1,47 @@
+{ lib, stdenv, fetchurl }:
+
+let versions = lib.importJSON ./versions.json;
+    arch = if stdenv.isi686 then "386"
+           else if stdenv.isx86_64 then "amd64"
+           else if stdenv.isAarch32 then "arm"
+           else if stdenv.isAarch64 then "arm64"
+           else throw "Unsupported architecture";
+    os = if stdenv.isLinux then "linux"
+         else if stdenv.isDarwin then "darwin"
+         else throw "Unsupported os";
+    versionInfo = versions."${os}-${arch}";
+    inherit (versionInfo) version sha256 url;
+
+in
+stdenv.mkDerivation {
+  pname = "ngrok";
+  inherit version;
+
+  # run ./update
+  src = fetchurl { inherit sha256 url; };
+
+  sourceRoot = ".";
+
+  unpackPhase = "cp $src ngrok";
+
+  buildPhase = "chmod a+x ngrok";
+
+  installPhase = ''
+    install -D ngrok $out/bin/ngrok
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  # Stripping causes SEGFAULT on x86_64-darwin
+  dontStrip = true;
+
+  meta = with lib; {
+    description = "Allows you to expose a web server running on your local machine to the internet";
+    homepage = "https://ngrok.com/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    maintainers = with maintainers; [ bobvanderlinden brodes ];
+    mainProgram = "ngrok";
+  };
+}
diff --git a/pkgs/by-name/ng/ngrok/update.sh b/pkgs/by-name/ng/ngrok/update.sh
new file mode 100755
index 000000000000..ed2d975bee2f
--- /dev/null
+++ b/pkgs/by-name/ng/ngrok/update.sh
@@ -0,0 +1,34 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -p httpie
+#!nix-shell -p jq
+#!nix-shell -i bash
+
+set -eu -o pipefail
+
+get_download_info() {
+    http --body \
+         https://update.equinox.io/check \
+         'Accept:application/json; q=1; version=1; charset=utf-8' \
+         'Content-Type:application/json; charset=utf-8' \
+         app_id=app_c3U4eZcDbjV \
+         channel=stable \
+         os=$1 \
+         goarm= \
+         arch=$2 \
+    | jq --arg sys "$1-$2" '{
+        sys: $sys,
+        url: .download_url,
+        sha256: .checksum,
+        version: .release.version
+    }'
+}
+
+(
+    get_download_info linux 386
+    get_download_info linux amd64
+    get_download_info linux arm
+    get_download_info linux arm64
+    get_download_info darwin amd64
+    get_download_info darwin arm64
+) | jq --slurp 'map ({ (.sys): . }) | add' \
+    > pkgs/tools/networking/ngrok/versions.json
diff --git a/pkgs/by-name/ng/ngrok/versions.json b/pkgs/by-name/ng/ngrok/versions.json
new file mode 100644
index 000000000000..b9a285a13e55
--- /dev/null
+++ b/pkgs/by-name/ng/ngrok/versions.json
@@ -0,0 +1,38 @@
+{
+  "linux-386": {
+    "sys": "linux-386",
+    "url": "https://bin.equinox.io/a/9uULeng4k9u/ngrok-v3-3.10.1-linux-386",
+    "sha256": "806700e4c1aa5d6cb10d2ef1ed8079a2e2e8e6d1198f313b0df389589356fcf7",
+    "version": "3.10.1"
+  },
+  "linux-amd64": {
+    "sys": "linux-amd64",
+    "url": "https://bin.equinox.io/a/81d5kzodW8G/ngrok-v3-3.10.1-linux-amd64",
+    "sha256": "d23ed659469e6f58ed0c34bdbc9846744df908c960f1b1e576cf147345f5e833",
+    "version": "3.10.1"
+  },
+  "linux-arm": {
+    "sys": "linux-arm",
+    "url": "https://bin.equinox.io/a/8iFd8QPGgx1/ngrok-v3-3.10.1-linux-arm",
+    "sha256": "36dd1a3893552218f21e118902ae3dabbc43a7f2de1d78937e304893d970377b",
+    "version": "3.10.1"
+  },
+  "linux-arm64": {
+    "sys": "linux-arm64",
+    "url": "https://bin.equinox.io/a/c2kv1gi2bti/ngrok-v3-3.10.1-linux-arm64",
+    "sha256": "86ecd3f4e43c1631a8332a9ee7d629073a7d7bf7412d2d60e1f390f7b2d30bc1",
+    "version": "3.10.1"
+  },
+  "darwin-amd64": {
+    "sys": "darwin-amd64",
+    "url": "https://bin.equinox.io/a/44qfe6kGiDc/ngrok-v3-3.10.1-darwin-amd64",
+    "sha256": "fb0676289962f1310d8902e9c42d2d2ad1d653138e00490209bd422471888429",
+    "version": "3.10.1"
+  },
+  "darwin-arm64": {
+    "sys": "darwin-arm64",
+    "url": "https://bin.equinox.io/a/9EoBqwofoME/ngrok-v3-3.10.1-darwin-arm64",
+    "sha256": "8cee685b259bf32088acee05d6388b912fb10a8e3ba5d99569066ebdad5d5a6f",
+    "version": "3.10.1"
+  }
+}
diff --git a/pkgs/tools/networking/ngrok/default.nix b/pkgs/tools/networking/ngrok/default.nix
deleted file mode 100644
index ac5b19ab4c3f..000000000000
--- a/pkgs/tools/networking/ngrok/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib, stdenv, fetchurl }:
-
-let versions = lib.importJSON ./versions.json;
-    arch = if stdenv.isi686 then "386"
-           else if stdenv.isx86_64 then "amd64"
-           else if stdenv.isAarch32 then "arm"
-           else if stdenv.isAarch64 then "arm64"
-           else throw "Unsupported architecture";
-    os = if stdenv.isLinux then "linux"
-         else if stdenv.isDarwin then "darwin"
-         else throw "Unsupported os";
-    versionInfo = versions."${os}-${arch}";
-    inherit (versionInfo) version sha256 url;
-
-in
-stdenv.mkDerivation {
-  pname = "ngrok";
-  inherit version;
-
-  # run ./update
-  src = fetchurl { inherit sha256 url; };
-
-  sourceRoot = ".";
-
-  unpackPhase = "cp $src ngrok";
-
-  buildPhase = "chmod a+x ngrok";
-
-  installPhase = ''
-    install -D ngrok $out/bin/ngrok
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  # Stripping causes SEGFAULT on x86_64-darwin
-  dontStrip = true;
-
-  meta = with lib; {
-    description = "Allows you to expose a web server running on your local machine to the internet";
-    homepage = "https://ngrok.com/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
-    maintainers = with maintainers; [ bobvanderlinden brodes ];
-    mainProgram = "ngrok";
-  };
-}
diff --git a/pkgs/tools/networking/ngrok/update.sh b/pkgs/tools/networking/ngrok/update.sh
deleted file mode 100755
index ed2d975bee2f..000000000000
--- a/pkgs/tools/networking/ngrok/update.sh
+++ /dev/null
@@ -1,34 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -p httpie
-#!nix-shell -p jq
-#!nix-shell -i bash
-
-set -eu -o pipefail
-
-get_download_info() {
-    http --body \
-         https://update.equinox.io/check \
-         'Accept:application/json; q=1; version=1; charset=utf-8' \
-         'Content-Type:application/json; charset=utf-8' \
-         app_id=app_c3U4eZcDbjV \
-         channel=stable \
-         os=$1 \
-         goarm= \
-         arch=$2 \
-    | jq --arg sys "$1-$2" '{
-        sys: $sys,
-        url: .download_url,
-        sha256: .checksum,
-        version: .release.version
-    }'
-}
-
-(
-    get_download_info linux 386
-    get_download_info linux amd64
-    get_download_info linux arm
-    get_download_info linux arm64
-    get_download_info darwin amd64
-    get_download_info darwin arm64
-) | jq --slurp 'map ({ (.sys): . }) | add' \
-    > pkgs/tools/networking/ngrok/versions.json
diff --git a/pkgs/tools/networking/ngrok/versions.json b/pkgs/tools/networking/ngrok/versions.json
deleted file mode 100644
index b9a285a13e55..000000000000
--- a/pkgs/tools/networking/ngrok/versions.json
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  "linux-386": {
-    "sys": "linux-386",
-    "url": "https://bin.equinox.io/a/9uULeng4k9u/ngrok-v3-3.10.1-linux-386",
-    "sha256": "806700e4c1aa5d6cb10d2ef1ed8079a2e2e8e6d1198f313b0df389589356fcf7",
-    "version": "3.10.1"
-  },
-  "linux-amd64": {
-    "sys": "linux-amd64",
-    "url": "https://bin.equinox.io/a/81d5kzodW8G/ngrok-v3-3.10.1-linux-amd64",
-    "sha256": "d23ed659469e6f58ed0c34bdbc9846744df908c960f1b1e576cf147345f5e833",
-    "version": "3.10.1"
-  },
-  "linux-arm": {
-    "sys": "linux-arm",
-    "url": "https://bin.equinox.io/a/8iFd8QPGgx1/ngrok-v3-3.10.1-linux-arm",
-    "sha256": "36dd1a3893552218f21e118902ae3dabbc43a7f2de1d78937e304893d970377b",
-    "version": "3.10.1"
-  },
-  "linux-arm64": {
-    "sys": "linux-arm64",
-    "url": "https://bin.equinox.io/a/c2kv1gi2bti/ngrok-v3-3.10.1-linux-arm64",
-    "sha256": "86ecd3f4e43c1631a8332a9ee7d629073a7d7bf7412d2d60e1f390f7b2d30bc1",
-    "version": "3.10.1"
-  },
-  "darwin-amd64": {
-    "sys": "darwin-amd64",
-    "url": "https://bin.equinox.io/a/44qfe6kGiDc/ngrok-v3-3.10.1-darwin-amd64",
-    "sha256": "fb0676289962f1310d8902e9c42d2d2ad1d653138e00490209bd422471888429",
-    "version": "3.10.1"
-  },
-  "darwin-arm64": {
-    "sys": "darwin-arm64",
-    "url": "https://bin.equinox.io/a/9EoBqwofoME/ngrok-v3-3.10.1-darwin-arm64",
-    "sha256": "8cee685b259bf32088acee05d6388b912fb10a8e3ba5d99569066ebdad5d5a6f",
-    "version": "3.10.1"
-  }
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5b5f9084a8f..c32ae8b02f9f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10777,8 +10777,6 @@ with pkgs;
 
   ngrep = callPackage ../tools/networking/ngrep { };
 
-  ngrok = callPackage ../tools/networking/ngrok { };
-
   nifi = callPackage ../servers/web-apps/nifi { };
 
   noip = callPackage ../tools/networking/noip { };
