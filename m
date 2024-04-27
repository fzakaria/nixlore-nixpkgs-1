From: "David Whiting" <david@davidwhiting.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfstudio: 2023.0.3 -> 2024.0.0
Date: Sat, 27 Apr 2024 19:32:57 +0000
Message-ID: <307290.patch.446fe02b0151@nixpkgs.nixlore.dev>
In-Reply-To: <307290@nixpkgs.nixlore.dev>
References: <307290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307290/commits/446fe02b01518647ae7aa4a59f87667437757f69
X-GitHub-Login: daudi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdfstudio/default.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
index 21874519a7c7..c463a288491b 100644
--- a/pkgs/applications/misc/pdfstudio/default.nix
+++ b/pkgs/applications/misc/pdfstudio/default.nix
@@ -77,4 +77,16 @@ in
     };
     jdk = jdk17;
   };
+  pdfstudio2024 = callPackage ./common.nix rec {
+    inherit desktopName longDescription pname program year;
+    version = "${year}.0.0";
+    src = fetchurl {
+      url = "https://download.qoppa.com/pdfstudio/v${year}/PDFStudio_v${dot2dash version}_linux64.deb";
+      sha256 = "sha256-9TMSKtBE0+T7wRnBgtUjRr/JUmCaYdyD/7y0ML37wCM=";
+    };
+    extraBuildInputs = [
+      (lib.getLib stdenv.cc.cc)  # for libstdc++.so.6 and libgomp.so.1
+    ];
+    jdk = jdk17;
+  };
 }.${pname}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0848fa89b186..f8ccba03c65a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29698,6 +29698,8 @@ with pkgs;
 
   pdfstudio2023 = callPackage ../applications/misc/pdfstudio { year = "2023"; };
 
+  pdfstudio2024 = callPackage ../applications/misc/pdfstudio { year = "2024"; };
+
   pdfstudioviewer = callPackage ../applications/misc/pdfstudio { program = "pdfstudioviewer"; };
 
   abaddon = callPackage ../applications/networking/instant-messengers/abaddon { };
