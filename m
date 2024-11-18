From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] gnuradioPackages.gsm: remove
Date: Mon, 18 Nov 2024 14:40:24 +0000
Message-ID: <356976.patch.1d884e1e5acb@nixpkgs.nixlore.dev>
In-Reply-To: <356976@nixpkgs.nixlore.dev>
References: <356976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356976/commits/1d884e1e5acbe86f8e87cdba0c104bd179f1aab0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot be used anymore by any modern GR version.
---
 .../gnuradio-modules/gsm/default.nix          | 49 -------------------
 pkgs/top-level/gnuradio-packages.nix          |  2 -
 2 files changed, 51 deletions(-)
 delete mode 100644 pkgs/development/gnuradio-modules/gsm/default.nix

diff --git a/pkgs/development/gnuradio-modules/gsm/default.nix b/pkgs/development/gnuradio-modules/gsm/default.nix
deleted file mode 100644
index af7a018f4798..000000000000
--- a/pkgs/development/gnuradio-modules/gsm/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, mkDerivation
-, fetchFromGitHub
-, cmake
-, pkg-config
-, cppunit
-, swig3
-, boost
-, logLib
-, python
-, libosmocore
-, osmosdr
-, gnuradioAtLeast
-}:
-
-mkDerivation {
-  pname = "gr-gsm";
-  version = "2016-08-25";
-  src = fetchFromGitHub {
-    owner = "ptrkrysik";
-    repo = "gr-gsm";
-    rev = "3ca05e6914ef29eb536da5dbec323701fbc2050d";
-    sha256 = "13nnq927kpf91iqccr8db9ripy5czjl5jiyivizn6bia0bam2pvx";
-  };
-  disabled = gnuradioAtLeast "3.8";
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    swig3
-    python
-  ];
-
-  buildInputs = [
-    cppunit
-    logLib
-    boost
-    libosmocore
-    osmosdr
-  ];
-
-  meta = with lib; {
-    description = "Gnuradio block for gsm";
-    homepage = "https://github.com/ptrkrysik/gr-gsm";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ mog ];
-  };
-}
diff --git a/pkgs/top-level/gnuradio-packages.nix b/pkgs/top-level/gnuradio-packages.nix
index e7663ea55645..101c38c9659b 100644
--- a/pkgs/top-level/gnuradio-packages.nix
+++ b/pkgs/top-level/gnuradio-packages.nix
@@ -41,6 +41,4 @@ in {
 
   grnet = callPackage ../development/gnuradio-modules/grnet/default.nix { };
 
-  gsm = callPackage ../development/gnuradio-modules/gsm/default.nix { };
-
 })
