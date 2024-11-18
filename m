From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] gnuradioPackages.nacl: remove
Date: Mon, 18 Nov 2024 14:40:23 +0000
Message-ID: <356976.patch.25e5103b8e0e@nixpkgs.nixlore.dev>
In-Reply-To: <356976@nixpkgs.nixlore.dev>
References: <356976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356976/commits/25e5103b8e0eaa074543c9d821743b7dfe72297a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot be used anymore by any modern GR version.
---
 .../gnuradio-modules/nacl/default.nix         | 47 -------------------
 pkgs/top-level/gnuradio-packages.nix          |  2 -
 2 files changed, 49 deletions(-)
 delete mode 100644 pkgs/development/gnuradio-modules/nacl/default.nix

diff --git a/pkgs/development/gnuradio-modules/nacl/default.nix b/pkgs/development/gnuradio-modules/nacl/default.nix
deleted file mode 100644
index 34cd04aff4ea..000000000000
--- a/pkgs/development/gnuradio-modules/nacl/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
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
-, libsodium
-, gnuradioAtLeast
-}:
-
-mkDerivation {
-  pname = "gr-nacl";
-  version = "2017-04-10";
-  src = fetchFromGitHub {
-    owner = "stwunsch";
-    repo = "gr-nacl";
-    rev = "15276bb0fcabf5fe4de4e58df3d579b5be0e9765";
-    sha256 = "018np0qlk61l7mlv3xxx5cj1rax8f1vqrsrch3higsl25yydbv7v";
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
-    libsodium
-  ];
-
-  meta = with lib; {
-    description = "Gnuradio block for encryption";
-    homepage = "https://github.com/stwunsch/gr-nacl";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ mog ];
-  };
-}
diff --git a/pkgs/top-level/gnuradio-packages.nix b/pkgs/top-level/gnuradio-packages.nix
index d067aef6d457..e7663ea55645 100644
--- a/pkgs/top-level/gnuradio-packages.nix
+++ b/pkgs/top-level/gnuradio-packages.nix
@@ -43,6 +43,4 @@ in {
 
   gsm = callPackage ../development/gnuradio-modules/gsm/default.nix { };
 
-  nacl = callPackage ../development/gnuradio-modules/nacl/default.nix { };
-
 })
