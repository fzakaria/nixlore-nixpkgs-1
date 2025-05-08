From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kid3: enable build flag WITH_MP4V2
Date: Thu, 08 May 2025 06:39:34 +0000
Message-ID: <405139.patch.7491fdf61f3b@nixpkgs.nixlore.dev>
In-Reply-To: <405139@nixpkgs.nixlore.dev>
References: <405139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405139/commits/7491fdf61f3b294f396f6cfccac1d12ce5b600ed
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for editing m4b chapters was added to kid3 with v3.9.2, but this feature requires the Mp4v2Metadata plugin, which is only built when WITH_MP4V2=ON is added to the build flags.
https://invent.kde.org/multimedia/kid3/-/releases/v3.9.2
https://docs.kde.org/trunk5/en/kid3/kid3/commands.html#mp4-chapters
https://github.com/KDE/kid3/blob/master/INSTALL
---
 pkgs/by-name/ki/kid3/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kid3/package.nix b/pkgs/by-name/ki/kid3/package.nix
index ca7416a60167..16dd16b8af28 100644
--- a/pkgs/by-name/ki/kid3/package.nix
+++ b/pkgs/by-name/ki/kid3/package.nix
@@ -88,7 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
       ]
     );
 
-  cmakeFlags = [ (lib.cmakeFeature "WITH_APPS" apps) ];
+  cmakeFlags = [
+    (lib.cmakeFeature "WITH_APPS" apps)
+    (lib.cmakeFeature "WITH_MP4V2" "ON")
+  ];
 
   env = {
     DOCBOOKDIR = "${docbook_xsl}/xml/xsl/docbook/";
