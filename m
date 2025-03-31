From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] portaudio: fetch from GitHub
Date: Mon, 31 Mar 2025 19:23:58 +0000
Message-ID: <394989.patch.b8b417635f04@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/b8b417635f04e48eb4559ed8dd3fa52fb61b37eb
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudio/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index 0da5ab231b15..97f572c8180e 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   alsa-lib,
   libjack2,
   pkg-config,
@@ -10,11 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "portaudio";
-  version = "190700_20210406";
+  version = "19.7.0";
 
-  src = fetchurl {
-    url = "https://files.portaudio.com/archives/pa_stable_v${finalAttrs.version}.tgz";
-    sha256 = "1vrdrd42jsnffh6rq8ap2c6fr4g9fcld89z649fs06bwqx1bzvs7";
+  src = fetchFromGitHub {
+    owner = "PortAudio";
+    repo = "portaudio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P2gIMSID2rclezJ/L7Uyu7uCmCpFGeoWyz7PRVDPIdc=";
   };
 
   strictDeps = true;
