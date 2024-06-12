From: "Daniel Poelzleithner" <poelzleithner@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcoin-unlimited: 1.10.0.0 -> 2.1.0.0
Date: Wed, 12 Jun 2024 23:26:31 +0000
Message-ID: <319414.patch.a96cbcbe3c6b@nixpkgs.nixlore.dev>
In-Reply-To: <319414@nixpkgs.nixlore.dev>
References: <319414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319414/commits/a96cbcbe3c6b37ba3d98b7cca8cd24aebc0e7586
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/bitcoin-unlimited/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/bitcoin-unlimited/default.nix b/pkgs/applications/blockchains/bitcoin-unlimited/default.nix
index 033c3d6ed9bf..c6bd1d515634 100644
--- a/pkgs/applications/blockchains/bitcoin-unlimited/default.nix
+++ b/pkgs/applications/blockchains/bitcoin-unlimited/default.nix
@@ -5,13 +5,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bitcoin" + lib.optionalString (!withGui) "d" + "-unlimited";
-  version = "1.10.0.0";
+  version = "2.1.0.0";
 
   src = fetchFromGitLab {
     owner = "bitcoinunlimited";
     repo = "BCHUnlimited";
     rev = "BCHunlimited${version}";
-    sha256 = "sha256-d+giTXq/6HpysRAPT7yOl/B1x4zie9irs4O7cJsBqHg=";
+    sha256 = "sha256-xdss54IHNDxU86RZcPBIsOa9eZ2mZiRbeYm9sfzhuRk=";
   };
 
   nativeBuildInputs = [ pkg-config autoreconfHook python3 ]
@@ -58,7 +58,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.bitcoinunlimited.info/";
     maintainers = with maintainers; [ DmitryTsygankov ];
     license = licenses.mit;
-    broken = true;
     platforms = platforms.unix;
   };
 }
