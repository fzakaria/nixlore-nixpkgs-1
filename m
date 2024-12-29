From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apt-dater: 1.0.4 -> 1.0.4-unstable-2024-10-04
Date: Sun, 29 Dec 2024 06:02:17 +0000
Message-ID: <369008.patch.efefa80f4922@nixpkgs.nixlore.dev>
In-Reply-To: <369008@nixpkgs.nixlore.dev>
References: <369008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369008/commits/efefa80f492207f1e8eb1e291b88fb2cf57e8f72
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt-dater/package.nix | 29 +++++++++++++++++++--------
 pkgs/top-level/all-packages.nix       |  4 ----
 2 files changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ap/apt-dater/package.nix b/pkgs/by-name/ap/apt-dater/package.nix
index 0d01319ea762..658d955b9ad2 100644
--- a/pkgs/by-name/ap/apt-dater/package.nix
+++ b/pkgs/by-name/ap/apt-dater/package.nix
@@ -10,18 +10,19 @@
   libxml2,
   ncurses,
   popt,
+  libxslt,
   screen,
 }:
 
 stdenv.mkDerivation rec {
   pname = "apt-dater";
-  version = "1.0.4";
+  version = "1.0.4-unstable-2024-10-04";
 
   src = fetchFromGitHub {
     owner = "DE-IBH";
     repo = "apt-dater";
-    rev = "v${version}";
-    sha256 = "1r6gz9jkh1wxi11mcq5p9mqg0szclsaq8ic79vnfnbjdrmmdfi4y";
+    rev = "113ea9b72d318f316ea7cac8ddad5be004787a22";
+    hash = "sha256-/Ufa/pEbqD25kp+k0zm9MuLS1zG+xWqhpBkL7ng2+Bo=";
   };
 
   nativeBuildInputs = [
@@ -43,17 +44,28 @@ stdenv.mkDerivation rec {
 
   prePatch = ''
     substituteInPlace etc/Makefile.am \
-      --replace 02770 0770
+      --replace-fail 02770 0770
   '';
 
   postPatch = ''
     substituteInPlace configure.ac \
-      --replace "/usr/bin/screen" "${screen}/bin/screen"
+      --replace-fail "/usr/bin/screen" "${screen}/bin/screen" \
+      --replace-fail "/usr/bin/xsltproc" "${libxslt}/bin/xsltproc" \
+      --replace-fail "man/Makefile" "" # Need /usr/share/xml/docbook/stylesheet/nwalsh can't find in nixpkgs
+    substituteInPlace Makefile.am \
+      --replace-fail "man" ""
+    substituteInPlace build/screen_sockpath \
+      --replace-fail "/usr/bin/screen" "${screen}/bin/screen"
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/bin/adsh \
+      --replace-fail "apt-dater" "$out/bin/apt-dater"
   '';
 
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/DE-IBH/apt-dater";
     description = "Terminal-based remote package update manager";
     longDescription = ''
@@ -61,7 +73,8 @@ stdenv.mkDerivation rec {
       number of remote hosts using SSH. It supports Debian-based managed hosts
       as well as rug (e.g. openSUSE) and yum (e.g. CentOS) based systems.
     '';
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ c0bw3b ];
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "apt-dater";
+    maintainers = with lib.maintainers; [ c0bw3b ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74dc255ca3dd..366feeca3439 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1727,10 +1727,6 @@ with pkgs;
     httpServer = true;
   };
 
-  apt-dater = callPackage ../by-name/ap/apt-dater {
-    autoreconfHook = buildPackages.autoreconfHook269;
-  };
-
   bashate = python3Packages.callPackage ../development/tools/bashate {
     python3Packages = python311Packages;
   };
