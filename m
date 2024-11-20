From: "Sw3d15h-F1s4" <samjt36@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qucs-s: 24.1.0 -> 24.4.1
Date: Wed, 20 Nov 2024 22:37:03 +0000
Message-ID: <357694.patch.fa5fec5cd20c@nixpkgs.nixlore.dev>
In-Reply-To: <357694@nixpkgs.nixlore.dev>
References: <357694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357694/commits/fa5fec5cd20c71b1c32c62a801e3b8473153ed92
X-GitHub-Login: Sw3d15h-F1s4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated qucs-s to the latest release
---
 .../science/electronics/qucs-s/default.nix            | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/electronics/qucs-s/default.nix b/pkgs/applications/science/electronics/qucs-s/default.nix
index 4117638a1fda..aaab7bb1b027 100644
--- a/pkgs/applications/science/electronics/qucs-s/default.nix
+++ b/pkgs/applications/science/electronics/qucs-s/default.nix
@@ -7,6 +7,7 @@
 , qttools
 , qtsvg
 , qtwayland
+, qtcharts
 , wrapQtAppsHook
 , libX11
 , cmake
@@ -18,23 +19,27 @@
 
 stdenv.mkDerivation rec {
   pname = "qucs-s";
-  version = "24.1.0";
+  version = "24.4.1";
 
   src = fetchFromGitHub {
     owner = "ra3xdh";
     repo = "qucs_s";
     rev = version;
-    sha256 = "sha256-ei9CPlJg+Kfjh7vu5VnT6DNLmmnA8wZ2A1jXnm//Fgo=";
+    sha256 = "sha256-ll5P8cqJBzoieExElggn5tRbDcmH7L3yvcbtAQ0BBww=";
   };
 
   nativeBuildInputs = [ flex bison wrapQtAppsHook cmake ];
-  buildInputs = [ qtbase qttools qtsvg qtwayland libX11 gperf adms ] ++ kernels;
+  buildInputs = [ qtbase qttools qtsvg qtwayland libX11 gperf adms qtcharts ] ++ kernels;
 
   # Make custom kernels avaible from qucs-s
   qtWrapperArgs = [ "--prefix" "PATH" ":" (lib.makeBinPath kernels) ];
 
   QTDIR = qtbase.dev;
 
+  cmakeFlags = [
+    "-DWITH_QT6=ON"
+  ];
+
   doInstallCheck = true;
   installCheck = ''
     $out/bin/qucs-s --version
