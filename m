From: "Chen" <i@cuichen.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badwolf: 1.2.2 -> 1.3.0
Date: Thu, 23 Nov 2023 02:37:14 +0000
Message-ID: <269354.patch.cdbd36d59704@nixpkgs.nixlore.dev>
In-Reply-To: <269354@nixpkgs.nixlore.dev>
References: <269354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269354/commits/cdbd36d59704cab03bd7a699f224d7c7a91be611
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/badwolf/default.nix   | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/browsers/badwolf/default.nix b/pkgs/applications/networking/browsers/badwolf/default.nix
index 41308634186d..7d7a9783729f 100644
--- a/pkgs/applications/networking/browsers/badwolf/default.nix
+++ b/pkgs/applications/networking/browsers/badwolf/default.nix
@@ -1,38 +1,37 @@
 { stdenv
 , lib
-, fetchgit
+, fetchurl
 , pkg-config
-, wrapGAppsHook
 , webkitgtk
 , libxml2
-, glib
-, glib-networking
-, gettext
+, ninja
+, ed
 }:
 stdenv.mkDerivation rec {
   pname = "badwolf";
-  version = "1.2.2";
+  version = "1.3.0";
 
-  src = fetchgit {
-    url = "git://hacktivis.me/git/badwolf.git";
-    rev = "v${version}";
-    hash = "sha256-HfAsq6z+1kqMAsNxJjWJx9nd2cbv0XN4KRS8cYuhOsQ=";
+  src = fetchurl {
+    url = "https://hacktivis.me/releases/${pname}-${version}.tar.gz";
+    hash = "sha256-J238y6it38IFzrEEd2aOSytqSFPzRMhtXB41sccDRZ8=";
   };
 
   preConfigure = ''
     export PREFIX=$out
   '';
 
-  nativeBuildInputs = [ pkg-config wrapGAppsHook ];
+  dontAddPrefix = true;
 
-  buildInputs = [ webkitgtk libxml2 gettext glib glib-networking ];
+  nativeBuildInputs = [ pkg-config ninja ed ];
+
+  buildInputs = [ webkitgtk libxml2 ];
 
   meta = with lib; {
     description = "Minimalist and privacy-oriented WebKitGTK+ browser";
     homepage = "https://hacktivis.me/projects/badwolf";
     license = licenses.bsd3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ laalsaas ];
+    maintainers = with maintainers; [ laalsaas chen ];
   };
 
 }
