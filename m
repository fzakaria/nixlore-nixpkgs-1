From: "Vincent Fischer" <fischervincent98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] spot-automata: 2.14.2 -> 2.15.1
Date: Tue, 24 Jun 2025 20:08:32 +0000
Message-ID: <419673.patch.a72c622ea241@nixpkgs.nixlore.dev>
In-Reply-To: <419673@nixpkgs.nixlore.dev>
References: <419673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419673/commits/a72c622ea241e4387d8c41578f0b9a3236e9461c
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spot-automata/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spot-automata/package.nix b/pkgs/by-name/sp/spot-automata/package.nix
index b9e0b8576ace..b062a6a2bd50 100644
--- a/pkgs/by-name/sp/spot-automata/package.nix
+++ b/pkgs/by-name/sp/spot-automata/package.nix
@@ -7,20 +7,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spot-automata";
-  version = "2.14.2";
+  version = "2.15.1";
 
   src = fetchurl {
     url = "https://www.lrde.epita.fr/dload/spot/spot-${finalAttrs.version}.tar.gz";
-    hash = "sha256-pRQqqbE7NiPNnB8JtIVUL4zeo+Ci/GEW7qNusPwZrxk=";
+    hash = "sha256-ZQE6Lt8/MUhU12GYiBRfUsjdNr/SeJTZ25snLZoWzks=";
   };
 
-  buildInputs = [ python3 ];
+  nativeBuildInputs = [ python3 ];
 
   configureFlags = [
-    "--prefix=${placeholder "out"}"
     "--enable-c++20"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "C++/Python LTL and ω-automata manipulation library and tools";
     homepage = "https://spot.lre.epita.fr/";
