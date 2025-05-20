From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jazz2: 3.2.0 -> 3.3.0
Date: Tue, 20 May 2025 17:38:03 +0000
Message-ID: <409133.patch.3bf8940c4ac0@nixpkgs.nixlore.dev>
In-Reply-To: <409133@nixpkgs.nixlore.dev>
References: <409133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409133/commits/3bf8940c4ac0ba38dc145ebb7938f6fbd87e760f
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jazz2/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jazz2/package.nix b/pkgs/by-name/ja/jazz2/package.nix
index a5e97f26f2d5..f3520349b13a 100644
--- a/pkgs/by-name/ja/jazz2/package.nix
+++ b/pkgs/by-name/ja/jazz2/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   jazz2-content,
+  curl,
   libopenmpt,
   libvorbis,
   openal,
@@ -16,19 +17,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jazz2";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "deathkiller";
     repo = "jazz2-native";
     tag = finalAttrs.version;
-    hash = "sha256-9Fsm4hiNIEi5OVZLOLccSUkFmHnQ+ZUoBor+DZ9edVo=";
+    hash = "sha256-dj+BEAx626vSPy26+Ip3uaj3SBE1SWkfbh5P8U0iXsg=";
   };
 
   patches = [ ./nocontent.patch ];
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
+    curl
     libGL
     libopenmpt
     libvorbis
