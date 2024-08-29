From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chez-mit: 0.1 -> 0.2
Date: Thu, 29 Aug 2024 09:17:19 +0000
Message-ID: <338142.patch.cd111171444d@nixpkgs.nixlore.dev>
In-Reply-To: <338142@nixpkgs.nixlore.dev>
References: <338142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338142/commits/cd111171444d1bc7697b9d84916db49a949e6feb
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/chez-modules/chez-mit/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/chez-modules/chez-mit/default.nix b/pkgs/development/chez-modules/chez-mit/default.nix
index 285ee7f14ec9..154c7362de18 100644
--- a/pkgs/development/chez-modules/chez-mit/default.nix
+++ b/pkgs/development/chez-modules/chez-mit/default.nix
@@ -2,18 +2,22 @@
 
 stdenv.mkDerivation rec {
   pname = "chez-mit";
-  version = "0.1";
+  version = "0.2";
 
   src = fetchFromGitHub {
     owner = "fedeinthemix";
     repo = "chez-mit";
     rev = "v${version}";
-    sha256 = "sha256-YM4/Sj8otuWJCrUBsglVnihxRGI32F6tSbODFM0a8TA=";
+    sha256 = "sha256-TmoLA0zLETKE+PsrGS5dce9xLQUIKwSNixRSVjbrOlk=";
   };
 
   buildInputs = [ chez chez-srfi ];
 
-  makeFlags = [ "CHEZ=${lib.getExe chez}" ];
+  makeFlags = [
+    "CHEZ=${lib.getExe chez}"
+    "PREFIX=$(out)"
+    "CHEZSCHEMELIBDIRS=${chez-srfi}/lib/csv${lib.versions.majorMinor chez.version}-site"
+  ];
 
   doCheck = false;
 
@@ -22,7 +26,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/fedeinthemix/chez-mit/";
     maintainers = [ maintainers.jitwit ];
     license = licenses.gpl3Plus;
-    broken = true;
   };
 
 }
