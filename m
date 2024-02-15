From: "Gilles Ramstein" <gilles.ramstein@neuronomics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Build from official TA-Lib github repo
Date: Thu, 15 Feb 2024 17:54:12 +0000
Message-ID: <289109.patch.72984b4ce504@nixpkgs.nixlore.dev>
In-Reply-To: <289109@nixpkgs.nixlore.dev>
References: <289109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289109/commits/72984b4ce5042f588484d5758d8eaaa3f2a92281
X-GitHub-Login: GillesRamstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ta-lib/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/ta-lib/default.nix b/pkgs/development/libraries/ta-lib/default.nix
index ea5ec66cf169..94bdaa95b4b7 100644
--- a/pkgs/development/libraries/ta-lib/default.nix
+++ b/pkgs/development/libraries/ta-lib/default.nix
@@ -1,14 +1,18 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config }:
+{ lib, stdenv, fetchurl, autoreconfHook, pkg-config }:
 
 stdenv.mkDerivation rec {
   pname = "ta-lib";
   version = "0.4.0";
-  src = fetchFromGitHub {
-    owner = "rafa-dot-el";
-    repo = "talib";
-    rev = version;
-    sha256 = "sha256-bIzN8f9ZiOLaVzGAXcZUHUh/v9z1U+zY+MnyjJr1lSw=";
+  src = fetchurl {
+    url = "https://github.com/TA-Lib/ta-lib/releases/download/v0.4.0/ta-lib-0.4.0-src.tar.gz";
+    hash = "sha256-n/Qe/LHAEaS0tt/JFhCwbjmx15c+1dTe5VApoKxNxlE=";
   };
+  # src = fetchFromGitHub {
+  #   owner = "TA-Lib";
+  #   repo = "ta-lib";
+  #   rev = "v${version}";
+  #   sha256 = "sha256-wRpf3X8JWx+X2u0fCOivUSDCu03eZidYEBci8kibR54=";
+  # };
 
   nativeBuildInputs = [ pkg-config autoreconfHook ];
   hardeningDisable = [ "format" ];
