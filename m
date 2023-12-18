From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cinnamon.xreader: 3.8.4 -> 3.8.5
Date: Mon, 18 Dec 2023 13:49:41 +0000
Message-ID: <275198.patch.40cbb0c10704@nixpkgs.nixlore.dev>
In-Reply-To: <275198@nixpkgs.nixlore.dev>
References: <275198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275198/commits/40cbb0c10704ab0dff589ed1f90627feeecf430c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/xreader/compare/3.8.4...3.8.5

Fixes CVE-2023-44451, CVE-2023-44452.

(nixos-unstable will be updated to 4.0.0, following Mint 21.3 updates)
---
 pkgs/desktops/cinnamon/xreader/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/cinnamon/xreader/default.nix b/pkgs/desktops/cinnamon/xreader/default.nix
index 828a9afbdb60..26d7fd10d223 100644
--- a/pkgs/desktops/cinnamon/xreader/default.nix
+++ b/pkgs/desktops/cinnamon/xreader/default.nix
@@ -7,6 +7,7 @@
 , shared-mime-info
 , gtk3
 , wrapGAppsHook
+, libarchive
 , libxml2
 , xapp
 , meson
@@ -26,13 +27,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xreader";
-  version = "3.8.4";
+  version = "3.8.5";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = pname;
     rev = version;
-    sha256 = "sha256-eSMPXBJ+VIMrIy86mMbRtZ28DvX7aCzLAAQ+RWqlCpc=";
+    sha256 = "sha256-7TFv83hpO9FTn9cWL2D66I6VOGpQWZCqeDtEV1H9jKY=";
   };
 
   nativeBuildInputs = [
@@ -54,6 +55,7 @@ stdenv.mkDerivation rec {
     gtk3
     xapp
     cairo
+    libarchive
     libxml2
     libsecret
     poppler
