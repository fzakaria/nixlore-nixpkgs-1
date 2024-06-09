From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iperf2 2.2.0 update
Date: Sun, 09 Jun 2024 20:20:05 +0000
Message-ID: <318618.patch.1b8293b45bf9@nixpkgs.nixlore.dev>
In-Reply-To: <318618@nixpkgs.nixlore.dev>
References: <318618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318618/commits/1b8293b45bf9064bf871e24ae6aebbb2b7eb1793
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/iperf/2.nix | 15 +++++++--------
 pkgs/tools/networking/iperf/3.nix |  4 ++++
 2 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/networking/iperf/2.nix b/pkgs/tools/networking/iperf/2.nix
index 9831a4f4f7d1..3d085e6b24c2 100644
--- a/pkgs/tools/networking/iperf/2.nix
+++ b/pkgs/tools/networking/iperf/2.nix
@@ -2,15 +2,15 @@
 
 stdenv.mkDerivation rec {
   pname = "iperf";
-  version = "2.1.4";
+  version = "2.2.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/iperf2/files/${pname}-${version}.tar.gz";
-    sha256 = "1yflnj2ni988nm0p158q8lnkiq2gn2chmvsglyn2gqmqhwp3jaq6";
+    sha256 = "16810a9575e4c6dd65e4a18ab5df3cdac6730b3c832cf080a8990f132f68364a";
   };
 
   hardeningDisable = [ "format" ];
-  configureFlags = [ "--enable-fastsampling" ];
+  #configureFlags = [ "--enable-fastsampling" ];
 
   makeFlags = [ "AR:=$(AR)" ];
 
@@ -20,12 +20,11 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "https://sourceforge.net/projects/iperf/";
+    homepage = "https://sourceforge.net/projects/iperf2/";
     description = "Tool to measure IP bandwidth using UDP or TCP";
     platforms = platforms.unix;
-    license = licenses.mit;
-
-    # prioritize iperf3
-    priority = 10;
+    # broadcom license
+    # https://sourceforge.net/p/iperf2/code/ci/master/tree/LICENSE
+    #license = licenses.mit;
   };
 }
diff --git a/pkgs/tools/networking/iperf/3.nix b/pkgs/tools/networking/iperf/3.nix
index ffb1d5c4627a..ceacbb76f3f9 100644
--- a/pkgs/tools/networking/iperf/3.nix
+++ b/pkgs/tools/networking/iperf/3.nix
@@ -35,5 +35,9 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     license = licenses.bsd3;
     maintainers = with maintainers; [ fpletz ];
+
+    # prioritize iperf2
+    # https://iperf2.sourceforge.io/IperfCompare.html
+    priority = 10;
   };
 }
