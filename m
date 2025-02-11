From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flac: 1.4.3 -> 1.5.0
Date: Tue, 11 Feb 2025 16:41:23 +0000
Message-ID: <381219.patch.3bf8a684b24e@nixpkgs.nixlore.dev>
In-Reply-To: <381219@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219/commits/3bf8a684b24ed2300fd09b1b9d2c4ca1ab297e38
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flac/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
index aea4cc4378e2..652cea854a8b 100644
--- a/pkgs/by-name/fl/flac/package.nix
+++ b/pkgs/by-name/fl/flac/package.nix
@@ -1,8 +1,9 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   cmake,
+  pandoc,
   pkg-config,
   doxygen,
   graphviz,
@@ -11,16 +12,18 @@
 
 stdenv.mkDerivation rec {
   pname = "flac";
-  version = "1.4.3";
+  version = "1.5.0";
 
-  src = fetchurl {
-    url = "http://downloads.xiph.org/releases/flac/${pname}-${version}.tar.xz";
-    # Official checksum is published at https://github.com/xiph/flac/releases/tag/${version}
-    hash = "sha256-bFjmnNIjSPRBuGEJK4JeWR0Lgi4QbebrDuTQXScgW3A=";
+  src = fetchFromGitHub {
+    owner = "xiph";
+    repo = "flac";
+    tag = version;
+    hash = "sha256-B6XRai5UOAtY/7JXNbI3YuBgazi1Xd2ZOs6vvLq9LIs=";
   };
 
   nativeBuildInputs = [
     cmake
+    pandoc
     pkg-config
     doxygen
     graphviz
