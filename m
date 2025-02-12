From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kakoune-cr: migrate to by-name
Date: Wed, 12 Feb 2025 23:23:25 +0000
Message-ID: <381592.patch.fe7fdde11e5d@nixpkgs.nixlore.dev>
In-Reply-To: <381592@nixpkgs.nixlore.dev>
References: <381592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381592/commits/fe7fdde11e5d768d10fa770807a09eff40d770f9
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kakoune-cr/package.nix | 62 ++++++++++++++++++++++++++
 pkgs/by-name/ka/kakoune-cr/shard.lock  | 10 +++++
 pkgs/by-name/ka/kakoune-cr/shards.nix  | 14 ++++++
 pkgs/tools/misc/kakoune-cr/default.nix | 62 --------------------------
 pkgs/tools/misc/kakoune-cr/shard.lock  | 10 -----
 pkgs/tools/misc/kakoune-cr/shards.nix  | 14 ------
 pkgs/top-level/all-packages.nix        |  2 -
 7 files changed, 86 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/by-name/ka/kakoune-cr/package.nix
 create mode 100644 pkgs/by-name/ka/kakoune-cr/shard.lock
 create mode 100644 pkgs/by-name/ka/kakoune-cr/shards.nix
 delete mode 100644 pkgs/tools/misc/kakoune-cr/default.nix
 delete mode 100644 pkgs/tools/misc/kakoune-cr/shard.lock
 delete mode 100644 pkgs/tools/misc/kakoune-cr/shards.nix

diff --git a/pkgs/by-name/ka/kakoune-cr/package.nix b/pkgs/by-name/ka/kakoune-cr/package.nix
new file mode 100644
index 000000000000..8ce871205455
--- /dev/null
+++ b/pkgs/by-name/ka/kakoune-cr/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  crystal,
+  fetchFromGitHub,
+  fetchurl,
+  jq,
+  bash,
+}:
+let
+  icon = fetchurl {
+    url = "https://github.com/mawww/kakoune/raw/master/doc/kakoune_logo.svg";
+    hash = "sha256-JxhIEmjiGrisaarA1sX1AfzNjHNIm9xjyPs/nG1uL/U=";
+  };
+in
+crystal.buildCrystalPackage rec {
+  pname = "kakoune.cr";
+  version = "0-unstable-2021-11-12";
+
+  src = fetchFromGitHub {
+    owner = "alexherbo2";
+    repo = "kakoune.cr";
+    rev = "43d4276e1d173839f335ff60f205b89705892e00";
+    hash = "sha256-xFrxbnZl/49vGKdkESPa6LpK0ckq4Jv5GNLL/G0qA1w=";
+  };
+
+  buildInputs = [ bash ];
+  propagatedUserEnvPkgs = [ jq ];
+
+  format = "shards";
+  shardsFile = ./shards.nix;
+  lockFile = ./shard.lock;
+
+  preConfigure = ''
+    substituteInPlace src/kakoune/version.cr --replace \
+      '`git describe --tags --always`' \
+      '"${version}"'
+  '';
+
+  postInstall = ''
+    install -Dm555 share/kcr/commands/*/kcr-* -t $out/bin
+    install -Dm444 share/kcr/applications/kcr.desktop -t $out/share/applications
+    install -Dm444 ${icon} $out/share/icons/hicolor/scalable/apps/kcr.svg
+    cp -r share/kcr $out/share/
+  '';
+
+  installCheckPhase = ''
+    $out/bin/kcr --help
+  '';
+
+  dontCheckForBrokenSymlinks = true;
+
+  meta = {
+    homepage = "https://github.com/alexherbo2/kakoune.cr";
+    description = "Command-line tool for Kakoune";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [
+      philiptaron
+      malte-v
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/ka/kakoune-cr/shard.lock b/pkgs/by-name/ka/kakoune-cr/shard.lock
new file mode 100644
index 000000000000..79981b8460d8
--- /dev/null
+++ b/pkgs/by-name/ka/kakoune-cr/shard.lock
@@ -0,0 +1,10 @@
+version: 2.0
+shards:
+  fifo:
+    git: https://github.com/alexherbo2/fifo.cr.git
+    version: 0.1.0+git.commit.37a2cc2718af0f8a1c50071106d7a5ca3a0d3da2
+
+  rsub:
+    git: https://github.com/alexherbo2/rsub.cr.git
+    version: 0.1.0+git.commit.43c6b9836ee281328bccfdf8c669bab26448e3b3
+
diff --git a/pkgs/by-name/ka/kakoune-cr/shards.nix b/pkgs/by-name/ka/kakoune-cr/shards.nix
new file mode 100644
index 000000000000..b4160f403c74
--- /dev/null
+++ b/pkgs/by-name/ka/kakoune-cr/shards.nix
@@ -0,0 +1,14 @@
+{
+  fifo = {
+    owner = "alexherbo2";
+    repo = "fifo.cr";
+    rev = "37a2cc2718af0f8a1c50071106d7a5ca3a0d3da2";
+    sha256 = "0syh2819dzsfb562z645sajfh7xplhh3mxdachjnzlsdfqkxw85r";
+  };
+  rsub = {
+    owner = "alexherbo2";
+    repo = "rsub.cr";
+    rev = "43c6b9836ee281328bccfdf8c669bab26448e3b3";
+    sha256 = "144p83y3d02jy4gapify53x3i4i51yva6ajbvgi8rx0zj2ajgr0d";
+  };
+}
diff --git a/pkgs/tools/misc/kakoune-cr/default.nix b/pkgs/tools/misc/kakoune-cr/default.nix
deleted file mode 100644
index 8ce871205455..000000000000
--- a/pkgs/tools/misc/kakoune-cr/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  crystal,
-  fetchFromGitHub,
-  fetchurl,
-  jq,
-  bash,
-}:
-let
-  icon = fetchurl {
-    url = "https://github.com/mawww/kakoune/raw/master/doc/kakoune_logo.svg";
-    hash = "sha256-JxhIEmjiGrisaarA1sX1AfzNjHNIm9xjyPs/nG1uL/U=";
-  };
-in
-crystal.buildCrystalPackage rec {
-  pname = "kakoune.cr";
-  version = "0-unstable-2021-11-12";
-
-  src = fetchFromGitHub {
-    owner = "alexherbo2";
-    repo = "kakoune.cr";
-    rev = "43d4276e1d173839f335ff60f205b89705892e00";
-    hash = "sha256-xFrxbnZl/49vGKdkESPa6LpK0ckq4Jv5GNLL/G0qA1w=";
-  };
-
-  buildInputs = [ bash ];
-  propagatedUserEnvPkgs = [ jq ];
-
-  format = "shards";
-  shardsFile = ./shards.nix;
-  lockFile = ./shard.lock;
-
-  preConfigure = ''
-    substituteInPlace src/kakoune/version.cr --replace \
-      '`git describe --tags --always`' \
-      '"${version}"'
-  '';
-
-  postInstall = ''
-    install -Dm555 share/kcr/commands/*/kcr-* -t $out/bin
-    install -Dm444 share/kcr/applications/kcr.desktop -t $out/share/applications
-    install -Dm444 ${icon} $out/share/icons/hicolor/scalable/apps/kcr.svg
-    cp -r share/kcr $out/share/
-  '';
-
-  installCheckPhase = ''
-    $out/bin/kcr --help
-  '';
-
-  dontCheckForBrokenSymlinks = true;
-
-  meta = {
-    homepage = "https://github.com/alexherbo2/kakoune.cr";
-    description = "Command-line tool for Kakoune";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [
-      philiptaron
-      malte-v
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/misc/kakoune-cr/shard.lock b/pkgs/tools/misc/kakoune-cr/shard.lock
deleted file mode 100644
index 79981b8460d8..000000000000
--- a/pkgs/tools/misc/kakoune-cr/shard.lock
+++ /dev/null
@@ -1,10 +0,0 @@
-version: 2.0
-shards:
-  fifo:
-    git: https://github.com/alexherbo2/fifo.cr.git
-    version: 0.1.0+git.commit.37a2cc2718af0f8a1c50071106d7a5ca3a0d3da2
-
-  rsub:
-    git: https://github.com/alexherbo2/rsub.cr.git
-    version: 0.1.0+git.commit.43c6b9836ee281328bccfdf8c669bab26448e3b3
-
diff --git a/pkgs/tools/misc/kakoune-cr/shards.nix b/pkgs/tools/misc/kakoune-cr/shards.nix
deleted file mode 100644
index b4160f403c74..000000000000
--- a/pkgs/tools/misc/kakoune-cr/shards.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{
-  fifo = {
-    owner = "alexherbo2";
-    repo = "fifo.cr";
-    rev = "37a2cc2718af0f8a1c50071106d7a5ca3a0d3da2";
-    sha256 = "0syh2819dzsfb562z645sajfh7xplhh3mxdachjnzlsdfqkxw85r";
-  };
-  rsub = {
-    owner = "alexherbo2";
-    repo = "rsub.cr";
-    rev = "43c6b9836ee281328bccfdf8c669bab26448e3b3";
-    sha256 = "144p83y3d02jy4gapify53x3i4i51yva6ajbvgi8rx0zj2ajgr0d";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index adb08e65b899..dac6812fb045 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3823,8 +3823,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
   };
 
-  kakoune-cr = callPackage ../tools/misc/kakoune-cr { };
-
   kbs2 = callPackage ../tools/security/kbs2 {
     inherit (darwin.apple_sdk.frameworks) AppKit SystemConfiguration;
   };
