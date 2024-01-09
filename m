From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compressFirmwareXz: never compress lib/firmware/edid
Date: Tue, 09 Jan 2024 13:19:18 +0000
Message-ID: <279828.patch.ff00e600cb6f@nixpkgs.nixlore.dev>
In-Reply-To: <279828@nixpkgs.nixlore.dev>
References: <279828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279828/commits/ff00e600cb6f82ebe86da75a53cfacd6dbcda07d
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this allows us not to pass `compressFirmware = false;`
 inside EDID derivations as this mechanic very tricky to discover.

related to #279789
---
 pkgs/build-support/kernel/compress-firmware-xz.nix | 12 +++++++++---
 pkgs/tools/misc/edid-generator/default.nix         |  3 ---
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/kernel/compress-firmware-xz.nix b/pkgs/build-support/kernel/compress-firmware-xz.nix
index cfb06a5c0f15..48b3d7671f97 100644
--- a/pkgs/build-support/kernel/compress-firmware-xz.nix
+++ b/pkgs/build-support/kernel/compress-firmware-xz.nix
@@ -7,14 +7,20 @@ let
 in
 
 runCommand "${firmware.name}-xz" args ''
+  # note: `-path` represents a complete path, so just 'lib/firmware/edid' doesn't work
+  # note: `'(' -path 'lib/firmware/edid/*' ')'` could be wrapped in an array if we need more rules
+
   mkdir -p $out/lib
   (cd ${firmware} && find lib/firmware -type d -print0) |
-      (cd $out && xargs -0 mkdir -v --)
-  (cd ${firmware} && find lib/firmware -type f -print0) |
+      (cd $out && xargs -0 mkdir -pv --)
+  (cd ${firmware} && find lib/firmware -type f -not '(' -path 'lib/firmware/edid/*' ')' -print0) |
       (cd $out && xargs -0rtP "$NIX_BUILD_CORES" -n1 \
           sh -c 'xz -9c -T1 -C crc32 --lzma2=dict=2MiB "${firmware}/$1" > "$1.xz"' --)
-  (cd ${firmware} && find lib/firmware -type l) | while read link; do
+  (cd ${firmware} && find lib/firmware -type l -not '(' -path 'lib/firmware/edid/*' ')') | while read link; do
       target="$(readlink "${firmware}/$link")"
       ln -vs -- "''${target/^${firmware}/$out}.xz" "$out/$link.xz"
   done
+  (cd ${firmware} && find lib/firmware -type f '(' -path 'lib/firmware/edid/*' ')' -print0) |
+      (cd $out && xargs -0rtP "$NIX_BUILD_CORES" -n1 \
+          sh -c 'ln -vs -- "${firmware}/$1" "$out/$1"' --)
 ''
diff --git a/pkgs/tools/misc/edid-generator/default.nix b/pkgs/tools/misc/edid-generator/default.nix
index fc7f01226972..507807f057f5 100644
--- a/pkgs/tools/misc/edid-generator/default.nix
+++ b/pkgs/tools/misc/edid-generator/default.nix
@@ -21,9 +21,6 @@ stdenv.mkDerivation {
   pname = "edid-generator";
   version = "master-2023-11-20";
 
-  # so `hardware.firmware` doesn't compress it
-  compressFirmware = false;
-
   src = fetchFromGitHub {
     owner = "akatrevorjay";
     repo = "edid-generator";
