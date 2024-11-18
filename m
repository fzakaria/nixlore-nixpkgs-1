From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] gnuradioPackages.rds: remove
Date: Mon, 18 Nov 2024 14:40:22 +0000
Message-ID: <356976.patch.f3426f874e3d@nixpkgs.nixlore.dev>
In-Reply-To: <356976@nixpkgs.nixlore.dev>
References: <356976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356976/commits/f3426f874e3d4d3502701c9383bf8c3afe0a16e2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot be used anymore by any modern GR version.
---
 .../gnuradio-modules/rds/default.nix          | 64 -------------------
 pkgs/top-level/gnuradio-packages.nix          |  2 -
 2 files changed, 66 deletions(-)
 delete mode 100644 pkgs/development/gnuradio-modules/rds/default.nix

diff --git a/pkgs/development/gnuradio-modules/rds/default.nix b/pkgs/development/gnuradio-modules/rds/default.nix
deleted file mode 100644
index 5b9a20042cb9..000000000000
--- a/pkgs/development/gnuradio-modules/rds/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib
-, mkDerivation
-, fetchFromGitHub
-, gnuradio
-, cmake
-, pkg-config
-, swig3
-, python
-, logLib
-, mpir
-, thrift
-, boost
-, gmp
-, icu
-, gnuradioAtLeast
-}:
-
-let
-  version = {
-    "3.7" = "1.1.0";
-    "3.8" = "3.8.0";
-    "3.9" = null;
-  }.${gnuradio.versionAttr.major};
-  src = fetchFromGitHub {
-    owner = "bastibl";
-    repo = "gr-rds";
-    rev = "v${version}";
-    sha256 = {
-      "3.7" = "0jkzchvw0ivcxsjhi1h0mf7k13araxf5m4wi5v9xdgqxvipjzqfy";
-      "3.8" = "+yKLJu2bo7I2jkAiOdjvdhZwxFz9NFgTmzcLthH9Y5o=";
-      "3.9" = null;
-    }.${gnuradio.versionAttr.major};
-  };
-in mkDerivation {
-  pname = "gr-rds";
-  inherit version src;
-  disabled = gnuradioAtLeast "3.9";
-
-  buildInputs = [
-    logLib
-    mpir
-    boost
-    gmp
-    icu
-  ] ++ lib.optionals (gnuradio.hasFeature "gr-ctrlport") [
-    thrift
-    python.pkgs.thrift
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    swig3
-    python
-  ];
-
-  meta = with lib; {
-    description = "Gnuradio block for radio data system";
-    homepage = "https://github.com/bastibl/gr-rds";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ mog ];
-  };
-}
diff --git a/pkgs/top-level/gnuradio-packages.nix b/pkgs/top-level/gnuradio-packages.nix
index 2cb25194ddb3..d067aef6d457 100644
--- a/pkgs/top-level/gnuradio-packages.nix
+++ b/pkgs/top-level/gnuradio-packages.nix
@@ -45,6 +45,4 @@ in {
 
   nacl = callPackage ../development/gnuradio-modules/nacl/default.nix { };
 
-  rds = callPackage ../development/gnuradio-modules/rds/default.nix { };
-
 })
