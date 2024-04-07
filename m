From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkoma-emojis: add other packs from pleroma emoji-index
Date: Sun, 07 Apr 2024 13:22:08 +0000
Message-ID: <302344.patch.9dd88ff84045@nixpkgs.nixlore.dev>
In-Reply-To: <302344@nixpkgs.nixlore.dev>
References: <302344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302344/commits/9dd88ff84045bbe794b5c16953ce05784c0e0c2a
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/servers/akkoma/emoji/buns.nix         | 33 +++++++++++++++++++++
 pkgs/servers/akkoma/emoji/celestemojis.nix | 34 ++++++++++++++++++++++
 pkgs/servers/akkoma/emoji/longfox.nix      | 33 +++++++++++++++++++++
 pkgs/servers/akkoma/emoji/rooms.nix        | 33 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  4 +++
 5 files changed, 137 insertions(+)
 create mode 100644 pkgs/servers/akkoma/emoji/buns.nix
 create mode 100644 pkgs/servers/akkoma/emoji/celestemojis.nix
 create mode 100644 pkgs/servers/akkoma/emoji/longfox.nix
 create mode 100644 pkgs/servers/akkoma/emoji/rooms.nix

diff --git a/pkgs/servers/akkoma/emoji/buns.nix b/pkgs/servers/akkoma/emoji/buns.nix
new file mode 100644
index 000000000000..e6477b52d42a
--- /dev/null
+++ b/pkgs/servers/akkoma/emoji/buns.nix
@@ -0,0 +1,33 @@
+{ lib, stdenvNoCC, fetchurl, unzip }:
+
+let
+  rev = "46a20517c33efbb8bb34e335c3534d08bd049c48";
+in
+stdenvNoCC.mkDerivation {
+  pname = "buns";
+  version = "unstable-2019-07-24";
+
+  src = fetchurl {
+    url = "https://git.pleroma.social/pleroma/emoji-index/-/raw/${rev}/packs/buns.zip";
+    hash = "sha256-05jTsGrNTuyI7fudHJ6qBe/fiO0nCPihuSF/MnTV3r4=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp *.png $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Buns emoji repacked as APNG";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cafkafk ];
+  };
+}
diff --git a/pkgs/servers/akkoma/emoji/celestemojis.nix b/pkgs/servers/akkoma/emoji/celestemojis.nix
new file mode 100644
index 000000000000..d04e84c4d4bd
--- /dev/null
+++ b/pkgs/servers/akkoma/emoji/celestemojis.nix
@@ -0,0 +1,34 @@
+{ lib, stdenvNoCC, fetchurl, unzip }:
+
+let
+  rev = "46a20517c33efbb8bb34e335c3534d08bd049c48";
+in
+stdenvNoCC.mkDerivation {
+  pname = "celestemojis";
+  version = "unstable-2019-07-24";
+
+  src = fetchurl {
+    url = "https://git.pleroma.social/pleroma/emoji-index/-/raw/${rev}/packs/celestemojis.zip";
+    hash = "sha256-mMSsLKZvvRkFsDk8HtLDoDthpOpOPysxcNSlXlybcQs=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cd celestemojis
+    cp *.png $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Celestemojis repacked as APNG";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cafkafk ];
+  };
+}
diff --git a/pkgs/servers/akkoma/emoji/longfox.nix b/pkgs/servers/akkoma/emoji/longfox.nix
new file mode 100644
index 000000000000..96bb3368e014
--- /dev/null
+++ b/pkgs/servers/akkoma/emoji/longfox.nix
@@ -0,0 +1,33 @@
+{ lib, stdenvNoCC, fetchurl, unzip }:
+
+let
+  rev = "46a20517c33efbb8bb34e335c3534d08bd049c48";
+in
+stdenvNoCC.mkDerivation {
+  pname = "longfox";
+  version = "unstable-2019-07-24";
+
+  src = fetchurl {
+    url = "https://git.pleroma.social/pleroma/emoji-index/-/raw/${rev}/packs/longfox.zip";
+    hash = "sha256-KrXyWkY6g2oJdXntCnOhkG7MBZvKXiaPwa+dLqOlrMU=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp *.png $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Longfox emoji repacked as APNG";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cafkafk ];
+  };
+}
diff --git a/pkgs/servers/akkoma/emoji/rooms.nix b/pkgs/servers/akkoma/emoji/rooms.nix
new file mode 100644
index 000000000000..6828d8d88b64
--- /dev/null
+++ b/pkgs/servers/akkoma/emoji/rooms.nix
@@ -0,0 +1,33 @@
+{ lib, stdenvNoCC, fetchurl, unzip }:
+
+let
+  rev = "46a20517c33efbb8bb34e335c3534d08bd049c48";
+in
+stdenvNoCC.mkDerivation {
+  pname = "rooms";
+  version = "unstable-2019-07-24";
+
+  src = fetchurl {
+    url = "https://git.pleroma.social/pleroma/emoji-index/-/raw/${rev}/packs/rooms.zip";
+    hash = "sha256-slpJWsBjdJg3MZBw3GJPfYTWFiz/Y3ILupv9qoWuGkY=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp *.png $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Rooms emoji repacked as APNG";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cafkafk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d4e8ef7e514e..d34514720912 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1571,6 +1571,10 @@ with pkgs;
   };
   akkoma-emoji = recurseIntoAttrs {
     blobs_gg = callPackage ../servers/akkoma/emoji/blobs_gg.nix { };
+    buns = callPackage ../servers/akkoma/emoji/buns.nix { };
+    celestemojis = callPackage ../servers/akkoma/emoji/celestemojis.nix { };
+    longfox = callPackage ../servers/akkoma/emoji/longfox.nix { };
+    rooms = callPackage ../servers/akkoma/emoji/rooms.nix { };
   };
 
   advancecomp = callPackage ../tools/compression/advancecomp { };
