From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] signal-desktop: add apple emojis
Date: Sun, 29 Sep 2024 10:32:12 +0000
Message-ID: <345265.patch.5636c62b3e0e@nixpkgs.nixlore.dev>
In-Reply-To: <345265@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265/commits/5636c62b3e0e6fd2126fffc8c5a653afc64d9a6e
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop-bin/generic.nix   |  6 +++++-
 pkgs/by-name/si/signal-desktop-bin/package.nix   | 15 ++++++++++++---
 .../signal-desktop-aarch64-apple-emoji.nix       | 16 ++++++++++++++++
 .../signal-desktop-apple-emoji.nix               | 13 +++++++++++++
 pkgs/by-name/si/signal-desktop-bin/update.sh     |  9 +++++++++
 5 files changed, 55 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64-apple-emoji.nix
 create mode 100644 pkgs/by-name/si/signal-desktop-bin/signal-desktop-apple-emoji.nix

diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 978ba0ae4dfe..0c646c334d9d 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -61,6 +61,7 @@
   version,
   hash,
   url,
+  withUnfree ? false,
 }:
 
 let
@@ -131,6 +132,7 @@ stdenv.mkDerivation rec {
     # main derivation.
     postFetch = ''
       ${extractPkg}
+    '' + lib.optionalString (!withUnfree) ''
       asar extract "$out/${libdir}/resources/app.asar" $out/asar-contents
       rm -r \
         "$out/${libdir}/resources/app.asar"{,.unpacked} \
@@ -224,6 +226,7 @@ stdenv.mkDerivation rec {
     cwebp -progress -mt -preset icon -alpha_filter best -alpha_q 20 -pass 10 -q 75 ${noto-emoji-sheet-32} -o asar-contents/images/emoji-sheet-32.webp
     cwebp -progress -mt -preset icon -alpha_filter best -alpha_q 20 -pass 10 -q 75 ${noto-emoji-sheet-64} -o asar-contents/images/emoji-sheet-64.webp
 
+  '' + lib.optionalString (!withUnfree) ''
     # Copy the Noto Color Emoji PNGs into the ASAR contents. See `src`
     # for the motivation, and the script for the technical details.
     emojiPrefix=$(
@@ -247,6 +250,7 @@ stdenv.mkDerivation rec {
       --unpack '*.node' \
       asar-contents \
       "$out/lib/signal-desktop/resources/app.asar"
+  '' + ''
 
     runHook postInstall
   '';
@@ -291,7 +295,7 @@ stdenv.mkDerivation rec {
 
       lib.licenses.asl20 # noto-emoji
       lib.licenses.mit # emoji-data
-    ];
+    ] ++ lib.optional withUnfree lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       mic92
       equirosa
diff --git a/pkgs/by-name/si/signal-desktop-bin/package.nix b/pkgs/by-name/si/signal-desktop-bin/package.nix
index f2faec1ccb35..40340e8b6603 100644
--- a/pkgs/by-name/si/signal-desktop-bin/package.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/package.nix
@@ -1,7 +1,16 @@
-{ stdenv, callPackage }:
+{
+  stdenv,
+  callPackage,
+  withUnfree ? false,
+}:
 if stdenv.hostPlatform.system == "aarch64-linux" then
-  callPackage ./signal-desktop-aarch64.nix { }
+  if !withUnfree then
+    callPackage ./signal-desktop-aarch64.nix { }
+  else
+    callPackage ./signal-desktop-aarch64-apple-emoji.nix { }
 else if stdenv.hostPlatform.isDarwin then
   callPackage ./signal-desktop-darwin.nix { }
-else
+else if !withUnfree then
   callPackage ./signal-desktop.nix { }
+else
+  callPackage ./signal-desktop-apple-emoji.nix { }
diff --git a/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64-apple-emoji.nix b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64-apple-emoji.nix
new file mode 100644
index 000000000000..458074f5431d
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64-apple-emoji.nix
@@ -0,0 +1,16 @@
+{ callPackage }:
+callPackage ./generic.nix { } {
+  pname = "signal-desktop";
+  version = "7.47.0-1";
+
+  libdir = "usr/lib64/signal-desktop";
+  bindir = "usr/bin";
+  extractPkg = ''
+    mkdir -p $out
+    bsdtar -xf $downloadedFile -C "$out"
+  '';
+
+  url = "https://download.copr.fedorainfracloud.org/results/useidel/signal-desktop/fedora-42-aarch64/08795262-signal-desktop/signal-desktop-7.47.0-1.fc42.aarch64.rpm";
+  hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  withUnfree = true;
+}
diff --git a/pkgs/by-name/si/signal-desktop-bin/signal-desktop-apple-emoji.nix b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-apple-emoji.nix
new file mode 100644
index 000000000000..e0fa406a4753
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-apple-emoji.nix
@@ -0,0 +1,13 @@
+{ callPackage }:
+callPackage ./generic.nix { } rec {
+  pname = "signal-desktop";
+  version = "7.47.0";
+
+  libdir = "opt/Signal";
+  bindir = libdir;
+  extractPkg = "dpkg-deb -x $downloadedFile $out";
+
+  url = "https://updates.signal.org/desktop/apt/pool/s/signal-desktop/signal-desktop_${version}_amd64.deb";
+  hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  withUnfree = true;
+}
diff --git a/pkgs/by-name/si/signal-desktop-bin/update.sh b/pkgs/by-name/si/signal-desktop-bin/update.sh
index cca3e29ae12c..f5a12a6e414d 100755
--- a/pkgs/by-name/si/signal-desktop-bin/update.sh
+++ b/pkgs/by-name/si/signal-desktop-bin/update.sh
@@ -21,12 +21,21 @@ update-source-version signal-desktop-bin "$latestVersion" \
   --system=x86_64-linux \
   --file="$SCRIPT_DIR/signal-desktop.nix"
 
+update-source-version signal-desktop-apple-emoji "$latestVersion" \
+  --system=x86_64-linux \
+  --file="$SCRIPT_DIR/signal-desktop-apple-emoji.nix"
+
 echo "Updating signal-desktop for aarch64-linux"
 update-source-version signal-desktop-bin "$latestVersionAarch64" "" \
   "https://download.copr.fedorainfracloud.org/results/useidel/signal-desktop/fedora-42-aarch64/$(printf "%08d" $latestBuildAarch64)-signal-desktop/signal-desktop-$latestVersionAarch64.fc42.aarch64.rpm" \
   --system=aarch64-linux \
   --file="$SCRIPT_DIR/signal-desktop-aarch64.nix"
 
+update-source-version signal-desktop "$latestVersionAarch64" "" \
+  "https://download.copr.fedorainfracloud.org/results/useidel/signal-desktop/fedora-42-aarch64/$(printf "%08d" $latestBuildAarch64)-signal-desktop/signal-desktop-$latestVersionAarch64.fc42.aarch64.rpm" \
+  --system=aarch64-linux \
+  --file="$SCRIPT_DIR/signal-desktop-aarch64-apple-emoji.nix"
+
 echo "Updating signal-desktop for darwin"
 update-source-version signal-desktop-bin "$latestVersion" \
   --system=aarch64-darwin \
