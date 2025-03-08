From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goverlay: 1.2 -> 1.3-2
Date: Sat, 08 Mar 2025 08:37:00 +0000
Message-ID: <388152.patch.125106731e41@nixpkgs.nixlore.dev>
In-Reply-To: <388152@nixpkgs.nixlore.dev>
References: <388152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388152/commits/125106731e410a4ba0e9fe3706c6082d1e8810dd
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goverlay/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/goverlay/package.nix b/pkgs/by-name/go/goverlay/package.nix
index 4e4e6f90028c..694aab6df2a5 100644
--- a/pkgs/by-name/go/goverlay/package.nix
+++ b/pkgs/by-name/go/goverlay/package.nix
@@ -13,8 +13,8 @@
   libGLU,
   libnotify,
   libX11,
-  lsb-release,
   nix-update-script,
+  pciutils,
   polkit,
   procps,
   qt6Packages,
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation rec {
   pname = "goverlay";
-  version = "1.2";
+  version = "1.3-2";
 
   src = fetchFromGitHub {
     owner = "benjamimgois";
     repo = pname;
     rev = version;
-    sha256 = "sha256-tSpM+XLlFQLfL750LTNWbWFg1O+0fSfsPRXuRCm/KlY=";
+    sha256 = "sha256-Vxmmsf/l3OK1Q6UKdhCWvU4WPJkdQG2Hn+s9tS+D5KM=";
   };
 
   outputs = [
@@ -48,8 +48,10 @@ stdenv.mkDerivation rec {
       --replace-fail '/usr/share/icons/hicolor/128x128/apps/goverlay.png' "$out/share/icons/hicolor/128x128/apps/goverlay.png" \
       --replace-fail '/sbin/ip' "${lib.getExe' iproute2 "ip"}" \
       --replace-fail '/bin/bash' "${lib.getExe' bash "bash"}" \
-      --replace-fail '/usr/lib/os-release' '/etc/os-release' \
-      --replace-fail 'lsb_release' "${lib.getExe' lsb-release "lsb_release"} 2> /dev/null"
+      --replace-fail '/bin/uname' "${lib.getExe' coreutils "uname"}" \
+      --replace-fail '/usr/bin/lspci' "${lib.getExe' pciutils "lspci"}" \
+      --replace-fail "FONTFOLDER := '/usr/share/fonts/'" "FONTFOLDER := GetEnvironmentVariable('HOME') + '/.local/share/fonts/'" \
+      --replace-fail "'/usr/share/fonts/'" 'FONTFOLDER'
   '';
 
   nativeBuildInputs = [
