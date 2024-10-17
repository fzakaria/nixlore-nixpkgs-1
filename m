From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abiword: use a live src
Date: Thu, 17 Oct 2024 19:17:41 +0000
Message-ID: <349347.patch.b7bf99ac5030@nixpkgs.nixlore.dev>
In-Reply-To: <349347@nixpkgs.nixlore.dev>
References: <349347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349347/commits/b7bf99ac5030fe6bd6c33bf5a4616bbafc4f6b12
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/abiword/default.nix | 25 ++++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/abiword/default.nix b/pkgs/applications/office/abiword/default.nix
index d03b60da6e73..87918b9e854f 100644
--- a/pkgs/applications/office/abiword/default.nix
+++ b/pkgs/applications/office/abiword/default.nix
@@ -1,7 +1,9 @@
 { lib
 , stdenv
-, fetchurl
+, fetchFromGitLab
 , fetchpatch
+, autoreconfHook269
+, autoconf-archive
 , pkg-config
 , gtk3
 , fribidi
@@ -24,9 +26,12 @@ stdenv.mkDerivation rec {
   pname = "abiword";
   version = "3.0.5";
 
-  src = fetchurl {
-    url = "https://www.abisource.com/downloads/abiword/${version}/source/${pname}-${version}.tar.gz";
-    hash = "sha256-ElckfplwUI1tFFbT4zDNGQnEtCsl4PChvDJSbW86IbQ=";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "World";
+    repo = "AbiWord";
+    rev = "refs/tags/release-${version}";
+    hash = "sha256-Z55qPm4MYwbG8bvXpX2TH8bxQaJjvb3Em1ymM1XwGqo=";
   };
 
   patches = [
@@ -38,6 +43,8 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    autoreconfHook269
+    autoconf-archive
     pkg-config
     wrapGAppsHook3
     perl
@@ -62,10 +69,18 @@ stdenv.mkDerivation rec {
   strictDeps = true;
   enableParallelBuilding = true;
 
+  postPatch = ''
+    patchShebangs ./tools/cdump/xp/cdump.pl ./po/ui-backport.pl
+  '';
+
+  preAutoreconf = ''
+    ./autogen-common.sh
+  '';
+
   meta = with lib; {
     description = "Word processing program, similar to Microsoft Word";
     mainProgram = "abiword";
-    homepage = "https://www.abisource.com/";
+    homepage = "https://gitlab.gnome.org/World/AbiWord/";
     license = licenses.gpl3;
     platforms = platforms.linux;
     maintainers = with maintainers; [ pSub ylwghst sna ];
