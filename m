From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] solc: fix build on GCC 14
Date: Tue, 31 Dec 2024 11:50:46 +0000
Message-ID: <369643.patch.3b085fd66da9@nixpkgs.nixlore.dev>
In-Reply-To: <369643@nixpkgs.nixlore.dev>
References: <369643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369643/commits/3b085fd66da985920f650ddb625497620cfc8748
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solc/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/so/solc/package.nix b/pkgs/by-name/so/solc/package.nix
index d36dc55bb69d..b104d8130f37 100644
--- a/pkgs/by-name/so/solc/package.nix
+++ b/pkgs/by-name/so/solc/package.nix
@@ -71,6 +71,15 @@ let
           hash = linuxHash;
         };
 
+        # Fix build with GCC 14
+        # Submitted upstream: https://github.com/ethereum/solidity/pull/15685
+        postPatch = ''
+          substituteInPlace test/yulPhaser/Chromosome.cpp \
+            --replace-fail \
+              "BOOST_TEST(abs" \
+              "BOOST_TEST(fabs"
+        '';
+
         cmakeFlags =
           [
             "-DBoost_USE_STATIC_LIBS=OFF"
